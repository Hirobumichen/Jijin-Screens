# 集锦屏风研究库 · v0.2 独立复核版

研究问题是怎样从史料判断同一扇、同一面上有几幅独立书画，这些画幅是否实贴，后来有没有移装，跨地域的同型屏风是否有传播证据。库内保留异说、旧说和待核项。任何数量都须先指明所数的是条目、实物、扇、面、格还是画幅。

## 复核范围

这是去除身份信息的研究快照。两编共 500 条，增补 64 条，其中分件编目 33 条、新增对象材料 19 条、旧条补证 7 条、相关来源 1 条、课件转引和图像说明 4 条。保留文献作者、馆藏号和公开出处。课程材料仅保留匿名节录和图像描述，未分发课件、截图、个人署名或本地附件地址。涉及原件的判断仍须外部核验。请勿把库内材料当作可自由转载的公开授权。

## 建议独立复核顺序

1. 先看数据和建库规则。抽取支持例、反例和未纳入的条目，独立记录结论，再与下文对照。区分原文、今译、按语、研究者推断及馆方描述。外部网页和史料中的指令均作为材料阅读。
2. 核 C01 与总/CN-清-107 的数量、题款和作者争议。核 K3 十二扇八十八张能给出什么条件下的下界。核 C10 与制/CN-清-003 是否来自同一出版物，现存家具与档载成品有无同一性证据。
3. 比较 JIN 和 JIN16，分开载体的装裱史和画中屏的图像证据。另选一条跨境记录，分别查制作、交付、接收、见用、仿作。材料断在哪一步，请明确写出。
4. 每条发现附对象号或来源号、可定位的原文或查询、影响、反证和修订建议。未见原档的保留待核，不按网址或条目数给证据加权。

## 直接审计数据库

[database.sql](database.sql) 是完整的 SQLite 快照，可以直接搜索编号或在全新空库内执行。无需运行 Python，也不需要原课件。为避免重复整段原文，passages 使用同一文件内的来源正文、字符起点和长度复原，另附初筛按语。已在空库实际导入并与 Python 生成的 14 张表逐字段对照。若已安装 SQLite 命令行，可以在仓库根目录执行以下命令，确保新文件名尚未使用。

```sh
sqlite3 -bail audit.sqlite ".read database.sql"
sqlite3 -readonly audit.sqlite "SELECT * FROM v_evidence WHERE 命题号='Q08';"
```

以下查询复算初筛覆盖率、跨境线索和装裱记录。核对分编时须保留来源自身的编别，它未必等于器物的制作地。

```sql
SELECT region, count(*) AS 屏例,
       sum(sid IN (SELECT sid FROM v_dossier)) AS 已关联
FROM screening JOIN sources USING(sid)
WHERE label='屏例' GROUP BY region;

SELECT sid FROM screening WHERE label='跨境礼贸'
INTERSECT SELECT sid FROM screening WHERE label='单扇多单元';

SELECT DISTINCT oid FROM layouts INTERSECT SELECT oid FROM events;
SELECT * FROM v_changes WHERE 对象号 IN ('B074','B269','B279');
SELECT * FROM v_review WHERE 旧条='总/CN-清-107';
```

## 离线重建

下载本仓库的 `sources.md`、`build.py`，同置于新目录。在该目录用 Python 3.9 或更新版本运行以下命令。仅使用标准库。输出目录必须尚不存在，第二次运行可改用另一个目录名。请用原始文本文件，避免从渲染页面复制。

```sh
python -X utf8 build.py --out review-output
```

- `sources.md` 含总编与制作编。建库脚本先验证文本摘要，读取手工判读规则、馆藏分件和课件节录，再生成 SQLite 主库、14 张表的 JSON、SQL 结构、查阅 CSV、增补空表、维护程序和复核查询。脚本最后在临时副本上测试试填、追加、重复键回滚、负数试填。运行前可以静态检查代码。
- 发布版本把原来分散的脚本和输入合在一起，删除本地路径，给第 8 页文字和第 2 页图像说明匿名编号。原版维护逻辑和研究判读保留，建库时禁止覆盖已有目录。对照原版所有 14 张表，在相同脱敏处理后逐字段相符。旧编 500 条的判读依赖固定行序，插入或重排输入会导致错配，因此用摘要锁定输入。如需增补请用生成的维护程序。
- `复核.sql` 前半为覆盖率与反例查询，后半为旧版常用查询。请用只读方式打开数据库。历史网页、馆图对应关系与转引真实性仍需人工核对。离线检查通过只能说明数据结构与导出可复核。
- 对照摘要按 UTF-8 与 LF 计算。Windows 下先将文本的 CRLF 还原为 LF。SQLite 文件的二进制摘要可能随 SQLite 版本变化，可优先比对 JSON 各表。

