# 集锦屏源流考　v0.16

先打开同目录的 [index.html](index.html)。顶部可筛选两册的四十个幅次，往下可读[完整考证](考证.md)、六项校订及三十四条引注。正文及表格可离线查阅。查看书影需要网络。PDF 链接按文件页次定位，部分浏览器需手动翻页。

## 数据说明

- [幅次.csv](幅次.csv) 每行对应一个著录序号。H 表示《六法英华》，S 表示《丹青三昧》。H02 至 H05 共用一题，S20 是一对合裱。旧题中的人名仅作检索。范围字段“明记团扇或斗方”采用严格字面，1 为明记，0 包含其他形制及外形未记。
- [专题.csv](专题.csv) 收十项新判断，N16 开头。引注、旧来源、旧对象和关联旧专题均以空格分隔。在数据库中另有逐项对应表。N16-M 为其余幅次的讨论入口，不能把其中每一幅都算成已查明来路。
- [引注.csv](引注.csv) 记录入口、性质与具体位置。同一书的不同页单列。三十四行不能当作三十四种独立史料。
- [校订.csv](校订.csv) 列四个旧来源编号与两个旧专题编号。涉及整条、第一事、流转第一项和估算限制，须分别看范围说明。保留旧录以便追溯。
- 增补包根目录的 SQLite 已含旧库。v_search16 的 671 行包括 579 条原来源、52 项专题判断、40 个幅次。三种行互有关联，不能相加作为器物总数。v_search15 和原有专题保留原文。新版改读见 v_search16、v_transfers16 和 v_changes16。

## 快速查询

查两件兼有名号与形制线索的画。

```sql
SELECT 幅次号, 册名, 著录归名, 题名简录, 书影直达
FROM v_leaves16
WHERE 对应专题 IN ('N16-J','N16-L') AND 明记团扇或斗方=1;
```

查与旧编明代第53条相连的新专题及出处。

```sql
SELECT DISTINCT t.subject, c.ref, c.title, c.locator, c.url
FROM sourcemap16 AS m
JOIN themes16 AS t USING(code)
JOIN refmap16 AS r USING(code)
JOIN refs16 AS c USING(ref)
WHERE m.sid='总/CN-明-053'
ORDER BY t.subject, c.ref;
```

## 校验和重建

以下命令在解压目录执行。脚本使用 Python 3.9 及以上版本的标准库。首条供已有数据库的读者只读检查。第二条从已有 v0.15 库建立新副本，输出文件须尚不存在。

```sh
python -X utf8 v016/rebuild.py --check 集锦屏风_v0.16.sqlite
python -X utf8 v016/rebuild.py --from15 集锦屏风_v0.15.sqlite --out new16.sqlite
```

仓库下载版可在项目根目录执行下列命令。

```sh
python -X utf8 v016/rebuild.py --out new16.sqlite
```

脚本依次读取原库、v03、v06、v015 和 v016 的 SQL。新版本只添加表和视图。旧视图继续按旧版口径工作。脚本检查数据完整性、外键、CSV 和正文对应关系、候选幅次以及日记断年。重复执行同一份增补 SQL 会遇到表名冲突，请从 v0.15 副本开始。包内不含原书影像。
