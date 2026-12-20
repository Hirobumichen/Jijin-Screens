"""SQLite and CSV, offline, Python 3.9+. Run after extracting the entire repository."""
import csv
import json
import sqlite3
import sys
import tempfile
from contextlib import closing
from pathlib import Path

here = Path(__file__).resolve().parent
root = here.parent
views = {'专题':'v_topics15', '制屏日记':'v_timeline15','礼单':'v_gifts15','扇位':'v_positions15',
         '流转':'v_transfers15','引注':'v_links15','合并索引':'v_search15'}
extras = {'札记全文':'studies15','专题关联':'links_between15','专题与原编':'topic_sources15',
          '专题与旧对象':'topic_objects15','专题与引注':'topic_refs15','网址':'web15'}
expected = [42,12,4,5,8,67,621]
def verify(test, label):
    if not test:
        raise ValueError(label)
def rows(db, sql):
    cur=db.execute(sql)
    return [dict(zip([f[0] for f in cur.description],row)) for row in cur]
def run(out):
    if out.exists():
        raise SystemExit('请指定尚未使用的输出目录')
    with tempfile.TemporaryDirectory(dir=out.parent) as tmp:
        dest=Path(tmp)/'data'
        dest.mkdir()
        with closing(sqlite3.connect(dest/'集锦屏风_v0.15.sqlite')) as db:
            for path in ['database.sql','v03/update.sql','v06/update.sql','v015/update.sql']:
                db.executescript((root/path).read_text(encoding='utf-8-sig'))
            def query(s):
                return db.execute(s).fetchall()
            verify(query('pragma integrity_check')==[('ok',)] and not query('pragma foreign_key_check'),'SQLite')
            for table,n in [('sources',579),('objects',96),('studies15',9),('web15',56),('v_names',24),('v_readings',150)]:
                verify(query('select count(*) from '+table)==[(n,)],table)
            verify(not query('select ref from citations15 except select ref from topic_refs15'),'未关联引注')
            verify(not query('select code from topics15 except select code from topic_refs15'),'专题缺引注')
            verify(query("select panel,ordinal from positions15 where code='N14-F' order by unit")==[(4,3),(4,4)],'元久扇位')
            verify(query("select number from jp_log15 where number like '0%' order by number")==[('0320',),('0518',)],'年表前导零')
            tables={name:rows(db,'select * from '+view) for name,view in {**views,**extras}.items()}
            verify([len(tables[x]) for x in views]==expected,'表数')
            for name,records in tables.items():
                with (dest/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
                    w=csv.DictWriter(f,fieldnames=list(records[0]))
                    w.writeheader()
                    w.writerows(records)
            if (here/'catalog.csv').exists():
                def load(path):
                    with path.open(encoding='utf-8-sig',newline='') as f:
                        return list(csv.reader(f))
                verify(load(here/'catalog.csv')==load(dest/'专题.csv'),'目录与数据库不同')
            if (here/'index.html').exists():
                raw=(here/'index.html').read_text(encoding='utf8').split('id="db">',1)[1].split('</script>',1)[0]
                verify(json.loads(raw)=={k:tables[k] for k in views},'查阅页与数据库不同')
        dest.rename(out)
    print('OK',out,len(tables),'CSV')
if __name__=='__main__':
    run(Path(sys.argv[1]) if len(sys.argv)>1 else here/'output')