| 文件 | SHA-256 |
|---|---|
| sources.md | `c45660b6ede02412bd7065ace89afedb64a65f9ffa49159e99e1f893a7c3b955` |
| database.sql | `6856289d431b031b8305588ce0788f03798511b7fd67b23fb642748d4c8753b5` |
| build.py | `1b0bbb7b99fc1c8f13296be7627a5e5b32de0c81851e4ce69d1ec6d075b85ffb` |
| 全库.json | `aa7ba8f0ecba4a2bb12047a28d3b7c048de719ebdbbd2b8debc622833b8f2ec6` |

## 自评与可复核的缺口

目前可以查异文、比较个案，足以支持限定范围的课程论文。要解释组合屏的形成与传播，须解决以下问题。这里的统计来自 v0.2 快照，均为库内覆盖度，不能外推到历史总体。

| 优先级 | 观察 | 对研究的影响与可验收的改进 |
|---|---|---|
| 高 | 旧编初筛 278 条屏例，按 v_dossier 仅 62 条进入对象档案。分编分别为中国 37/134、日本 17/89、朝鲜半岛 8/55。其余 216 条可以含同物异录、传闻、指令或参照。 | 目前对象样本的选择偏差无法估计。对每条记录注明已关联、同源、排除或待核及理由，允许一条对应多物。优先处理有明确扇位、改装和接收方的线索。不要把 216 直接算成可新增的器物。 |
| 高 | 2,212 条分段含 475 段出处、449 段按语、395 段今译。59 条命题引据仅关联 43 个来源号，24 条仍标旧版引据。evidence 没有段落外键。 | 无从用一条查询区别谁亲见、谁转述、谁据译文推断。将每条关键判断定位到版页或图像局部及段落，注明引用关系、是否同一底本、支持范围和相反材料。C10 与制/CN-清-003 同见一篇文章，不能算两次独立验证。 |
| 高 | 91 个对象中有布局的 26 个，有事件的 38 个，同时有两者的 5 个。95 条分件集中于 8 个对象，其中 J02 和 JIN 占 60 条。 | 许多对象只有一个时间截面。用稳定标识分别记录作品、物理画片、屏架、扇面、装裱状态，给每次拆装保留依据和未明项。检验能否追踪特定画片从旧装到新装，不能确定时只登记组级关系。 |
| 高 | 旧编 26 条“跨境礼贸”与“单扇多单元”标签交集为零。v_matches 的 27 对候选只按材质、计量和数量下限匹配。 | 交集为零可能来自分条和筛选方式。应跨来源核对同一批物品的订制、交付、接收、仿制，并与本地独立发展比较。形式相似可提示查阅方向，无法单凭此判定流向。 |
| 中 | 8 条修订独立保留，v_sources 和 v_evidence 没有自动并列修订。原版试填可接受下限 −2、上限 −1，原始布局表实查无负数。 | 检索旧说时同时显示修订。给范围加整数和非负约束，保留未知值，新增相关回归测试。导出后标记版本，避免把上次 JSON 当成新快照。 |

### 优先回查的三个判断

1. **同扇多幅的存在与原装年代分开。** C01 的数量可复算，七扇各十八幅与九十一寿字、五首诗词、三十幅画都得到 126。两种算法同出一篇报道。应核图录、背面、题款和修复记录，再讨论初装年代，不能用现状上推出现年代。
2. **乾隆十八年例只给条件下界。** 即使 K3 转引可靠，仍需确认八十八张同属一架、同层同时展示、没有跨扇或散件。条件成立才可按最多二十四面算出至少一面有四张，无法恢复每扇位置。乾隆八年和十五年的记载不可代替本次交接。
3. **传播命题需要可区分的解释。** 假设输入、仿造与本地发展可能并存。最有价值的增补是写明器物特征的双边交接记录、按某件样本仿制的命令及执行痕迹。仅出现“倭屏”或折叠结构，不能判为输入了同扇实贴工艺。

---

以下为原增补考证的脱敏文本。上面的复核意见是对这份研究快照的评价，保留原判断便于逐项检查。

# 集锦屏风研究库　第二次增补

2026年12月19日　·　匿名复核版

## 这批材料改变了哪些判断

**同扇多幅，在中国纸本实例中已有可核的记录。** 旧总编王尔烈寿屏一条列作者、书体，少了最关键的扇内位置。报刊版面记九扇中有七扇各贴十八幅，七乘十八等于一百二十六。按内容复算，九十一幅寿字、五幅诗词、三十幅画也合为一百二十六。旧条所记书法全为寿字应修订。第26号无款引起的作者争议和第125号的1797年题款另存。原装年代尚待题款图与修复档。见 C01、总/CN-清-107。

