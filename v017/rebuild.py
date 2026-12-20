"""Rebuild a new file from the packaged SQL scripts or an existing 0.16 database."""
from contextlib import closing
from pathlib import Path
from tempfile import TemporaryDirectory
import sqlite3,csv,json,argparse,shutil,re
from html.parser import HTMLParser

home=Path(__file__).resolve().parent
base=home.parent
def check(ok,msg):
    if not ok:
        raise ValueError(msg)

class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids=[]
        self.refs=[]
    def handle_starttag(self,tag,attrs):
        d=dict(attrs)
        if d.get('id'):self.ids.append(d['id'])
        if tag=='a' and d.get('href'):self.refs.append(d['href'])

def audit(db):
    q=lambda sql:db.execute(sql).fetchall()
    check(q('pragma integrity_check')==[('ok',)] and not q('pragma foreign_key_check'),'database integrity')
    tables={'sources':579,'objects':96,'v_search16':671,'v_topics16':52,'v_leaves16':40,
            'v_search17':709,'v_topics17':65,'v_new_topics17':13,'v_cards17':25,
            'v_refs17':45,'v_notes17':5,'v_citations17':66}
    for t,n in tables.items():
        check(q('select count(*) from '+t)==[(n,)],t)
    check(q('select count(distinct 编号) from v_search17')==[(709,)],'duplicate search id')
    for a,b in [('select ref from refs17','select ref from refmap17'),('select code from themes17','select code from cards17'),
                ('select previous from related17','select 编号 from v_topics16'),('select prior from notes17','select 编号 from v_search16'),
                ('select c.code,m.ref from cards17 c join cardrefs17 m on m.cid=c.cid','select code,ref from refmap17')]:
        check(not q(a+' EXCEPT '+b),a+' link')
    for t,file in [('v_new_topics17','专题'),('v_refs17','引注'),('v_cards17','证据核对'),('v_notes17','补注'),('v_citations17','逐条出处')]:
        cursor=db.execute('select * from '+t)
        rows=[[c[0] for c in cursor.description]]+[list(r) for r in cursor]
        with (home/(file+'.csv')).open(encoding='utf-8-sig',newline='') as fh:
            check(rows==list(csv.reader(fh)),file)
    md=(home/'考证.md').read_text(encoding='utf-8')
    check(q('select body from study17')==[(md,)],'markdown mismatch')
    doc=(home/'index.html').read_text(encoding='utf-8')
    links=Links()
    links.feed(doc)
    check(len(links.ids)==len(set(links.ids)),'duplicate html id')
    check(all(i[1:] in links.ids for i in links.refs if i.startswith('#')),'broken local anchor')
    check([i for i in links.refs if i.startswith('https://')]==[r[0] for r in q('select 链接 from v_refs17')],'reference URL mismatch')
    rows=json.loads(doc.split('id="data17" type="application/json">',1)[1].split('</script>',1)[0])
    check(rows==[list(row) for row in q('select * from v_cards17')],'html mismatch')
    check(all(r[0] in links.ids for r in rows),'missing html card')
    print('OK · 709 unique search entries · 25 checks · 45 references · 66 citation links')
def ro(p):return sqlite3.connect(p.resolve().as_uri()+'?mode=ro',uri=True)
def rebuild(dest,prior=None):
    if dest.exists():raise SystemExit('输出文件已存在，请改用新文件名')
    with TemporaryDirectory(dir=dest.parent) as temp:
        target=Path(temp)/'new.sqlite'
        with closing(sqlite3.connect(target)) as c:
            if prior:
                with closing(ro(prior)) as src:src.backup(c)
            else:
                for f in ['database.sql','v03/update.sql','v06/update.sql','v015/update.sql','v016/update.sql']:
                    c.executescript((base/f).read_text(encoding='utf-8-sig'))
            c.executescript((home/'update.sql').read_text(encoding='utf-8-sig'))
            audit(c)
        with target.open('rb') as a,dest.open('xb') as b:shutil.copyfileobj(a,b)
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--from16',type=Path)
    parser.add_argument('--check',type=Path)
    parser.add_argument('--out',type=Path,default=base/'rebuilt17.sqlite')
    args=parser.parse_args()
    if args.check:
        with closing(ro(args.check)) as c:audit(c)
    else:rebuild(args.out,args.from16)
