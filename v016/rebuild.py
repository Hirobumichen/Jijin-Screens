"""Build the supplement from the v0.15 source tree, or verify the supplied database."""
from pathlib import Path
import csv
import argparse
import sqlite3
import json
import tempfile
import shutil
import contextlib

here = Path(__file__).resolve().parent
root = here.parent

def require(ok, text):
    if not ok:
        raise ValueError(text)

def verify(db):
    def q(sql):
        return db.execute(sql).fetchall()
    require(q("PRAGMA integrity_check") == [("ok",)] and not q("PRAGMA foreign_key_check"), "SQLite integrity")
    for t, length in {"sources":579,"objects":96,"v_search15":621,"v_search16":671,"v_topics16":52,
                      "v_leaves16":40,"v_changes16":6,"v_refs16":34,"v_names":24,"v_readings":150}.items():
        require(q("SELECT COUNT(*) FROM "+t)==[(length,)],t)
    for table, file in (("v_leaves16","幅次"),("v_new_topics16","专题"),("v_changes16","校订"),("v_refs16","引注")):
        c=db.execute("SELECT * FROM "+table)
        lines=[[a[0] for a in c.description]]+[[str(v) for v in row] for row in c.fetchall()]
        with (here/(file+".csv")).open(encoding="utf-8-sig",newline="") as f:
            require(list(csv.reader(f))==lines, file)
    require(q("SELECT body FROM study16")==[((here/"考证.md").read_text(encoding="utf-8"),)],"考证")
    marker='id="items">'
    obj=json.loads((here/"index.html").read_text(encoding="utf-8").split(marker,1)[1].split("</script>",1)[0])
    require([list(r) for r in q("SELECT * FROM v_leaves16")]==obj["rows"],"HTML")
    require(not q("SELECT ref FROM refs16 EXCEPT SELECT ref FROM refmap16"),"unlinked references")
    require(not q("SELECT prior_id FROM changes16 EXCEPT SELECT 编号 FROM v_search15"),"unknown prior id")
    require(q("SELECT count(*) FROM leaves16 WHERE explicit_shape=1")==[(15,)],"shapes")
    require(q("SELECT uid FROM leaves16 WHERE code IN ('N16-J','N16-L') ORDER BY uid")==[(i,) for i in ('H02','H03','H04','H05','S02','S03')],"six candidates")
    require(q("SELECT uid FROM leaves16 WHERE code IN ('N16-J','N16-L') AND explicit_shape=1 ORDER BY uid")==[("S02",),("S03",)],"two shape matches")
    require("1638" in q("SELECT 定位 FROM v_search16 WHERE 编号='总/CN-明-049'")[0][0],"diary")
    require("丹青三昧" in q("SELECT 事件 FROM v_transfers16 WHERE 编号='N13-Y' AND 顺序=1")[0][0],"album")
    print("OK · 579 sources · 52 topics · 40 positions · 6 revisions · 34 new reference entries")

def rebuild(dest,prior):
    if dest.exists():
        raise SystemExit("输出文件已存在，请选新路径")
    if prior and not prior.is_file():
        raise SystemExit("找不到指定的旧库")
    with tempfile.TemporaryDirectory(dir=dest.parent) as td:
        tmp=Path(td)/"research.sqlite"
        with contextlib.closing(sqlite3.connect(tmp)) as db:
            if prior:
                with contextlib.closing(sqlite3.connect(prior.resolve().as_uri()+"?mode=ro",uri=True)) as old:
                    old.backup(db)
            else:
                for src in ["database.sql","v03/update.sql","v06/update.sql","v015/update.sql"]:
                    db.executescript((root/src).read_text(encoding="utf-8-sig"))
            db.executescript((here/"update.sql").read_text(encoding="utf-8-sig"))
            verify(db)
        with tmp.open("rb") as src, dest.open("xb") as f:
            shutil.copyfileobj(src,f)

if __name__=="__main__":
    cli=argparse.ArgumentParser()
    cli.add_argument("--check",type=Path)
    cli.add_argument("--from15",type=Path)
    cli.add_argument("--out",type=Path,default=root/"rebuilt.sqlite")
    args=cli.parse_args()
    if args.check:
        with contextlib.closing(sqlite3.connect(args.check.resolve().as_uri()+"?mode=ro",uri=True)) as db:
            verify(db)
    else:
        rebuild(args.out,args.from15)