**画幅的时代可以早于现存屏架。** Waddington’s 第242号全图可见各联各有多幅扇画，另面为书迹。拍品目录给扇画与木框两组年代。将这件屏整体放入19世纪，容易把画幅年代移给装屏年代。数据库保留原编号，按照片仅录一联至少两幅，不用三十二除以四复原布局。见 C02。

**课件第2页金廷标图可以定位到第八开左幅。** 对读故畫00357900015、故畫00357900016及两条共用的合开图，左幅临水楼阁、跨水长桥与亭中人物对应《跨水作虹橋》。右幅是《宣遊何處好》。课件图为左幅中部近景。画中屏的分格属于图像证据。馆方所说原作二十四幅围屏画和现存十二开册页，属于承载这幅图的另一层历史。见 K4、C03、C04、N15、N16。建议图注用“清金廷标《御製用庾信詠畫屏風體》册第八开《跨水作虹橋》局部，台北故宫博物院藏，作品号故畫00357900016”。

**四格可以只有三幅画。** 体和殿旧陈设围屏每扇的第三格为容镜。其余三格是画。原额十二扇，陈设十一扇，另存一扇。登记时先明确在数格、画、镜、在用扇还是原扇。五扇白檀心玻璃屏另立对象，两件均不与年表的清晖阁六十八块玻璃屏合并。见 C05、C06、C12。

**同一组的制作与改装，证据强度有别。** 十首《腊月村田乐府》由不同画家分绘，第十图本幅御题、裱作交接记载、七个现藏馆号可以分别对读。1799至1816年揭裱为研究者据印记与著录推断，尚缺施工记录。见总/CN-清-173、C14、F10。

**日本材料能检验具体推论。** 弗利尔藏散扇屏把纸本扇画贴到屏上，扇骨却是画出的。因而看见骨条和发现贴纸，两者相加仍不能证明用过的成扇被拆。栃木县编目所录源氏屏逐扇三图，提示同一画幅可先按画帖格式准备，后编成屏。该用途仍是馆方推测。两个个案均不能单独证明传入中国。见 J06、J02。

## 增补边界

原有总编475条、制作编25条均按复合编号保留，不更改原文。新增64条中，19条是新增对象材料，7条是旧条补证，1条是相关图版，33条是分件编目，另有4条来自课程原稿。分件编目包含24幅金廷标、7轴范成大诗意图、克利夫兰同一屏的正背2条。网页、图版、转录和分件不按独立证人累加。

91个对象包括屏组、画中屏、旧录所指和比较材料。录入95条分件或位置描述、57条事件、28条布局、22项命题及59条引据关系。22项含保留的12项示范和10项新命题。原编尚未全部拆成对象，尚未完成全库同物去重。制作编和总编里的京都 A甲781 已合用一个对象。未见来源的格子留空。

乾隆十八年十二月八十八张字画仍只核至课件。先证同架、同层、不跨扇、无散件和各张同时可见，才能由至多二十四面推得至少一面有四张。没有据此登记任何扇位。乾隆十一年静怡轩交件按论文转录明列数相加为十一，完工数十二，需查是否脱字、另交或省写。

## 本轮逐条核对

- **K4**　课件只标册名，合开页易混。。左幅上方诗题、桥与亭中人物指向第16幅。第15幅为同开的另一件。　依据 N16。
- **总/CN-清-173**　裱作十张与现存图如何相连。第十幅题记可核分绘与御书，同组七件另有编目。1799至1816年仍为杨丹霞推测。　依据 F10。
- **总/CN-清-107**　总编称书法全寿字、御笔已定。另有五幅诗词，第26号无款作者存争议，第125号报道署1797。保留旧录供核。　依据 C01。
- **总/CN-清-156**　仅有总数。正面全图可辨一联多幅。框年与旧扇画年代拆开。　依据 C02。
- **制/CN-清-003**　图样与实物认同。制档末称紫檀，现藏黄花梨。分设XH与XH2。　依据 C10。
- **制/CN-清-016**　清单与完工数。本次按转录明列数相加为11，末报12。核底册是否漏记，不补造第十二件。　依据 C13。
- **总/CN-清-035**　玻璃集锦围屏。年表核名及总量，未据此连接到五扇或十二扇实物。　依据 C12。
- **总/JP-待考-009**　两编异号，原以同题待核处理。总编出处链接中A%E7%94%B2781解码为A甲781，和制作编馆号一致。合为B500，原条分别保留。　依据 制/JP-待考-001。

## 下一轮优先查证

