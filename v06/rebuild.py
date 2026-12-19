"""Rebuild v0.6 from the published SQL. Python 3.9+, offline."""
from pathlib import Path
from contextlib import closing
import csv
import hashlib
import json
import sqlite3
import sys
import tempfile

here = Path(__file__).resolve().parent
root = here.parent
base = [(root/'database.sql','6856289d431b031b8305588ce0788f03798511b7fd67b23fb642748d4c8753b5'),
        (root/'v03/update.sql','b86ce8a3353f93d407beb01e14ba814b27f7a1129be134b04590f28fd716f19b')]
exports = {
    'v_catalog06':'catalog','v_supplement':'本辑九条','v_rates':'润例','ad_items':'广告品名',
    'market_sales':'拍卖','qf_descriptions':'曲阜异录','source_pairs':'来源对照',
    'v_layouts':'布局','dates':'纪年','search_log':'检索批次','hit_review':'连续命中',
    'v_names':'旧编用名24','v_readings':'旧编判读150','v_dossiers':'个案六则','v_waka':'宗善寺署名',
    'v_checks':'查证记录','families':'同源与同物','sources':'全库来源','objects':'研究对象',
    'units':'分件','passages':'段落','research_queue':'待查','source_urls':'链接'}
def verify(ok, label):
    if not ok:
        raise ValueError(label)
def validate(db):
    def rows(sql):
        return db.execute(sql).fetchall()
    verify(rows('PRAGMA integrity_check')==[('ok',)] and not rows('PRAGMA foreign_key_check'),'SQLite')
    counts={'sources':579,'passages':2227,'objects':96,'units':151,'v_catalog06':579,'v_supplement':9,
            'screen_rates':5,'ad_items':3,'market_sales':1,'qf_descriptions':2,'source_pairs':3,
            'search_log':5,'hit_review':18,'v_names':24,'v_readings':150,'v_checks':174,'v_dossiers':19}
    for name,n in counts.items():
        verify(rows('SELECT count(*) FROM '+name)==[(n,)],name)
    verify(rows('SELECT count(distinct 编号) FROM v_catalog06')==[(579,)],'目录去重')
    verify(rows('SELECT first_version,count(*) FROM supplement GROUP BY 1 ORDER BY 1')==
           [('v0.4',3),('v0.5',2),('v0.6',4)],'初收版本')
    verify(rows("SELECT year FROM dates WHERE sid='ZJZ-01' AND kind='推定记事'")==[(1883,)],'日记')
    verify(rows("SELECT year FROM dates WHERE sid LIKE 'QF-%' AND kind<>'版本' ORDER BY year")==[(1684,),(1690,)],'异录')
    verify(rows('SELECT single_yuan-strip_yuan FROM screen_rates ORDER BY chi')==[(1,),(1,),(1,),(2,),(2,)],'润例')
    verify(rows("SELECT low FROM layouts WHERE oid='ST14' ORDER BY lid")==[(14,),(1,),(2,),(11,)],'石屏')
    verify(rows('SELECT count(sid) FROM hit_review')==[(2,)],'书影')
    verify(rows("SELECT count(*) FROM market_sales WHERE auction_house IS NULL AND auction_date IS NULL AND price=24200")==[(1,)],'拍卖')
    return counts
def build(out):
    if out.exists():
        sys.exit('请选择尚不存在的目录。')
    with tempfile.TemporaryDirectory(dir=out.parent) as tmp:
        folder=Path(tmp)/'output'
        folder.mkdir()
        with closing(sqlite3.connect(folder/'集锦屏风_v0.6.sqlite')) as db:
            for path,sha in base:
                raw=path.read_bytes().replace(b'\r\n',b'\n')
                verify(hashlib.sha256(raw).hexdigest()==sha,path.name)
                db.executescript(raw.decode('utf8'))
            db.executescript((here/'update.sql').read_text(encoding='utf8'))
            counts=validate(db)
            for table,name in exports.items():
                cur=db.execute('SELECT * FROM '+table)
                with (folder/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
                    w=csv.writer(f,lineterminator='\n')
                    w.writerow([x[0] for x in cur.description])
                    w.writerows(cur)
            public_csv=here/'catalog.csv'
            if public_csv.exists():
                with public_csv.open(encoding='utf-8-sig',newline='') as f:
                    public=list(csv.reader(f))
                with (folder/'catalog.csv').open(encoding='utf-8-sig',newline='') as f:
                    verify(public==list(csv.reader(f)),'目录与数据库不一致')
            html=here/'index.html'
            if html.exists():
                raw=html.read_text(encoding='utf8').split('id="db">',1)[1].split('</script>',1)[0]
                ui=json.loads(raw)
                for key,view in [('全库目录','v_catalog06'),('增补九条','v_supplement'),('润例','v_rates')]:
                    cur=db.execute('SELECT * FROM '+view)
                    names=[d[0] for d in cur.description]
                    verify(ui[key]==[dict(zip(names,r)) for r in cur],key+'与数据库不一致')
            (folder/'counts.json').write_text(json.dumps(counts,indent=2)+'\n',encoding='utf8')
        folder.rename(out)
    print('OK',out,len(exports),'CSV')
if __name__=='__main__':
    build(Path(sys.argv[1]) if len(sys.argv)>1 else here/'output')
