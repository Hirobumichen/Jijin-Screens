"""Run from any directory with Python 3.9 or later. Creates a fresh sibling folder."""
from pathlib import Path
import sqlite3, csv, hashlib, sys

base = Path(__file__).resolve().parent
raw = (base.parent / 'database.sql').read_bytes().replace(b'\r\n',b'\n')
if hashlib.sha256(raw).hexdigest()!='6856289d431b031b8305588ce0788f03798511b7fd67b23fb642748d4c8753b5':
    sys.exit('请使用公开 v0.2 的 database.sql')
out = Path(sys.argv[1]) if len(sys.argv)>1 else base/'output'
out.mkdir()
db = sqlite3.connect(out/'集锦屏风_v0.3.sqlite')
db.executescript(raw.decode('utf-8'))
db.executescript((base/'update.sql').read_text(encoding='utf-8'))
def rows(sql):
    return db.execute(sql).fetchall()
def check(ok,label):
    if not ok:
        raise ValueError(label)
check(rows('pragma integrity_check')==[('ok',)] and not rows('pragma foreign_key_check'),'SQLite')
for t,n in [('sources',570),('objects',95),('units',151),('v_readings',150),('v_names',24),('v_dossiers',19),('dossiers',6),('v_waka',60),('v_checks',165)]:
    check(rows('select count(*) from '+t)==[(n,)], t)
check(rows("select count(distinct 序号) from v_waka")==[(56,)],'宗善寺')
check(rows("select year from dates where kind='记事' order by year")==[(1903,),(1910,)],'日记')
check(rows("select count(*) from v_names where 用名分组='历史用名'")==[(11,)],'历史用名')
check(rows("select count(*) from v_readings where 编号 in (select sid from readings)")==[(150,)],'判读')
for table,name in [('v_names','用名24'),('v_readings','判读150'),('v_dossiers','个案六则'),('v_waka','宗善寺署名'),('v_checks','查证记录'),('dates','分期纪年'),('families','同源及同物'),('sources','全库来源'),('objects','研究对象'),('units','分件'),('passages','段落索引')]:
    cur=db.execute('select * from '+table)
    with (out/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
        w=csv.writer(f)
        w.writerow([x[0] for x in cur.description])
        w.writerows(cur)
db.close()
print('OK',out)