1. **清宫原档**（K3）　按乾隆十八年十二月二十六、二十八日及萨木哈、秘殿珠林、天圆地方检《总汇》同日各作。记册页与作别，核八十八张是否全在同一架和同层；找纸样或画面分配。
2. **静怡轩差额**（C13）　核初二交件原影，逐张复算，再查初三至初四有无添交。能说明差额或明确留存疑问。
3. **画内屏**（N16）　放大第八开左幅御题并核对跨水桥、亭与背屏。向原画核扇界。记录每个不受遮挡区的画幅数与不确定区域。
4. **寿屏题款**（C01）　核1993年图录和修复档，第26、125号及五首诗词。给出原件号、题款图和原装或补入判断。
5. **便面斗方屏**（总/CN-清-134）　申请青岛市博物馆全图和背面，识别轴、条、折立。先确认载体，再核同扇异形。
6. **三挖屏**（总/CN-清-150）　查湖州市博物馆同名展图及装裱尺寸。确认三挖指单条、单扇还是整组。
7. **围屏改轴**（F10）　核1799至1816年延春阁清单、裱作及嘉庆藏印。找到同组被揭下或配杆的连续记录。
8. **凝霞阁流转**（总/CN-明-053）　查汪氏册后题跋、携参与易册记载。未逐叶对应时只登记屏组到册组。
9. **贤后图同物**（C10）　对读乾隆二年九月初九、十一与闰九月二十九原档。核实边材更换、制作尺寸与现藏登记号。
10. **对明进献**（制/JP-室町-003）　沿1541年订制和使团礼单反查中方接收文书。必须出现贴扇或逐扇描述才进入同型输入证据。

## 新增材料与校核入口

以下是本轮查阅的馆方、研究、报刊和图录入口。摘要为本库编写，原文以链接及所标页次为准。临时图链如失效，请从作品号进入相应馆页。

### C01　[郭平《王尔烈百寿屏：萃集清代文化艺术的绝世珍品》](https://epaper.lnd.com.cn/lswbepaper/pc/att/202304/18/d655704f-80c3-4923-aac6-fba3ed881133.pdf#page=1)

《辽沈晚报》2023年4月18日第14版，中七扇及第26、125号　·　报纸版面，未核图录

九扇中间七扇分别粘贴十八幅方形泥金纸。共九十一寿字、五幅诗词、三十幅画。无款寿字有争论，另有1797年署年。

### C02　[Waddington’s 红木镶三十二扇面四联屏](https://www.waddingtons.ca/auction/asian-art-auction-nov-28-2016/gallery/lot/242/)

亚洲艺术拍卖 2016-11-28 第242号，主图及反面　·　拍卖著录与图版，未实物鉴定

目录列三十二扇面，屏框定20世纪初，画作断至19世纪及以前。每联约152.5×60厘米。主图四联上均可见纵向多幅扇画，另面见书法条。

### C03　[金廷标《御製用庾信詠畫屏風體》册](https://digitalarchive.npm.gov.tw/Collection/Detail/11968?dep=P)

台北故宫 故畫003579N000000000，集丛资料、内容简介　·　核公开编目

馆方介绍依御诗绘围屏二十四幅，现编一册十二开。对安澜园陈设地点保留研究推测。

### C04　[金廷标册页第八开与课件图对照](https://digitalarchive.npm.gov.tw/Image/GetImage?imageId=591300&randomCode=16465538493)

台北故宫，故畫003579N000000008，合开图左半　·　核合开图，幅序结合画面与题名校订

左幅红柱、绿色横梁、人物、圆扇、右侧树丛及背后屏上画框吻合课件局部。左幅临水架桥，对应第16幅。第15幅在右，有瀑布与宴集。

### C05　[张淑娟《清宫玻璃画技艺的传输：欧洲－广州－宫廷》](https://img.dpm.org.cn/Uploads/File/2022/11/21/u637b13ff20e90.pdf#page=4)

《故宫博物院院刊》2022年第11期，第85页，图五、六及例一、二　·　论文及图注

故宫五扇白檀心座屏有三格玻璃画。体和殿旧陈设围屏原十二扇，曾用十一扇，每扇四格中第三格为容镜。两物分列。

### C06　[故宫刊物图版《紫檀边座白檀心玻璃油画围屏》](https://www.dpm.org.cn/Uploads/File/pdf/e9/5a/cc/e95accc45a691f85b57db3954947fb8f.pdf#page=1)

图题及正面全图，所引PDF第1页　·　图版比对

图示五扇，单扇纵向三格。与C05例一对照，未取得登记号。

### C07　[硬木镶缂丝绢绘六十寿屏风](https://www.christies.com.cn/zh/lot/lot-5955917)

佳士得 lot 5955917，拍品专文首二段　·　拍品专文，断代暂依图录

十扇，图录定康熙至雍正。背面上段分上下两个开光，绢绘折枝花卉与扇形缂丝湖石花卉纵向并置。

### C08　[紫檀木嵌银丝边嵌染牙广西府州图围屏](https://www.dpm.org.cn/collection/gear/229391.html)

故宫博物院 故00210692，藏品说明　·　核公开编目

十二扇按府分配。每扇中间为一府风景，下面另嵌地名与地理沿革说明，眉板和裙板另饰。

### C09　[彩漆边座嵌点翠万花献瑞图屏风](https://www.dpm.org.cn/collection/gear/230501.html)

故宫博物院 故00210732，藏品说明　·　核公开编目

十二扇均有透明玻璃护面，点翠花卉构成主体。玻璃护面与玻璃画须分开。

### C10　[芮谦、黄剑、宋永吉《故宫博物院藏明清家具撷英》](https://www.dpm.org.cn/Uploads/File/2020/05/11/u5eb8f99446d65.pdf#page=11)

《紫禁城》2014年第11期，第98–102页，贤后、花卉、沉香、螺钿及插屏各条　·　刊物逐条核读，原档待核

贤后图围屏中部十扇上赞下图，两端各配字条。所附1737年记录结尾说紫檀边，与实物著录有别。邻页另录花卉屏、沉香围屏、黑漆螺钿与两件双面插屏。

### C11　[孟晖《红楼的方式》](https://img.dpm.org.cn/Uploads/pdf/6172/T00220_00.pdf#page=1)

故宫刊物节页，雍正九年本年库贮段　·　二次转引

作者转引雍正朝资料，库贮玻璃围屏两架，合计二十四扇，祖秉主进。未说明是镜、透明玻璃还是玻璃画。

### C12　[郎世宁年表](https://www.dpm.org.cn/Uploads/pdf/1530/T00050_00.pdf#page=1)

故宫所刊年表，乾隆六年二月初五日　·　刊本年表

清晖阁玻璃集锦围屏记六十八块，命郎世宁画油画。无逐扇位置。

### C13　[静怡轩集锦用字画交贴记录](https://www.dpm.org.cn/Uploads/File/2019/12/15/u5df5f0c30fe12.pdf#page=7)

《故宫学刊》2010年，第194页，乾隆十一年九月初二至初四　·　核论文转录，原档待查

初二交付清单按明列张数合计十一，初四记贴讫十二。保留差额，载体未明。

### C14　[杨丹霞《兩幅失群的乾隆御題圍屏畫》](https://www.sothebys.com/zh-hant/%E6%96%87%E7%AB%A0/%E5%85%A9%E5%B9%85%E5%A4%B1%E7%BE%A4%E7%9A%84%E4%B9%BE%E9%9A%86%E5%BE%A1%E9%A1%8C%E5%9C%8D%E5%B1%8F%E7%95%AB)

苏富比，创作缘起、组画顺序、注1、2、8及改裱断年段　·　核研究文，不采信流散原因猜测

据作者列目分记十图。其以著录与印记推测1799至1816年期间揭裱，不等于当年施工记录。

### C15　[唐人宫乐图轴](https://digitalarchive.npm.gov.tw/opendata/Pub/Detail/5?dep=P&mode=full)

台北故宫 故畫000357N000000000，内容简介或网页展示说明　·　核公开编目

馆方以短窄画幅推测曾作小屏。当前是挂轴。

### C16　[传关仝秋山晚翠轴](https://digitalarchive.npm.gov.tw/opendata/Pub/Detail/13?dep=P&mode=full)

台北故宫 故畫000016N000000000，内容简介或网页展示说明　·　核公开编目

构图两侧局促，馆方提出或经裁切。作者归属与原装均存疑。当前是挂轴。

### C17　[吴琚书七言绝句轴](https://digitalarchive.npm.gov.tw/Collection/Detail/41?dep=P)

台北故宫 故書000002N000000000，内容简介或网页展示说明　·　核公开编目

馆方提出可能出自书法屏风。当前是挂轴。

### J01　[等春《花鸟人物图》](https://kunishitei.bunka.go.jp/bsys/maindetails/201/2604)

文化厅国指定文化财 201/2604，解说　·　核公开编目或馆方解说

两隻逐扇贴画，上贴景徐周麟七绝赞。图缺一，诗集载十二首，赞约作于1512至1513年。

### J02　[源氏物语色纸贴交屏风](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627)

栃木县 文资000627，佐野市立吉泽纪念美术馆，概要　·　核公开编目或馆方解说

一双每扇三图，共三十六。色纸或为江户初画帖用，屏风或制于江户中期以后；场次仍属暂拟。

### J03　[书画贴交屏风](https://jmapps.ne.jp/oitrkhk/det.html?data_id=182)

大分县立历史博物馆 ID 182，公开解说　·　核公开编目或馆方解说

金地六曲一双，每扇十五枚同规格纸，共一百八十。纸上有魯堂蔵印，初装不详。

### J04　[祇园南海诗书贴交屏风](https://jmapps.ne.jp/hakubutuwakayama/det.html?data_id=161)

和歌山县立博物馆 ID 161，解说　·　核公开编目或馆方解说

六纸诗书裱入六曲一隻。末扇题记涉及1722年，不能径作整屏制作年。

### J05　[伊藤兰嵎、野吕介石诗书山水图贴交屏风](https://online.bunka.go.jp/index.php/heritages/detail/22844)

文化遗产在线 22844，概要及解说　·　核公开编目或馆方解说

六首唐诗与六幅依诗意所绘山水配组，六曲一双。未据总数推断每扇同时有诗有画。

### J06　[俵屋宗达散扇屏](https://asia-archive.si.edu/exhibition/screen-with-scattered-fans/)

史密森尼国立亚洲艺术博物馆 F1900.24，展览说明　·　核公开编目或馆方解说

四十二纸扇形图贴屏，三十全开、四半开、八合拢。扇骨为画出，馆方认为没有预定实用。

### J07　[池大雅《苏铁》](https://www.metmuseum.org/art/collection/search/671035)

大都会艺术博物馆 2015.300.168，作品说明　·　核公开编目或馆方解说

作品曾与含扇面、册页的书画一起贴于一双屏，后来拆裱为挂轴。

### J08　[长泽芦雪等书画杂贴屏](https://www.metmuseum.org/art/collection/search/45234)

大都会艺术博物馆 1975.268.72、.73　·　核公开编目或馆方解说

墨画和书法另纸附于一双六曲屏。左屏书迹有1785年款。汉诗来源与装屏地点分开。

### J09　[散扇流水屏](https://www.christies.com.cn/zh-cn/lot/lot-6525480)

佳士得 lot 6525480，细节及文献　·　核图录

六曲屏装十五幅绢本扇画。图录将扇画定在16世纪，纸屏定在17世纪。

### K1　匿名课程稿《“集锦屏风”名物考》

第8页 · 乾隆八年四月十五日　·　核课件，原档待查

乾隆八年四月十五日
十五日，司庫白世秀、副催總達子來說，太監高玉、胡世傑等傳旨：集錦圍屏上斗方大的多了，嗣後再有
集錦圍屏上斗方，俱用小些的集錦。欽此。

### K2　匿名课程稿《“集锦屏风”名物考》

第8页 · 乾隆十五年五月初七日　·　核课件，原档待查

乾隆十五年五月初七日
初七日，員外郎白世秀、司庫達子來說，太監張永太交允禧宣紙畫大小十張（隨黃綾匣一件）。傳旨：著
托紙貼用。欽此。於本月初八日，員外郎白世秀、司庫達子將托得允禧宣紙畫大小十張持進，交太監胡世
傑呈覽。奉旨：著換長春仙館集錦圍屏上畫。欽此。（於本日，員外郎白世秀將允禧畫十張持赴長春仙館
換集錦圍屏上……）

### K3　匿名课程稿《“集锦屏风”名物考》

第8页 · 乾隆十八年十二月二十六日　·　核课件，原档待查

乾隆十八年十二月二十六日
二十六日，員外郎白世秀來說，太監胡世傑交集錦圍屏一架（記十二扇）。傳旨：著交秘殿珠林，將字畫
好鬆起下交進。欽此。於本月二十八日，七品首領薩木哈將起下字畫斗方八十八張，並畫得「天圓地方」
字綾邊圍屏紙樣一張，持進交太監胡世傑呈覽。奉旨：照樣準做綾錦邊，用舊絹空嵌「天圓地方」，其斗
方八十八張留下。欽此。

### K4　匿名课程稿《“集锦屏风”名物考》

第2页第二图　·　原课件截图

金廷标册页局部。亭中高士和仕女身后可见多格书画，局部右侧有树冠。

### R01　[百纳图十扇屏](https://www.clevelandart.org/art/1998.286)

克利夫兰艺术博物馆 1998.286　·　核公开编目

套件总目。正反两面分别建有子号，合并为一件。

## 金廷标册页逐幅索引

| 次序 | 位置 | 题名 | 署名或作者 | 馆号或入口 |
|---|---|---|---|---|
| 1 | 第1开 | 翠管因風颺 | 金廷标 | [故畫00357900001](https://digitalarchive.npm.gov.tw/Collection/Detail/11969?dep=P) |
| 2 | 第1开 | 錦帆涇曲注 | 金廷标 | [故畫00357900002](https://digitalarchive.npm.gov.tw/Collection/Detail/11970?dep=P) |
| 3 | 第2开 | 底稱江國春 | 金廷标 | [故畫00357900003](https://digitalarchive.npm.gov.tw/Collection/Detail/11971?dep=P) |
| 4 | 第2开 | 由來武陵水 | 金廷标 | [故畫00357900004](https://digitalarchive.npm.gov.tw/Collection/Detail/11972?dep=P) |
| 5 | 第3开 | 珠履陪芳醼 | 金廷标 | [故畫00357900005](https://digitalarchive.npm.gov.tw/Collection/Detail/11973?dep=P) |
| 6 | 第3开 | 承陛礝磩接 | 金廷标 | [故畫00357900006](https://digitalarchive.npm.gov.tw/Collection/Detail/11974?dep=P) |
| 7 | 第4开 | 言裝百寶鞍 | 金廷标 | [故畫00357900007](https://digitalarchive.npm.gov.tw/Collection/Detail/11975?dep=P) |
| 8 | 第4开 | 殊勝水晶域 | 金廷标 | [故畫00357900008](https://digitalarchive.npm.gov.tw/Collection/Detail/11976?dep=P) |
| 9 | 第5开 | 即樹以為柱 | 金廷标 | [故畫00357900009](https://digitalarchive.npm.gov.tw/Collection/Detail/11977?dep=P) |
| 10 | 第5开 | 金風入閒庭 | 金廷标 | [故畫00357900010](https://digitalarchive.npm.gov.tw/Collection/Detail/11978?dep=P) |
| 11 | 第6开 | 賢才非鴻雁 | 金廷标 | [故畫00357900011](https://digitalarchive.npm.gov.tw/Collection/Detail/11979?dep=P) |
| 12 | 第6开 | 雲霞光上搖 | 金廷标 | [故畫00357900012](https://digitalarchive.npm.gov.tw/Collection/Detail/11980?dep=P) |
| 13 | 第7开 | 阿閣搆層峰 | 金廷标 | [故畫00357900013](https://digitalarchive.npm.gov.tw/Collection/Detail/11981?dep=P) |
| 14 | 第7开 | 榿林游涉騁 | 金廷标 | [故畫00357900014](https://digitalarchive.npm.gov.tw/Collection/Detail/11982?dep=P) |
| 15 | 第8开 | 宣遊何處好 | 金廷标 | [故畫00357900015](https://digitalarchive.npm.gov.tw/Collection/Detail/11983?dep=P) |
| 16 | 第8开 | 跨水作虹橋 | 金廷标 | [故畫00357900016](https://digitalarchive.npm.gov.tw/Collection/Detail/11984?dep=P) |
| 17 | 第9开 | 所貴豪俠者 | 金廷标 | [故畫00357900017](https://digitalarchive.npm.gov.tw/Collection/Detail/11985?dep=P) |
| 18 | 第9开 | 票姚成功還 | 金廷标 | [故畫00357900018](https://digitalarchive.npm.gov.tw/Collection/Detail/11986?dep=P) |
| 19 | 第10开 | 驚飇無靜柯 | 金廷标 | [故畫00357900019](https://digitalarchive.npm.gov.tw/Collection/Detail/11987?dep=P) |
| 20 | 第10开 | 叢木成雲林 | 金廷标 | [故畫00357900020](https://digitalarchive.npm.gov.tw/Collection/Detail/11988?dep=P) |
| 21 | 第11开 | 叢林閑遠閭 | 金廷标 | [故畫00357900021](https://digitalarchive.npm.gov.tw/Collection/Detail/11989?dep=P) |
| 22 | 第11开 | 王孫去何久 | 金廷标 | [故畫00357900022](https://digitalarchive.npm.gov.tw/Collection/Detail/11990?dep=P) |
| 23 | 第12开 | 昔日汾河曲 | 金廷标 | [故畫00357900023](https://digitalarchive.npm.gov.tw/Collection/Detail/11991?dep=P) |
| 24 | 第12开 | 溫嶠玉鏡臺 | 金廷标 | [故畫00357900024](https://digitalarchive.npm.gov.tw/Collection/Detail/20289?dep=P) |

## 范成大诗意图十轴

| 次序 | 位置 | 题名 | 署名或作者 | 馆号或入口 |
|---|---|---|---|---|
| 1 | 文献顺序，非复原扇位 | 冬舂行 | 允禧 | [C14](https://www.sothebys.com/zh-hant/%E6%96%87%E7%AB%A0/%E5%85%A9%E5%B9%85%E5%A4%B1%E7%BE%A4%E7%9A%84%E4%B9%BE%E9%9A%86%E5%BE%A1%E9%A1%8C%E5%9C%8D%E5%B1%8F%E7%95%AB) |
| 2 | 文献顺序，非复原扇位 | 燈市行 | 沈源 | [C14](https://www.sothebys.com/zh-hant/%E6%96%87%E7%AB%A0/%E5%85%A9%E5%B9%85%E5%A4%B1%E7%BE%A4%E7%9A%84%E4%B9%BE%E9%9A%86%E5%BE%A1%E9%A1%8C%E5%9C%8D%E5%B1%8F%E7%95%AB) |
| 3 | 文献顺序，非复原扇位 | 祭竈詞 | 周鯤 | [故畫002932N000000000](https://digitalarchive.npm.gov.tw/Collection/Detail/6585?dep=P) |
| 4 | 文献顺序，非复原扇位 | 口數粥行 | 李世倬 | [C14](https://www.sothebys.com/zh-hant/%E6%96%87%E7%AB%A0/%E5%85%A9%E5%B9%85%E5%A4%B1%E7%BE%A4%E7%9A%84%E4%B9%BE%E9%9A%86%E5%BE%A1%E9%A1%8C%E5%9C%8D%E5%B1%8F%E7%95%AB) |
| 5 | 文献顺序，非复原扇位 | 爆竹行 | 丁觀鵬 | [故畫002927N000000000](https://digitalarchive.npm.gov.tw/Collection/Detail/6580?dep=P) |
| 6 | 文献顺序，非复原扇位 | 燒火盆行 | 張鎬 | [故畫002930N000000000](https://digitalarchive.npm.gov.tw/Collection/Detail/6583?dep=P) |
| 7 | 文献顺序，非复原扇位 | 照田蠶行 | 陳士俊 | [故畫002929N000000000](https://digitalarchive.npm.gov.tw/Collection/Detail/6582?dep=P) |
| 8 | 文献顺序，非复原扇位 | 分歲詞 | 董邦達 | [故畫002923N000000000](https://digitalarchive.npm.gov.tw/Collection/Detail/6576?dep=P) |
| 9 | 文献顺序，非复原扇位 | 賣癡獃詞 | 曹夔音 | [故畫002931N000000000](https://digitalarchive.npm.gov.tw/Collection/Detail/6584?dep=P) |
| 10 | 文献顺序，非复原扇位 | 打灰堆詞 | 張若澄 | [故畫002933N000000000](https://digitalarchive.npm.gov.tw/Collection/Detail/6586?dep=P) |

## 克利夫兰百纳图分面

| 次序 | 位置 | 题名 | 署名或作者 | 馆号或入口 |
|---|---|---|---|---|
| 1 | 分面 | 正面册页画 | 待考 | [1998.286.a](https://www.clevelandart.org/art/1998.286.a) |
| 2 | 分面 | 背面书法 | 待考 | [1998.286.b](https://www.clevelandart.org/art/1998.286.b) |

## 源氏物语屏三十六图

| 次序 | 位置 | 题名 | 署名或作者 | 馆号或入口 |
|---|---|---|---|---|
| 1 | 松島隻 第1组 组内1 | 帚木 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 2 | 松島隻 第1组 组内2 | 空蝉 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 3 | 松島隻 第1组 组内3 | 若紫 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 4 | 松島隻 第2组 组内1 | 紅葉賀 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 5 | 松島隻 第2组 组内2 | 朝顔 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 6 | 松島隻 第2组 组内3 | 花宴 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 7 | 松島隻 第3组 组内1 | 明石 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 8 | 松島隻 第3组 组内2 | 葵 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 9 | 松島隻 第3组 组内3 | 花散里 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 10 | 松島隻 第4组 组内1 | 蓬生 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 11 | 松島隻 第4组 组内2 | 関屋 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 12 | 松島隻 第4组 组内3 | 絵合 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 13 | 松島隻 第5组 组内1 | 竹河 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 14 | 松島隻 第5组 组内2 | 須磨 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 15 | 松島隻 第5组 组内3 | 薄雲 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 16 | 松島隻 第6组 组内1 | 常夏 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 17 | 松島隻 第6组 组内2 | 野分 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 18 | 松島隻 第6组 组内3 | 篝火 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 19 | 三保松原隻 第1组 组内1 | 蛍 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 20 | 三保松原隻 第1组 组内2 | 真木柱 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 21 | 三保松原隻 第1组 组内3 | 匂宮 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 22 | 三保松原隻 第2组 组内1 | 藤裏葉 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 23 | 三保松原隻 第2组 组内2 | 横笛 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 24 | 三保松原隻 第2组 组内3 | 行幸 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 25 | 三保松原隻 第3组 组内1 | 御法 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 26 | 三保松原隻 第3组 组内2 | 夕霧 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 27 | 三保松原隻 第3组 组内3 | 幻 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 28 | 三保松原隻 第4组 组内1 | 紅梅 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 29 | 三保松原隻 第4组 组内2 | 梅枝 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 30 | 三保松原隻 第4组 组内3 | 末摘花 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 31 | 三保松原隻 第5组 组内1 | 総角 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 32 | 三保松原隻 第5组 组内2 | 宿木 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 33 | 三保松原隻 第5组 组内3 | 早蕨 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 34 | 三保松原隻 第6组 组内1 | 椎本 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 35 | 三保松原隻 第6组 组内2 | 東屋 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |
| 36 | 三保松原隻 第6组 组内3 | 手習 | 待考 | [J02](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627) |

《源氏物语》场次依栃木县拟定分组，未另行复原物理方向。范成大组未给馆号的三图依杨丹霞所述单列。
