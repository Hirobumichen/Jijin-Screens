-- v0.15 | apply once after v06/update.sql
PRAGMA foreign_keys=ON;
BEGIN IMMEDIATE;
CREATE TABLE studies15(ver INTEGER PRIMARY KEY,title TEXT NOT NULL,body TEXT NOT NULL);
CREATE TABLE web15(wid TEXT PRIMARY KEY,url TEXT NOT NULL UNIQUE);
CREATE TABLE citations15(ref TEXT PRIMARY KEY,ver INTEGER NOT NULL REFERENCES studies15, label TEXT NOT NULL, wid TEXT NOT NULL REFERENCES web15);
CREATE TABLE topics15(code TEXT PRIMARY KEY,ver INTEGER REFERENCES studies15,subject TEXT NOT NULL,finding TEXT NOT NULL,limit_note TEXT NOT NULL);
CREATE TABLE topic_refs15(code TEXT REFERENCES topics15,ref TEXT REFERENCES citations15,PRIMARY KEY(code,ref));
CREATE TABLE topic_sources15(code TEXT REFERENCES topics15,sid TEXT REFERENCES sources,PRIMARY KEY(code,sid));
CREATE TABLE topic_objects15(code TEXT REFERENCES topics15,oid TEXT REFERENCES objects,PRIMARY KEY(code,oid));
CREATE TABLE jp_log15(number TEXT PRIMARY KEY CHECK(length(number)=4),date_text TEXT,entry TEXT,scope TEXT,sid TEXT UNIQUE REFERENCES sources,ref TEXT REFERENCES citations15);
CREATE TABLE gifts15(year INTEGER PRIMARY KEY,heading TEXT,direction TEXT,screen TEXT,fan TEXT,scope TEXT,ref TEXT REFERENCES citations15);
CREATE TABLE positions15(code TEXT REFERENCES topics15,unit TEXT,wing TEXT,panel INTEGER CHECK(panel>0),ordinal INTEGER CHECK(ordinal>0),height_cm REAL,width_cm REAL,subject TEXT,basis TEXT,PRIMARY KEY(code,unit));
CREATE TABLE transfers15(code TEXT REFERENCES topics15,sequence INTEGER,dating TEXT,action TEXT,boundary TEXT,PRIMARY KEY(code,sequence));
CREATE TABLE links_between15(first_code TEXT REFERENCES topics15,second_code TEXT REFERENCES topics15,reason TEXT,PRIMARY KEY(first_code,second_code));
INSERT INTO studies15 VALUES (7, '明清集锦屏与东亚贴屏', '# 从小幅到整屏｜明清集锦屏与东亚贴屏
2026年12月19日 · v0.7 独立研究札记

**研究问题**　书画尚未上屏时，哪些已经成套？哪些到了装裱时才组成一套？先看能落在物件上的证据，再讨论称谓和传播。

## 一　明清主体

### M01　汪氏凝霞阁两架画屏｜明人回忆，原状据文献复原
[汪砢玉《珊瑚网》卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44)，检“先君凝霞閣”。

一架斗方，一架团扇，各百叶。汪氏把画归为宋元人笔，追记使用四十余年后霉脱。天启丁卯（1627）闻丧归里后交汤子装册。可以确定在明末改装以前已有按画幅形状分架的陈设。宋元是旧藏归属，1627是归里时间，均不作装屏确年。未见原物，不给每扇分配叶数。两册与两架也不能顺次配对。

### Q01、Q02　王氏母子寿屏｜清代同一家族两次寿庆
[辽阳博物馆馆藏目录](https://www.lnlymuseum.com/cp/index/cid/28.html) · [1788年王母九十寿屏馆图](https://www.lnlymuseum.com/upload/pic/2024-03-14/65f25d10bf7ee.jpg) · [1796年王尔烈七十寿屏馆图](https://www.lnlymuseum.com/upload/pic/2024-03-14/65f25c863519c.jpg)

馆方分别系于乾隆五十三年、嘉庆元年。相隔八年。母屏先作对照候选，不预设同样采用小幅拼贴，更不预设同一作坊。核图要问寿文是否跨扇通读、边界是裁口还是画线、上下屏板是否有同样的寿字装饰。

[《辽宁日报》王尔烈七十寿屏报道](https://news.lnd.com.cn/system/2023/04/17/030399974.shtml)记录子屏为九扇，柴木框，瓷青纸屏心上裱泥金纸字画，寿字沿外围布置，中部安置字画。126幅中寿字91幅，余35幅为算术差。91又可按86幅汉文、4幅满文、1幅蒙藏合书核算。一幅合书只计一件。不能从总数平均反推每扇配置。

### Q03　明清诸家扇面双屏｜后装风险样本
[Jo’s Auction 2026年秋拍第493号](https://josauction.com/en/catalog/detail/2026102101/493/?acsort=14)。图录称十二帧，含居节、宋旭、曹文植等名下作品，后由藏家集装。作者归属从图录，未鉴真。成屏地、成屏年未定，不因在日本拍卖就判为日本装裱，也不按明代原屏计数。

## 二　同一时期的东亚比较

### J01　立林何帛《扇面貼交屏風》
[千叶市美术馆作品页](https://www.ccma-net.jp/collection/works/2434/)。馆定约1736—1763年，纸本金地，二曲一双，每隻167.3×185厘米，全双共十八面。馆方说未见折痕，推测现装以前也可能贴在屏或衬纸上。可用来检验“扇形画一定从实扇拆下”的假设。与M01都按形状聚合，但日本例不能代替汪氏实物检验。馆定作品年代与现装年代分列。

### K01　《百納屛》백납병
[首尔拍卖第154回图录第111号](https://www.seoulauction.com/nas_img/front/homepage/154th_01.pdf#page=20)。十扇共54件，纸绢混用。图录所归单幅跨17—19世纪，装屏确年未明。每扇约五六件，左右各五扇，扇面分别沿斜线排列。图录所归郑敾作品定位为第5扇第2叶、第7扇第3叶、第10扇第3叶，其中两幅款印有裁损。按图录原序记录，未确认观者左右，裁损可能早于本次装屏。作者与年代暂从拍卖说明，待馆藏或著录复核。

## 三　可检验的判断

| 观察 | 能说明什么 | 还缺什么 |
|---|---|---|
| M01形状分架，J01同形汇贴 | 扇面可以成为组织整屏的单位 | 实扇折痕、原扇骨位置、早期装裱记录 |
| Q02寿字在外，K01扇面斜排 | 小幅之间的位置关系构成整屏布局 | 逐扇图、原序、改装痕迹 |
| M01屏改册，Q03小幅集装成屏 | 屏与册、散叶之间有不同改装方向 | 同物尺寸、旧签、藏印、接缝 |
| 同一地区见相似图式 | 可以开展比较 | 论传播须另有舶载清单、委托书、题跋或连续递藏记录 |

## 四　下一次核图的记录单位

每件记屏号、隻号、扇号、单元号、方向依据、材质、轮廓、题款、裁损、折痕、接缝、图源。年代分写单幅制作、初装、改装、最早可核著录。缺项留空。优先核王母屏，再把王尔烈寿屏的边缘寿字与中央单元逐扇对应。未核定的通景画、仿拼贴整纸画、石屏分别作为边界案例。民国广告与润例保留在后续接受史，不参与明清制作年代排序。');
INSERT INTO studies15 VALUES (8, '北宋购画贴屏与晚明凝霞阁', '# 四幅画为何能从屏上拆走？
## 集锦屏源流考之一　北宋购画贴屏与晚明凝霞阁
2026年12月19日｜v0.8 独立增补稿｜材料限于已核电子文本、馆藏目录及研究论文。未直接检验原物。

### 一　最能说明制作工序的是拆画

米芾在《画史》中先讲自己买画、装背，继而引出昭宣使宋用臣看到画后的回忆。两件事要分开。米芾所购“大扇”是谈话的由头，不能据此把宫中屏上的画也定作扇面。

宋用臣所述宫中事分为三段。慈圣光献太后搜购李成名下的画，用来贴屏，供皇帝观看。后来吴丞相夫人入朝，受命辨画。所鉴有四件被判为真，拆下进呈，空缺另购画补入。宋用臣自述又受命装背。米芾听到了当事人的讲述，未声称亲见这架屏。

| 原文检索锚点 | 最小可证事实 | 不作推断 |
|---|---|---|
| 盡購李成畫貼成屏風 | 画在装屏前已有流通与归名 | 整屏为李成亲制 |
| 內以四幀為真 | 有按件鉴别的行为 | 共四扇、只有四画，或四件今日皆真 |
| 拆奉上，別購補之 | 可以拆取并替换画件 | 有活动卡槽、无需重裱，或一扇必贴多幅 |

[米芾《画史》](https://zh.wikisource.org/zh-hant/畫史)，检“宋用臣”。[《米襄阳志林》卷七电子本](https://www.shidianguji.com/book/CADAL02048569/chapter/1l85r2d8jjtpk)相应位置作“四幅”，断句也有差异。两处属同一叙述的传本，不计为独立见证。待核刻本。鉴者与李成的确切世系暂从略。

[《宋史》卷二四二《慈圣光献曹皇后传》](https://zh.wikisource.org/zh-hant/宋史/卷242)记曹后卒于元丰二年冬。若归属无误，太后主持购画贴屏的时间最迟为1079年。此为人物生卒给出的界限，不能写成“1079年制”。原文未称集锦屏。现阶段宜题作“北宋宫中所贴李成名下画屏（拟题）”。

### 二　凝霞阁究竟能推到多早

[汪砢玉《珊瑚网》卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44)，从“凝霞閣舊蔵畫冊”读至“砢玉記”。一架斗方，一架团扇，各百叶。与宋例相比，新增的证据是按画幅形状分架和叶数。宋例的四件出于鉴别，明例的百叶出于编组，两数不能直接比较。

**时间推算**　文中次序为历四十余年、屏画渐霉脱、至天启丁卯闻丧归里、交付装册。若以1627年为四十余年最迟的终点，并按通常年差计算，1627－40＝1587。两架屏很可能在万历前期或更早即已陈设。若霉脱早于归里，起点还可前移。年数是追记，不能精确到1587年，尤不能用宋元画家归属给屏定年。

**可追索的一叶**　前录有巢云子题团扇梅月美人的条目，后记说明《艺圃晶英》尚有巢云子等人的题语。题者、形制和画题三项可联合检索。若找到同题团扇，须再核题诗、旧签、印记及装裱边，仅凭梅、月、美人图像不够。从屏到册有分流，不能直接把此叶指定给某一架。另条题诗中出现“纸屏”也不能当作当前载体的著录。

### 三　东亚早期作品对读

| 对象与年代 | 可核制作特征 | 断代和解释限制 |
|---|---|---|
| 日本本康亲王七十贺屏，研究推约900或901年 | 三首独立祝寿和歌与同一屏相联系，研究者据《古今集》词书判为上屏 | 可比多个题咏围绕一次寿庆组织，尚不能确认其纸张拼缝与每扇布局 |
| 京都光圓寺《京洛月次風俗図扇面流》，京都市定室町末期 | 六曲一隻，波、芦、千鸟为底景，贴24面，23面涉及正月至六月的行事或京都名胜 | 印记支持元信工房归属。登记数量从京都市，论文所述一双与登记不一致，未见另一隻依据 |
| 京都南禅寺《扇面貼交屏風》，扇面约16世纪初至17世纪初 | 八隻，每隻六扇，每扇五面，合240面，论文称各有折痕，35面留有15位禅僧题赞。各面同向等距 | 旧扇复用有物质依据，1617年前已成屏依赖寺传。排列整齐不等于按季节或题材排序 |
| 京都国立博物馆《扇面貼交屏風》 | 六曲一双，馆方说明汇集室町中期至江户的扇面后改装 | 数据库时代栏虽标室町，不能据此给现装断代 |

查阅：[本康亲王贺屏研究，检“本康”](https://www.waseda.jp/flas/glas/assets/uploads/2019/04/ARAI-Hiroki_1196-1183.pdf#page=3) · [京都市登记及图像](https://jmapps.ne.jp/kyotocity_bunka/det.html?data_id=126) · [村木桂子，2014，第3.1节图1、图2](https://doshisha.repo.nii.ac.jp/record/22658/files/042000120006.pdf#page=8) · [京都国立博物馆作品说明](https://knmdb.kyohaku.go.jp/11455.html)。

**比较中的反例**　[千叶市美术馆所藏十八面贴交屏](https://www.ccma-net.jp/collection/works/2434/)未见折痕。两组对象同用扇形纸，入屏以前的用途却可能不同。不可把南禅寺的折扇证据套用于凝霞阁团扇，后者本就不靠折叠开合。

### 四　再早的材料应放在哪一层

[《初学记》卷四引《荆楚岁时记》](https://zh.wikisource.org/zh-hant/初學記/卷第四)记人日剪彩、镂金为人，贴于屏风。能说明附饰，未见征集和装裱多件书画。[《六艺之一录》续编卷十一](https://zh.wikisource.org/zh/六藝之一録_(四庫全書本)/續編卷11)追录宋初将制敕文贴屏示翰林官，可比较文字陈列功能，须追早本。[十二世纪扇面法华经册子](https://emuseum.nich.go.jp/)则可比较扇形纸的组合，但属于册。三者均不计入集锦画屏实物数。

### 五　目前可写入论文的结论

北宋宫廷已经有人把购来的画贴成屏风，并在鉴别后拆补。至晚明汪氏凝霞阁，收藏者还按斗方、团扇分架陈设，屏画损坏后又移入册页。前者说明画可换，后者说明画可分组、改装。两者之间尚缺宋元至明中期的连续记录。日本实物提示另有两种布局，一种让扇面进入画好的背景，一种用等距排列保留单件的可读性。形式相近不能确定传播方向。

**下一步最有辨识力的证据**　优先在宋元书画记、内府赏赐录、明初家藏目录里查“购／收／取＋画＋贴／帖／粘＋屏”和“拆／揭／起下＋画＋补／改装”。命中后必须分清动作主体、所贴物、屏体和画件数量。另搜“巢雲子＋團扇＋梅月美人”及诗句，争取把汪氏文字和现存散叶接上。');
INSERT INTO studies15 VALUES (9, '宋代三屏与南宋嵌画法', '# 三架宋宫画屏，三种做法
## 集锦屏源流考之二　从分画到嵌画
2026年12月19日 · v0.9 独立增补｜据电子文本校读，未核手稿与实物

### 一　同一座宫廷里的三种分工

读米芾所记的李成画屏，最值得留意的是鉴画以后还可以拆补。读郭思所记的两架屏，最值得留意的是动笔之前已经知道谁画什么。搜购和委托都可以让若干人的作品相聚于一屏，留下的证据却很不一样。

| 编号与对象 | 如何分配 | 文献能落实的最小单位 | 仍然未知 |
|---|---|---|---|
| S01 曹太后购李成画屏，续核前稿 | 购画、贴屏、辨真、拆取、另购补入 | 可拆换的画件 | 每扇贴几画，是否同一作者真迹 |
| S02 紫宸殿屏 | 艾宣画鹤四只，崔白画竹，葛守昌画海棠，郭熙画怪石 | 画家各负责的物象 | 各物象是否分纸、是否分扇 |
| S03 内东门小殿屏 | 左掩扇符道隐画松石，正面六幅郭熙画秋景山水，右掩扇李宗成画松石 | 有明确方位的八幅 | 中间六幅是否通景，是否先画后贴 |

**原文定位。** [米芾《画史》](https://zh.wikisource.org/zh-hant/畫史)检“宋用臣”，[郭思《林泉髙致集》四库本](https://zh.wikisource.org/zh-hant/林泉髙致集_(四庫全書本))检“思家有先子手誌”，先读两项合作者总目，再读《画记》“紫宸殿屏”“內東門小殿屏”两条。总目说明郭思据父亲手记叙述，后文“某”指郭熙。手记开头的年月不能逐项套给后面所有工程。

**同地与同人。** 米芾条末提内东门装背，郭思记内东门小殿屏，又在御帐和睿思殿记录中提及宋用臣。两书提供了可对照的宫廷工作环境。一个是装背地点，一个是陈设所在，还没有尺寸、题记或移交记录把两架连为同物。检得的米芾同文传本不能增加独立见证数。

### 二　南宋已经有人说明怎样选小画入屏

赵希鹄《洞天清录》“研屏辨”末条“画屏”以“取名畫，極低小者”起笔，随后说“嵌屏腔亦佳”，还提及古人墨迹。这里的动作是挑选适合屏腔的现成小画。比起只记一件画屏的题名，它多交代了挑选的尺度。比起汪氏的两架百叶屏，它少了复数画件并置的证据。

| 校读事项 | 处理 |
|---|---|
| “玩靣”还是“作翫，面大如小盌” | 电子本断读不同。先保留两读，不能擅改为“扇面”或“纨面” |
| “嵌背” | 暂不据此复原一面书一面画的双面结构 |
| 高尺一二寸、阔尺五六寸 | 见前条“蜀中松林石”，不能移给后一条假定的具体画屏 |
| 成书年代 | 据故宫论文考证，南宋淳祐年间较可能。不是某一架画屏的制作年份 |

核查入口：[《洞天清录》研屏辨](https://zh.wikisource.org/zh-hant/洞天清祿集) · [《古今图书集成》坤舆典第七卷转录](https://zh.wikisource.org/zh-hant/欽定古今圖書集成/方輿彙編/坤輿典/第007卷) · [故宫博物院所载成书年代考证，第3页](https://www.dpm.org.cn/Uploads/File/2018/06/01/u5b1110ac7c51a.pdf#page=3)。两种转录据同一原著，标点差别也可能出于现代整理者。

### 三　一个容易误收的案例

[邓椿《画继》卷十，检“退材所”](https://www.shidianguji.com/mid-page/7483259333900255282)。邓家修第时见工匠拿旧绢山水拭几，认作郭熙画。中使解释宫殿换上古图后，旧作退库。后来这些画获赐，用于宅第屋壁。故事提供了撤画、退库、再用的去向，却没有明确的屏体，故归入装饰画流转，不计作拆屏实例。尤其不能据此追认S02或S03的下落。

### 四　什么材料能真正填补宋元与晚明之间的空白？

[《珊瑚网》卷四十四“凝霞阁旧藏画册”](https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44)把画幅形状、数量、屏架及拆后去向放在同一条里。这是继续倒查时的参照。检索记录应分列“按物象分工”“按幅位分工”“独立画件先存”“同屏多件”“同扇多件”“可拆换”。未说明记作未知，不能填否。

本轮未找到可以坐实元代至明中期中国一扇贴多幅的实例。最有价值的下一条证据应同时出现屏体、复数画件和二者位置，例如“每扇若干叶”，或者一幅保留相邻多件旧裱痕迹的实物。以“屏腔、嵌背、屏面、掩扇、背工、退画、揭取、改册”补检，分别与“小景、片幅、便面、团扇、斗方”组合。既有稿中的北宋、南宋、晚明三个节点可以并列比较，暂不连成师承或传播路线。');
INSERT INTO studies15 VALUES (10, '十五世纪礼单与扇面贴屏', '# 礼单上的扇与屏，何时才能算作扇面屏？
集锦屏源流考之三 · 2026年12月19日 · v0.10 独立增补

## 一　把礼单和器物分开读

[《善邻国宝记》电子本](https://zh.wikisource.org/zh/善鄰國寶記)可用下表的原词定位。计量单位照录，不把双、副、张换算为扇数。年份取文书纪年，不作实物抵达、入藏或制作年。下表选取四笔，不作使团总量统计。

| 文书定位 | 行进方向 | 屏 | 扇 | 校读 |
|---|---|---|---|---|
| 应永八年（1401），检“肥富” | 日本向明 | 屏風三双 | 扇百本 | 另见[日明往还文书三则](https://zh.wikisource.org/zh-hant/應永八至九年日明往還文書三則)，同文只计一次 |
| 景泰二年（1451）八月，检“本字清號” | 日本咨明礼部 | 貼金屏風参副 | 扇壹百把 | 看“右咨礼部”下方落款，前面的正统元年属于上条 |
| 文明四年（1472）《遣朝鮮國書》别幅 | 日本向朝鲜 | 裝金屏風貳張 | 綵畫扇貳佰把 | 两项紧邻，分行区别最清楚。“别幅”在此为附单 |
| 成化十九年（1483）三月，检“馬肆疋” | 日本向明 | 貼金屏風参副 | 扇壹百把 | 仍分列。不能因数额相同推定与1451年同一批货 |

这些材料把明朝和朝鲜放在可以比较的受礼位置。清单列到金饰、彩画与数量，却没说屏上有什么画，更没交代扇子的去向。可以确认的是外交文书列有这两类物品。要证明改装，还需要接收方的内府支用、修理或寺院什物记录。礼单也不能排除屏上另有扇面。

## 二　实物分级

### J10　尾道净土寺《源氏物语图扇面贴交屏风》

[尾道市日本遗产项目作品介绍及图](https://nihonisan-onomichi.jp/news/partner/5044/)，[日本女子大学图书馆馆报第181号，第7页](https://lib.jwu.ac.jp/lib/kanpo181.pdf#page=7)，[2002年展览报道](https://tabisanpo.com/MENU/sannichi2002/20020831a.htm)。

传室町后期土佐派。六曲一双，共十二扇，贴六十幅源氏绘。画面大体按四季排列，藤蔓底画和倾斜角度参与构图。扇面数超过屏扇数，至少一扇承载多幅，平均五幅不证明各扇都贴五幅。也不能从六十幅反推每一个故事章节各占一幅。尾道资料称入寺经过不明。作品归期、初装年、入寺年均分列。没有证据把它列入前述礼单。

### J11　十七世纪《扇面散屏风》

[日本文化遗产在线，482692，附图](https://online.bunka.go.jp/heritages/detail/482692)。六曲一双，六十面。馆方著录单面上弦56.2—56.8厘米，高18.4—18.8厘米。题材横跨不同物语、名所与人物。扇面较大而无折线，馆方倾向于认为起初便供观赏。可以确定扇纸拼贴，尚不能确定画纸最初专为这一架屏而画。

同样是六十面，J10可研究特定故事怎样改按季节读，J11可研究多种题材怎样凭统一纸幅组成一套。与[南禅寺240面案例，村木桂子第3.1节](https://doshisha.repo.nii.ac.jp/record/22658/files/042000120006.pdf#page=8)相比，折痕才是判断旧折扇再用的关键线索之一。团扇不适用这项检验。

### K10　朝鲜《蝴蝶与扇》，晚期对照

[韩国国立中央博物馆，德寿905，逐幅图](https://www.museum.go.kr/MUSEUM/contents/M0502000000.do?relicId=117056&schM=view)。四幅百扇图与四幅花蝶图交替。馆方分别推为朴基骏、南启宇，并提示曾经改装。画中同时出现圆扇和折扇，不能把每个扇形都登记为贴上的独立纸件。八幅是否首次即为同一订单，馆方保留两种解释。此件不用于十五世纪断代。

## 三　回到中国材料

[汪砢玉《珊瑚网》卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44)明说团扇百叶成一架，J10能证明多件上同扇，不能补足汪氏的扇数。元至明中期的中国实例仍待查。本轮没有在《朝鲜王朝实录》中核到与1472年别幅相对应的收讫或改装记录。不能以日本一方文书代替两国互证。

后续优先追查三种资料。一、朝鲜接收文书中屏二张和彩画扇二百把是否同时出现，二、明内府礼物流向是否能落实到具体屏件，三、中国屏的逐扇图、旧裱拼口或明确“每扇”用纸数量的装裱账。核图时以一扇为单位，分别记可见扇形、可确认独立纸件、跨越折缝者和无法判断者。');
INSERT INTO studies15 VALUES (11, '十五世纪贴画与制屏日记', '# 十二片小画上了哪一架屏？
## 集锦屏源流考之四　十五世纪贴画与十六世纪制屏日记
2026年12月19日｜v0.11 研究札记

1490年的日本题跋能证明十二片小画已贴在屏上。1503年的日记能把书写、商量尺寸和贴毕三个动作连起来。这两种记录恰好补充了外交礼单最缺的信息。它们没有提供同一件屏运往明朝的凭据。

### 一　雪舟所画与装屏者分开登记

万里集九《梅花无尽藏》所收雪舟画屏跋，东京文化财研究所年表1168，延德二年（1490）。检“今屏上所貼之小画、十有二片”。“今”落在题跋当下，“贴”落在已见的屏面，“片”数的是小画。后文追述雪舟应求作画。可登记为“雪舟小画十二片贴屏（拟题）”，题跋年1490，至迟当时已成屏。未定绘制年、初装年、装裱者、屏扇数及今藏地。题跋署画归属不等于确认雪舟亲手装屏。十二片既可能分布于十二扇，也可能集中排列，暂不画复原图。

同年《荫凉轩日录》1201条另记相阿弥请求为贴画屏题赞。同条先提马公权铁拐像，不能因为语句相邻就把它列作贴屏画件。

### 二　按原始条目复查

[东京文化财研究所《日本美术年表（15、16世纪）》](https://www.tobunken.go.jp/joho/nenpyo.html)。检索末列四位编号，并与日期核对。下列日期沿年表旧历月日，不换算公历日。年表有摘要及原文节录，未逐一校对手稿。每行是一次记事，不能按行计成屏风件数。

| 年月日 | 文献与事件 | 能证明什么 | 编号 |
|---|---|---|---|
| 1434 七月初六 | 《看闻御记》七夕陈设，内里一双源氏绘扇流屏 | 题材和数量，真贴待核 | 0320 |
| 1443 九月廿二 | 同书，再见源氏绘扇流屏 | 有此图式，未定与前件同一 | 0518 |
| 1486 五月十九 | 《实隆公记》细川家平家绘扇流屏 | 题材扩及平家故事 | 1081 |
| 1489 十二月十二 | 同书，细川赞岐守新调源氏扇流画屏 | 有新制记录，贴法未明 | 1164 |
| 1490 | 《梅花无尽藏》雪舟画屏跋 | 十二片已贴 | 1168 |
| 1490 闰八月十八 | 《荫凉轩日录》相阿弥请赞 | 贴画屏与题赞活动 | 1201 |
| 1503 三月初二 | 《实隆公记》八景屏与选诗歌十二首 | 选文计划，非实贴张数 | 1412 |
| 1503 五月十六 | 同书，奉命书写潇湘八景题赞并进呈 | 题赞另纸制作 | 1414 |
| 1503 五月十七 | 同书，议贴纸尺寸 | 贴前协调 | 1415 |
| 1503 五月十八 | 同书，色纸等悉已贴上 | 明确完成 | 1416 |
| 1526 十一月十三 | 同书，见送来的源氏绘扇面，拟用于贴屏 | 画件先于装屏，未见完成 | 1560 |
| 1532 正月初五 | 《言继卿记》禁里四枚屏风，色纸十六枚，分书《贞观政要》，命校合 | 有人数与分额，未给逐扇落位 | 1604 |

1532条前四人分额为4、3、3、3，合十三。余三枚只是差额。原文后有“等”，不能替末一人径填三枚。四枚屏与十六枚色纸也不能直接改写为每扇实贴四张。

### 三　回查日明交流

[东京国立博物馆展览介绍](https://www.tnm.jp/modules/r_free_page/index.php?id=1889)记雪舟1467年渡明。1434年已有源氏扇流屏的陈设记录，因此把日本扇流图式的出现归于雪舟渡明归来，时序不合。反过来，这条记录没有说独立纸片如何上屏，也不能排除更早的交流。

[郎瑛《七修类稿》卷四十五](https://www.shidianguji.com/zh/book/NA09580/chapter/1m7y5wgs1ut62)将软屏风与多项工艺合举，谈及“东夷”贡献或传入。这可以用来研究明人如何理解器物来源。原文没有把软屏限定为扇面贴屏，也没指明某一使团、画家或图样。

[《善邻国宝记》](https://zh.wikisource.org/zh/善鄰國寶記)中金屏与扇的分列，仍不足以把上述作品与入明礼单相连。潇湘八景和《贞观政要》说明中国题材、文本在日本制屏中的用途，纸张、画件和装裱技法的来源另须证据。

### 四　中国材料还缺哪一环

本轮未核到元至明中期中国同扇多幅的直接记录，亦未查明此前四笔礼单所列屏风的画题。继续追具体作品时，优先核《梅花无尽藏》1168条被年表省略的前后文，找十二片的题材、旧藏人和原配关系。中国题跋应同时检“屏上所贴、片、叶、贴画、装背、拆补”等词，排除只画出扇形的通景画。最值得保留的原文是既写画件数，又写扇数与逐扇位置的一句。');
INSERT INTO studies15 VALUES (12, '凝霞阁团扇与严氏家藏', '# 从屏到册，如何认回一叶？
## 集锦屏源流考之五　凝霞阁团扇与严氏家藏
2026年12月19日 · v0.12 独立札记｜本次据电子文本、书影检索摘录与研究论文。未见凝霞阁原画。

### 一　先把相邻的山水条目拆开

[汪砢玉《珊瑚网》四库本卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44)“凝霞閣舊蔵畫冊”末尾，连续出现巢云子、豫章巢云子、崆峒太史、步蟾子、艮斋。把这段与[《书画彚考》四库本卷三十五](https://zh.wikisource.org/zh-hant/書畫彚考_(四庫全書本)/卷35)“元人梅月美人图”至“唐独册”之前对排，可辨三组条目。编号指文字记录，非实物编号。

| 编号 | 汪氏题署及检索短句 | 《书画彚考》编排 | 目前处理 |
|---|---|---|---|
| NX-A | 巢云子题团扇梅月美人。检“羅浮夢裏時” | 元人梅月美人图，注团扇本 | 可按题者、题材和扇形追查 |
| NX-B | 豫章巢云子题元人山水册。检“半生無事傍煙霞” | 另起元人山水一条 | 此处不注团扇。不能因上下相邻就计为一叶团扇 |
| NX-C | 崆峒太史题团扇山水。检“可人山外更加山” | 元人山水，注团扇本，随后连续录步蟾子、艮斋诗 | 可查团扇，后两诗是否同在一叶待核 |

**检索时要保留异文。** NX-A 首句两种电子转录分作“三吳”和“三弄”。步蟾子诗相应处一作“南董”，一作“南薰”。先取两本共有的短句查图录，再回原刻或实物判断。不能把转录差异直接当成两个古本的异文。另可查[《式古堂书画彙考》第24册扫描本](https://upload.wikimedia.org/wikipedia/commons/e/ef/NLC892-411999021135-39028_式古堂書畫彙考_第24冊.pdf)。

**为什么优先查《艺圃晶英》？** 汪氏追记该册多旧人临本，并举崆峒太史、巢云子的题语。两名与NX-A、NX-C相合，是追查册名的依据。不过“题前册”只把诗落到册的层次，不能指定同一叶。两书串次接近，应先按同一线索处理。后书的“元人”属于目录归属，既不能独立鉴真，也不能给屏架断代。若见散页，应核题诗位置、绢纸、边缘弧度、旧签、钤印及裁口。暂不复原百叶次序。

### 二　严氏家藏里“倭金”后面写了什么

《天水冰山录》“屏风围屏”有一百零八座架的小计。其中可辨“倭金描蝴蝶围屏”五架、“倭金描花草围屏”二架。七架是这两个题材条目的合计。屏架数、屏扇数和贴画数应分别记录。该书另列其他屏风，108不能充作全宅总量。

| 资料 | 用法与限制 |
|---|---|
| [合刊扫描本约第147页](https://upload.wikimedia.org/wikipedia/commons/a/a8/SSID-12462100_明武宗外紀.pdf#page=147) | 在《天水冰山录》部分找“屏風圍屏”，跨页读“蝴蝶”“花草”及小计。当前依据检索转录，非逐字目验 |
| [另一扫描入口](https://upload.wikimedia.org/wikipedia/commons/e/ee/NLC511-023031404010505-32233_明武宗外紀.pdf#page=147) | 同文对查，不另计见证。泥金山水项检索转录有一、二架之异，暂不采用 |
| [知不足斋本第四段](https://ctext.org/wiki.pl?chapter=899585&if=en&remap=gb) | 识别文字另有倭金彩画、金银片等品名，量词多误，勿直接汇总 |
| [张辉《历代“落地屏风”（下）》](https://m.thepaper.cn/newsDetail_forward_22821930) | 复核蝴蝶五架与分项口径，属后人转引 |

清单确实把蝴蝶、花草与倭金围屏联系起来，但未注明制作者、运输路线、折扇旧痕或裱贴方式。它不能填进上一轮日本贡单的“画题”栏。即使将来证明某架为日本制，也还需要独立的装裱证据。

### 三　元墓图像为什么暂不计入

[《物与像：元墓壁面装饰与随葬品共同营造的墓室空间》](https://www.dpm.org.cn/Uploads/File/2018/06/05/u5b1653a97753a.pdf#page=10)“尊者之屏”及图四、图五，将大同地区通壁围屏与河北涿州元墓的围屏床榻作比较。区分屏扇的竖框、建筑分壁和独立画纸的接缝，是判断这种图像的第一步。论文所述多扇环列不足以证明单扇拼贴。

### 四　下一条最有辨识力的证据

优先检索NX-C的“可人山外更加山”与“東風渾不放春閒”，再查题者和同册旧签。若图录只收相同诗文，先记文本相合。能把散页追到汪氏旧册后，再找原屏遗留的裱边与定位。即使认回一叶，也不能据此推出每扇原有几叶。本轮尚未找到元至明中期中国一扇多幅的确证。');
INSERT INTO studies15 VALUES (13, '凝霞阁拆屏后的姚氏线索', '# 集锦屏源流 v0.13｜凝霞阁拆屏后的姚氏线索

## 一　追到一次接洽

汪砢玉[《珊瑚网》卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44)记述了两种不同的流转。分开记录，才能判断将来找到的印章应当与哪本册子核对。

|时间|对象与动作|证据边界|
|---|---|---|
|天启丁卯（1627）闻丧归里后|凝霞阁斗方、团扇二屏各百叶，霉脱后交汤子改装。记《屏山余曲》《艺圃晶英》，余画另选入《英华三昧》两册|1627是归里线索。未载完工日，也未说斗方、团扇各自完整装成一册|
|据叙事次序在己巳秋之前|徽友何秘书携官拣参欲得《屏山》册，汪称“遂以相易”|交换明确，何氏全名待查|
|己巳秋（1629）|纳言姚公兄弟过访西垞，阅画品石，想得到陆子刚制白玉秋葵杯，未果|“未果”指玉杯。此次未点名《艺圃》|
|又过数年|岱芝公委托钱君偕骆友天游来访，谈及《艺圃》，汪记“因取質於姚司冦”|暂记接洽。质可涉及请人评鉴，也须保留质押读法。未见价款、赎还或入藏记录|

## 二　为什么把岱芝公列为姚士慎

[《平湖县志》卷十五](https://www.shidianguji.com/book/NLG312001070755/chapter/1li9cbnf5p0ko)姚士慎条兼具岱芝、通政使、南刑部尚书三项信息。通政与“纳言”、刑部尚书与“司寇”分别相合。最简解释是汪先后以官称和字号指同一人。“伯仲”仍涉及另一位姚氏，其身份待查。

[谈迁《国榷》崇祯九年条，扫描件第55页](https://upload.wikimedia.org/wikipedia/commons/4/4d/NCL-01928_82_國楷.pdf#page=55)记前南刑部尚书姚士慎卒。若上述识别成立，岱芝托人之举落在1629年秋数年后至1636年卒前。官称可能出于追记，不能用尚书任命年硬定来访下限。此处采用公开检索转录，尚待逐字校原叶。

## 三　从团扇反查的结果

NX-C以“可人山外更加山”“東風渾不放春閒”联检，定位到[汪氏《珊瑚网名画题跋》第23册，第11页](https://upload.wikimedia.org/wikipedia/commons/2/24/NLC892-411999012847-101495_汪氏珊瑚網名畫題跋_第23冊.pdf#page=11)与[《式古堂书画汇考》第24册，第12页](https://upload.wikimedia.org/wikipedia/commons/e/ef/NLC892-411999021135-39028_式古堂書畫彙考_第24冊.pdf#page=12)的检索文本。两处属于同一题诗的著录线索。台北故宫公开网页的首句检索未返回可核实的实物条目。全文索引覆盖有限，存佚未定。

汪记《艺圃》有崆峒太史、巢云子题语，故NX-C与NX-A梅月美人均优先沿姚氏线查。题者相合尚不足以逐叶归册。[《式古堂书画汇考》卷三十七引《盘礴漫兴册》](https://ctext.org/wiki.pl?chapter=955847&if=gb)又记凝霞阁另藏当代诸家画册。即使检出汪氏印，也要排除其他册页。

下一步查姚氏家藏目录、题跋和旧签，组合检索“姚士慎／姚仲含／姚岱芝”与“艺圃／晶英／崆峒／巢云”。若出现同诗、同题者及姚氏旧签，再查装裱残边和配页。现阶段仍无法复原每扇叶数，也不能把原屏的制作年代再往前推。');
INSERT INTO studies15 VALUES (14, '散扇归屏与拆屏改册', '# 集锦屏源流 v0.14｜两张散扇怎样回到原屏

2026年12月19日　独立研究札记，续 v0.13

## 一　从两件散扇定位到同一扇屏板

[东京大学1994年展览图录第46、47号](https://umdb.um.u-tokyo.ac.jp/dkankoub/publish_db/1994collection1/tenji_kaiga_46.html)把两件钤“元久”印的纸本墨画与田中喜作1936年刊出的旧照比对。馆方考虑到后期补笔，特别指出画面损伤的位置也吻合。以下位置按图录列举次序配对。

|图录号|扇面|纵×横（厘米）|六曲一双中的位置|
|---|---|---|---|
|46|雪景山水图|20.9×53.8|右隻第四扇，自上第三|
|47|柳に鵯图（柳与鹎）|21.0×52.8|右隻第四扇，自上第四|

此例可以落实到一扇屏板至少贴了四幅。无需用全屏六十面除以十二扇，推定每扇恰好五幅。

- 图录把扇画断为16世纪。箱盖题记据田中转录，寛政丙辰（1796）已称六十枚一双。初装年代、题记所署作者的可信度和拆卸年份分别待核。
- [东京文化财研究所玻璃原板02091](https://www.tobunken.go.jp/materials/glass/23231.html)记摄于1936年3月9日，台账f-025，列田中同年《美术研究》第51号论文。所藏者录作“入江波夫”，东大作“入江波光”。保留异文，未认定此张底片就是发表时所用底片。损伤比对据东大图录，未自行叠图。
- 两面后来分藏，不能据此补写曾经改册。

## 二　另有文书记载由屏改册

[德川美术馆《源氏物语画帖》椎本，图像档案TAM001165](https://images.dnpartcom.jp/ia/workDetail?id=TAM001165)的说明援引附属文书。该作原为屏风，后来改装为手鉴，1675年献给尾张德川家，近年为保存又逐枚托裱。词书、绘画各54枚。现装单页是又一次改装的结果。文书原件未核。

此例说明如何认定装裱形式改变，不能证明原来每扇的布局。与上例合读时，仍须分开登记两个对象。

## 三　凝霞阁的核查次序

[《松风余韵》卷十九姚士慎条](https://www.shidianguji.com/zh/book/NA14021/chapter/1m5bs1sf2ylne)明载“字仲含，號岱芝”，历官有通政使司右通政、刑部右侍郎、尚书，紧接《姚大司寇传》。与上一轮《平湖县志》“字岱芝”有异。人物表以仲含为字、岱芝为号，异文保留。右通政与通政使分列，暂不以官名称呼给接洽断年。

先以NX-C“可人山外更加山”和NX-A梅月美人检索散页。遇到候选，依次核题诗与题者、旧册签及相邻各叶、装裱旧痕与旧图位置。姚氏印即便核真，也只能增加曾经接触的可能。除非有对应文书、旧图或可以拼接的裱边，不把单页分配给具体屏扇。

## 四　中国早期材料的排除项

[《艺文类聚》卷四人日条引《荆楚岁时记》](https://ctext.org/text.pl?if=gb&node=540475)记剪彩、镂金薄贴屏。贴上去的是节日人形饰物。此条留作检索反例，避免把“帖屏风”一律视为集锦屏。元至明中期中国同扇多幅独立书画，本轮未获新确证。上述日本例也不能为中国案例定年或指定传播方向。');
INSERT INTO studies15 VALUES (15, '百衲屏与扇面屏的三种做法', '# 集锦屏源流 v0.15｜百衲屏与扇面屏的三种做法

2026年12月20日　续 v0.7、v0.14，独立札记

## 一　同样的多幅构图，画纸曾经是什么？

把问题拆成两问。第一，小画与屏底是否分属两层材料？第二，独立画纸在上屏前是否另有用途？前一问可以靠裱贴记录或纸边解决，后一问还要靠使用痕迹、委托记录或收藏史。分别记证据，允许第二项留空。

|案例|每扇布局|制作判断|证据限度|
|---|---|---|---|
|京都南禅寺扇面贴交屏|六曲八隻，逐扇五面，合240面|多数扇纸有折痕，支持曾折成扇后再用|不能证明每一面都用过，亦不能据折痕推定使用时间|
|入江家旧藏元久印等扇面屏|六曲一双60面，具体两面见v0.14|田中喜作称除永德印一叶外未见折痕，推测为贴屏预绘|无折痕也可能是未上骨的存纸，不能单凭这一点确认委托|
|刘淑《百衲图》|八扇44幅，各五或六幅|据李仁淑（이인숙）介绍，为此屏专绘小品再贴|依据研究者图说，尚未核装裱报告|
|温阳民俗博物馆《潇湘八景百衲图》|八扇，报道展示其中两扇|墨线分框后作画|作为仿拼贴构图单列，不计入独立画纸数量|

## 二　韩国两屏的可核对细节

[韩文图说第186篇，2023年2月3日](https://www.imaeil.com/page/view/2023013119050481733)署刘淑（유숙，1827—1873）作，三星美术馆Leeum藏。绢本淡彩，单幅约20×30厘米。见圆、长方、扇面、正方、圆角方等形状。若各扇限于五或六幅，44幅意味着五幅扇、六幅扇各四扇。此为计数约束，不能排出左右顺序。画家生卒年不代替现装年代。

[韩文图说第187篇，2023年2月10日](https://www.imaeil.com/page/view/2023020810124844976)刊佚名《潇湘八景百衲图》，纸本水墨设色，每扇77×29.5厘米。此处量整扇，上一例量小画，不可直接比较大小。作者指出以墨线划出画幅边界。这一例能检验中国人物画中所绘屏风的识别标准。即使扇形、圆形和方形同时出现，也须另找纸边、翘角、残损或文字证据。

## 三　日本材料的复查入口

- [田中喜作《扇面散屏風について》，1936年，第1页](https://tobunken.repo.nii.ac.jp/record/7811/files/051_1_Tanaka_Redacted.pdf#page=1)。比较直接画扇形、疑为上屏而预绘、旧扇再用。折痕判据限于折扇，不能套到凝霞阁团扇。
- [同志社大学《日本語・日本文化研究》第12号，第8个PDF页](https://doshisha.repo.nii.ac.jp/record/22658/files/042000120006.pdf#page=8)明言南禅寺每扇五面。此数有文字依据，独立于平均计算。
- [东京文化财研究所原板16703](https://www.tobunken.go.jp/materials/glass/232572.html)登记印章局部，关联渡边一1937年文及[武田恒夫1964年专论](https://ndlsearch.ndl.go.jp/books/R000000004-I792660)。局部照片不能代替整屏图。

## 四　回查中国样本

[汪砢玉《珊瑚网》卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44)记凝霞阁两屏分斗方、团扇，霉脱后改册。可暂录“有独立画叶，原用途未明”。旧题宋元、团扇形制、后改为册三项合起来也不能证明曾装扇柄，更无法排除临本专为屏面绘制的可能。此处为待检假设。

[辽阳王尔烈百寿屏报道](https://news.lnd.com.cn/system/2023/04/17/030399968.shtml)记泥金纸书画126幅。保留v0.7口径。九扇屏的题款、屏心和木框透雕须分项计数，不能按九扇平均还原。

本轮没有把中国同扇多幅实贴的证据推至元明之际。三种做法也不能直接串成先后演进的三个时代。下次核图时优先记录同一扇内两片画纸的边缘、相对位置和旧装痕迹。');
INSERT INTO web15 VALUES ('U001', 'https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44');
INSERT INTO citations15 VALUES ('7.1', 7, '汪砢玉《珊瑚网》卷四十四', 'U001');
INSERT INTO web15 VALUES ('U002', 'https://www.lnlymuseum.com/cp/index/cid/28.html');
INSERT INTO citations15 VALUES ('7.2', 7, '辽阳博物馆馆藏目录', 'U002');
INSERT INTO web15 VALUES ('U003', 'https://www.lnlymuseum.com/upload/pic/2024-03-14/65f25d10bf7ee.jpg');
INSERT INTO citations15 VALUES ('7.3', 7, '1788年王母九十寿屏馆图', 'U003');
INSERT INTO web15 VALUES ('U004', 'https://www.lnlymuseum.com/upload/pic/2024-03-14/65f25c863519c.jpg');
INSERT INTO citations15 VALUES ('7.4', 7, '1796年王尔烈七十寿屏馆图', 'U004');
INSERT INTO web15 VALUES ('U005', 'https://news.lnd.com.cn/system/2023/04/17/030399974.shtml');
INSERT INTO citations15 VALUES ('7.5', 7, '《辽宁日报》王尔烈七十寿屏报道', 'U005');
INSERT INTO web15 VALUES ('U006', 'https://josauction.com/en/catalog/detail/2026102101/493/?acsort=14');
INSERT INTO citations15 VALUES ('7.6', 7, 'Jo’s Auction 2026年秋拍第493号', 'U006');
INSERT INTO web15 VALUES ('U007', 'https://www.ccma-net.jp/collection/works/2434/');
INSERT INTO citations15 VALUES ('7.7', 7, '千叶市美术馆作品页', 'U007');
INSERT INTO web15 VALUES ('U008', 'https://www.seoulauction.com/nas_img/front/homepage/154th_01.pdf#page=20');
INSERT INTO citations15 VALUES ('7.8', 7, '首尔拍卖第154回图录第111号', 'U008');
INSERT INTO web15 VALUES ('U009', 'https://zh.wikisource.org/zh-hant/畫史');
INSERT INTO citations15 VALUES ('8.1', 8, '米芾《画史》', 'U009');
INSERT INTO web15 VALUES ('U010', 'https://www.shidianguji.com/book/CADAL02048569/chapter/1l85r2d8jjtpk');
INSERT INTO citations15 VALUES ('8.2', 8, '《米襄阳志林》卷七电子本', 'U010');
INSERT INTO web15 VALUES ('U011', 'https://zh.wikisource.org/zh-hant/宋史/卷242');
INSERT INTO citations15 VALUES ('8.3', 8, '《宋史》卷二四二《慈圣光献曹皇后传》', 'U011');
INSERT INTO citations15 VALUES ('8.4', 8, '汪砢玉《珊瑚网》卷四十四', 'U001');
INSERT INTO web15 VALUES ('U012', 'https://www.waseda.jp/flas/glas/assets/uploads/2019/04/ARAI-Hiroki_1196-1183.pdf#page=3');
INSERT INTO citations15 VALUES ('8.5', 8, '本康亲王贺屏研究，检“本康”', 'U012');
INSERT INTO web15 VALUES ('U013', 'https://jmapps.ne.jp/kyotocity_bunka/det.html?data_id=126');
INSERT INTO citations15 VALUES ('8.6', 8, '京都市登记及图像', 'U013');
INSERT INTO web15 VALUES ('U014', 'https://doshisha.repo.nii.ac.jp/record/22658/files/042000120006.pdf#page=8');
INSERT INTO citations15 VALUES ('8.7', 8, '村木桂子，2014，第3.1节图1、图2', 'U014');
INSERT INTO web15 VALUES ('U015', 'https://knmdb.kyohaku.go.jp/11455.html');
INSERT INTO citations15 VALUES ('8.8', 8, '京都国立博物馆作品说明', 'U015');
INSERT INTO citations15 VALUES ('8.9', 8, '千叶市美术馆所藏十八面贴交屏', 'U007');
INSERT INTO web15 VALUES ('U016', 'https://zh.wikisource.org/zh-hant/初學記/卷第四');
INSERT INTO citations15 VALUES ('8.10', 8, '《初学记》卷四引《荆楚岁时记》', 'U016');
INSERT INTO web15 VALUES ('U017', 'https://zh.wikisource.org/zh/六藝之一録_(四庫全書本)/續編卷11');
INSERT INTO citations15 VALUES ('8.11', 8, '《六艺之一录》续编卷十一', 'U017');
INSERT INTO web15 VALUES ('U018', 'https://emuseum.nich.go.jp/');
INSERT INTO citations15 VALUES ('8.12', 8, '十二世纪扇面法华经册子', 'U018');
INSERT INTO citations15 VALUES ('9.1', 9, '米芾《画史》', 'U009');
INSERT INTO web15 VALUES ('U019', 'https://zh.wikisource.org/zh-hant/林泉髙致集_(四庫全書本)');
INSERT INTO citations15 VALUES ('9.2', 9, '郭思《林泉髙致集》四库本', 'U019');
INSERT INTO web15 VALUES ('U020', 'https://zh.wikisource.org/zh-hant/洞天清祿集');
INSERT INTO citations15 VALUES ('9.3', 9, '《洞天清录》研屏辨', 'U020');
INSERT INTO web15 VALUES ('U021', 'https://zh.wikisource.org/zh-hant/欽定古今圖書集成/方輿彙編/坤輿典/第007卷');
INSERT INTO citations15 VALUES ('9.4', 9, '《古今图书集成》坤舆典第七卷转录', 'U021');
INSERT INTO web15 VALUES ('U022', 'https://www.dpm.org.cn/Uploads/File/2018/06/01/u5b1110ac7c51a.pdf#page=3');
INSERT INTO citations15 VALUES ('9.5', 9, '故宫博物院所载成书年代考证，第3页', 'U022');
INSERT INTO web15 VALUES ('U023', 'https://www.shidianguji.com/mid-page/7483259333900255282');
INSERT INTO citations15 VALUES ('9.6', 9, '邓椿《画继》卷十，检“退材所”', 'U023');
INSERT INTO citations15 VALUES ('9.7', 9, '《珊瑚网》卷四十四“凝霞阁旧藏画册”', 'U001');
INSERT INTO web15 VALUES ('U024', 'https://zh.wikisource.org/zh/善鄰國寶記');
INSERT INTO citations15 VALUES ('10.1', 10, '《善邻国宝记》电子本', 'U024');
INSERT INTO web15 VALUES ('U025', 'https://zh.wikisource.org/zh-hant/應永八至九年日明往還文書三則');
INSERT INTO citations15 VALUES ('10.2', 10, '日明往还文书三则', 'U025');
INSERT INTO web15 VALUES ('U026', 'https://nihonisan-onomichi.jp/news/partner/5044/');
INSERT INTO citations15 VALUES ('10.3', 10, '尾道市日本遗产项目作品介绍及图', 'U026');
INSERT INTO web15 VALUES ('U027', 'https://lib.jwu.ac.jp/lib/kanpo181.pdf#page=7');
INSERT INTO citations15 VALUES ('10.4', 10, '日本女子大学图书馆馆报第181号，第7页', 'U027');
INSERT INTO web15 VALUES ('U028', 'https://tabisanpo.com/MENU/sannichi2002/20020831a.htm');
INSERT INTO citations15 VALUES ('10.5', 10, '2002年展览报道', 'U028');
INSERT INTO web15 VALUES ('U029', 'https://online.bunka.go.jp/heritages/detail/482692');
INSERT INTO citations15 VALUES ('10.6', 10, '日本文化遗产在线，482692，附图', 'U029');
INSERT INTO citations15 VALUES ('10.7', 10, '南禅寺240面案例，村木桂子第3.1节', 'U014');
INSERT INTO web15 VALUES ('U030', 'https://www.museum.go.kr/MUSEUM/contents/M0502000000.do?relicId=117056&schM=view');
INSERT INTO citations15 VALUES ('10.8', 10, '韩国国立中央博物馆，德寿905，逐幅图', 'U030');
INSERT INTO citations15 VALUES ('10.9', 10, '汪砢玉《珊瑚网》卷四十四', 'U001');
INSERT INTO web15 VALUES ('U031', 'https://www.tobunken.go.jp/joho/nenpyo.html');
INSERT INTO citations15 VALUES ('11.1', 11, '东京文化财研究所《日本美术年表（15、16世纪）》', 'U031');
INSERT INTO web15 VALUES ('U032', 'https://www.tnm.jp/modules/r_free_page/index.php?id=1889');
INSERT INTO citations15 VALUES ('11.2', 11, '东京国立博物馆展览介绍', 'U032');
INSERT INTO web15 VALUES ('U033', 'https://www.shidianguji.com/zh/book/NA09580/chapter/1m7y5wgs1ut62');
INSERT INTO citations15 VALUES ('11.3', 11, '郎瑛《七修类稿》卷四十五', 'U033');
INSERT INTO citations15 VALUES ('11.4', 11, '《善邻国宝记》', 'U024');
INSERT INTO citations15 VALUES ('12.1', 12, '汪砢玉《珊瑚网》四库本卷四十四', 'U001');
INSERT INTO web15 VALUES ('U034', 'https://zh.wikisource.org/zh-hant/書畫彚考_(四庫全書本)/卷35');
INSERT INTO citations15 VALUES ('12.2', 12, '《书画彚考》四库本卷三十五', 'U034');
INSERT INTO web15 VALUES ('U035', 'https://upload.wikimedia.org/wikipedia/commons/e/ef/NLC892-411999021135-39028_式古堂書畫彙考_第24冊.pdf');
INSERT INTO citations15 VALUES ('12.3', 12, '《式古堂书画彙考》第24册扫描本', 'U035');
INSERT INTO web15 VALUES ('U036', 'https://upload.wikimedia.org/wikipedia/commons/a/a8/SSID-12462100_明武宗外紀.pdf#page=147');
INSERT INTO citations15 VALUES ('12.4', 12, '合刊扫描本约第147页', 'U036');
INSERT INTO web15 VALUES ('U037', 'https://upload.wikimedia.org/wikipedia/commons/e/ee/NLC511-023031404010505-32233_明武宗外紀.pdf#page=147');
INSERT INTO citations15 VALUES ('12.5', 12, '另一扫描入口', 'U037');
INSERT INTO web15 VALUES ('U038', 'https://ctext.org/wiki.pl?chapter=899585&if=en&remap=gb');
INSERT INTO citations15 VALUES ('12.6', 12, '知不足斋本第四段', 'U038');
INSERT INTO web15 VALUES ('U039', 'https://m.thepaper.cn/newsDetail_forward_22821930');
INSERT INTO citations15 VALUES ('12.7', 12, '张辉《历代“落地屏风”（下）》', 'U039');
INSERT INTO web15 VALUES ('U040', 'https://www.dpm.org.cn/Uploads/File/2018/06/05/u5b1653a97753a.pdf#page=10');
INSERT INTO citations15 VALUES ('12.8', 12, '《物与像：元墓壁面装饰与随葬品共同营造的墓室空间》', 'U040');
INSERT INTO citations15 VALUES ('13.1', 13, '《珊瑚网》卷四十四', 'U001');
INSERT INTO web15 VALUES ('U041', 'https://www.shidianguji.com/book/NLG312001070755/chapter/1li9cbnf5p0ko');
INSERT INTO citations15 VALUES ('13.2', 13, '《平湖县志》卷十五', 'U041');
INSERT INTO web15 VALUES ('U042', 'https://upload.wikimedia.org/wikipedia/commons/4/4d/NCL-01928_82_國楷.pdf#page=55');
INSERT INTO citations15 VALUES ('13.3', 13, '谈迁《国榷》崇祯九年条，扫描件第55页', 'U042');
INSERT INTO web15 VALUES ('U043', 'https://upload.wikimedia.org/wikipedia/commons/2/24/NLC892-411999012847-101495_汪氏珊瑚網名畫題跋_第23冊.pdf#page=11');
INSERT INTO citations15 VALUES ('13.4', 13, '汪氏《珊瑚网名画题跋》第23册，第11页', 'U043');
INSERT INTO web15 VALUES ('U044', 'https://upload.wikimedia.org/wikipedia/commons/e/ef/NLC892-411999021135-39028_式古堂書畫彙考_第24冊.pdf#page=12');
INSERT INTO citations15 VALUES ('13.5', 13, '《式古堂书画汇考》第24册，第12页', 'U044');
INSERT INTO web15 VALUES ('U045', 'https://ctext.org/wiki.pl?chapter=955847&if=gb');
INSERT INTO citations15 VALUES ('13.6', 13, '《式古堂书画汇考》卷三十七引《盘礴漫兴册》', 'U045');
INSERT INTO web15 VALUES ('U046', 'https://umdb.um.u-tokyo.ac.jp/dkankoub/publish_db/1994collection1/tenji_kaiga_46.html');
INSERT INTO citations15 VALUES ('14.1', 14, '东京大学1994年展览图录第46、47号', 'U046');
INSERT INTO web15 VALUES ('U047', 'https://www.tobunken.go.jp/materials/glass/23231.html');
INSERT INTO citations15 VALUES ('14.2', 14, '东京文化财研究所玻璃原板02091', 'U047');
INSERT INTO web15 VALUES ('U048', 'https://images.dnpartcom.jp/ia/workDetail?id=TAM001165');
INSERT INTO citations15 VALUES ('14.3', 14, '德川美术馆《源氏物语画帖》椎本，图像档案TAM001165', 'U048');
INSERT INTO web15 VALUES ('U049', 'https://www.shidianguji.com/zh/book/NA14021/chapter/1m5bs1sf2ylne');
INSERT INTO citations15 VALUES ('14.4', 14, '《松风余韵》卷十九姚士慎条', 'U049');
INSERT INTO web15 VALUES ('U050', 'https://ctext.org/text.pl?if=gb&node=540475');
INSERT INTO citations15 VALUES ('14.5', 14, '《艺文类聚》卷四人日条引《荆楚岁时记》', 'U050');
INSERT INTO web15 VALUES ('U051', 'https://www.imaeil.com/page/view/2023013119050481733');
INSERT INTO citations15 VALUES ('15.1', 15, '韩文图说第186篇，2023年2月3日', 'U051');
INSERT INTO web15 VALUES ('U052', 'https://www.imaeil.com/page/view/2023020810124844976');
INSERT INTO citations15 VALUES ('15.2', 15, '韩文图说第187篇，2023年2月10日', 'U052');
INSERT INTO web15 VALUES ('U053', 'https://tobunken.repo.nii.ac.jp/record/7811/files/051_1_Tanaka_Redacted.pdf#page=1');
INSERT INTO citations15 VALUES ('15.3', 15, '田中喜作《扇面散屏風について》，1936年，第1页', 'U053');
INSERT INTO citations15 VALUES ('15.4', 15, '同志社大学《日本語・日本文化研究》第12号，第8个PDF页', 'U014');
INSERT INTO web15 VALUES ('U054', 'https://www.tobunken.go.jp/materials/glass/232572.html');
INSERT INTO citations15 VALUES ('15.5', 15, '东京文化财研究所原板16703', 'U054');
INSERT INTO web15 VALUES ('U055', 'https://ndlsearch.ndl.go.jp/books/R000000004-I792660');
INSERT INTO citations15 VALUES ('15.6', 15, '武田恒夫1964年专论', 'U055');
INSERT INTO citations15 VALUES ('15.7', 15, '汪砢玉《珊瑚网》卷四十四', 'U001');
INSERT INTO web15 VALUES ('U056', 'https://news.lnd.com.cn/system/2023/04/17/030399968.shtml');
INSERT INTO citations15 VALUES ('15.8', 15, '辽阳王尔烈百寿屏报道', 'U056');
INSERT INTO topics15 VALUES ('N07-M01', 7, '凝霞阁两屏', '斗方与团扇各一架，每架百叶。', '屏扇数、改装日期及逐叶去向未详。');
INSERT INTO topic_refs15 VALUES ('N07-M01', '7.1');
INSERT INTO topic_sources15 VALUES ('N07-M01', '总/CN-明-053');
INSERT INTO topic_objects15 VALUES ('N07-M01', 'B074');
INSERT INTO topic_objects15 VALUES ('N07-M01', 'B074b');
INSERT INTO topics15 VALUES ('N07-Q01', 7, '王母九十寿屏', '辽阳馆方系于1788年，先作同一家族的比较例。', '未确认小幅拼贴。');
INSERT INTO topic_refs15 VALUES ('N07-Q01', '7.2');
INSERT INTO topic_refs15 VALUES ('N07-Q01', '7.3');
INSERT INTO topics15 VALUES ('N07-Q02', 7, '王尔烈七十寿屏', '馆方系于1796年。报道列126幅，其中寿字91幅，86汉文、4满文与1蒙藏合书。', '馆定年与旧库1797年单幅题年并存。');
INSERT INTO topic_refs15 VALUES ('N07-Q02', '7.2');
INSERT INTO topic_refs15 VALUES ('N07-Q02', '7.4');
INSERT INTO topic_refs15 VALUES ('N07-Q02', '7.5');
INSERT INTO topic_sources15 VALUES ('N07-Q02', 'C01');
INSERT INTO topic_sources15 VALUES ('N07-Q02', '总/CN-清-107');
INSERT INTO topic_objects15 VALUES ('N07-Q02', 'WANG');
INSERT INTO topics15 VALUES ('N07-Q03', 7, '明清诸家扇面双屏', '拍卖第493号称十二帧后经集装。', '未鉴真，拍卖地不定装屏地。');
INSERT INTO topic_refs15 VALUES ('N07-Q03', '7.6');
INSERT INTO topics15 VALUES ('N07-J01', 7, '立林何帛扇面贴交屏', '二曲一双，十八面，馆方未见折痕。', '不能径作实扇拆用。');
INSERT INTO topic_refs15 VALUES ('N07-J01', '7.7');
INSERT INTO topics15 VALUES ('N07-K01', 7, '百納屛', '首尔拍卖第154回第111号，十扇五十四件，按图录记三处扇位。', '作者、方向和裁损时间待核。');
INSERT INTO topic_refs15 VALUES ('N07-K01', '7.8');
INSERT INTO topics15 VALUES ('N08-S01', 8, '李成名下画屏', '《画史》宋用臣所述购画、贴屏、辨画、拆取四帧、另购补入。', '《志林》四幅属同一叙述。1079为有条件的上限。');
INSERT INTO topic_refs15 VALUES ('N08-S01', '8.1');
INSERT INTO topic_refs15 VALUES ('N08-S01', '8.2');
INSERT INTO topic_refs15 VALUES ('N08-S01', '8.3');
INSERT INTO topic_sources15 VALUES ('N08-S01', '总/CN-宋-004');
INSERT INTO topic_objects15 VALUES ('N08-S01', 'B018');
INSERT INTO topics15 VALUES ('N08-NX', 8, '凝霞阁陈设时间', '若以归里年倒推四十余年，陈设或已在万历前期。', '1587是估算参照年，未定初装。');
INSERT INTO topic_refs15 VALUES ('N08-NX', '8.4');
INSERT INTO topic_sources15 VALUES ('N08-NX', '总/CN-明-053');
INSERT INTO topic_objects15 VALUES ('N08-NX', 'B074');
INSERT INTO topic_objects15 VALUES ('N08-NX', 'B074b');
INSERT INTO topics15 VALUES ('N08-JP1', 8, '本康亲王贺屏', '研究把三首祝歌与一屏相联。', '拼缝与逐扇布局未知。');
INSERT INTO topic_refs15 VALUES ('N08-JP1', '8.5');
INSERT INTO topics15 VALUES ('N08-JP2', 8, '光圆寺扇面流', '京都市登记六曲一隻，底景贴二十四面。', '论文一双与登记有异。');
INSERT INTO topic_refs15 VALUES ('N08-JP2', '8.6');
INSERT INTO topic_refs15 VALUES ('N08-JP2', '8.7');
INSERT INTO topic_sources15 VALUES ('N08-JP2', '总/JP-室町-016');
INSERT INTO topic_objects15 VALUES ('N08-JP2', 'B316');
INSERT INTO topics15 VALUES ('N08-JP3', 8, '南禅寺扇面屏', '八隻各六扇，每扇五面，有折痕。', '1617年前成屏依赖寺传。');
INSERT INTO topic_refs15 VALUES ('N08-JP3', '8.7');
INSERT INTO topic_sources15 VALUES ('N08-JP3', '总/JP-室町-013');
INSERT INTO topics15 VALUES ('N08-JP4', 8, '京都国立博物馆扇面屏', '多时期扇面后汇集成屏，与千叶屏对读。', '时代栏不能给现装断年。');
INSERT INTO topic_refs15 VALUES ('N08-JP4', '8.8');
INSERT INTO topic_refs15 VALUES ('N08-JP4', '8.9');
INSERT INTO topic_sources15 VALUES ('N08-JP4', '制/JP-待考-001');
INSERT INTO topic_objects15 VALUES ('N08-JP4', 'B500');
INSERT INTO topics15 VALUES ('N08-EX', 8, '附饰、制敕与法华经册子', '分列节日附饰、文字陈列与扇形册。', '均不计集锦画屏。法华经链接只到平台。');
INSERT INTO topic_refs15 VALUES ('N08-EX', '8.10');
INSERT INTO topic_refs15 VALUES ('N08-EX', '8.11');
INSERT INTO topic_refs15 VALUES ('N08-EX', '8.12');
INSERT INTO topics15 VALUES ('N09-S01', 9, '宋宫拆补复核', '购画贴屏后仍可逐件拆换。', '与内东门小殿屏同物未证。');
INSERT INTO topic_refs15 VALUES ('N09-S01', '9.1');
INSERT INTO topic_sources15 VALUES ('N09-S01', '总/CN-宋-004');
INSERT INTO topic_objects15 VALUES ('N09-S01', 'B018');
INSERT INTO topics15 VALUES ('N09-S02', 9, '紫宸殿屏', '艾宣、崔白、葛守昌、郭熙按物象分工。', '分纸、分扇均未明。');
INSERT INTO topic_refs15 VALUES ('N09-S02', '9.2');
INSERT INTO topic_sources15 VALUES ('N09-S02', '总/CN-宋-007');
INSERT INTO topics15 VALUES ('N09-S03', 9, '内东门小殿屏', '左右掩扇各有画家，正面六幅由郭熙画秋景。', '不能推定通景或贴画。');
INSERT INTO topic_refs15 VALUES ('N09-S03', '9.2');
INSERT INTO topic_sources15 VALUES ('N09-S03', '总/CN-宋-007');
INSERT INTO topics15 VALUES ('N09-IN', 9, '研屏辨', '赵希鹄记取小画嵌入屏腔。', '未记同屏画件数量。与旧库装褙条同书异段。');
INSERT INTO topic_refs15 VALUES ('N09-IN', '9.3');
INSERT INTO topic_refs15 VALUES ('N09-IN', '9.4');
INSERT INTO topic_refs15 VALUES ('N09-IN', '9.5');
INSERT INTO topic_sources15 VALUES ('N09-IN', '总/CN-宋-014');
INSERT INTO topics15 VALUES ('N09-EX', 9, '邓家旧绢流转', '旧作退库后移作屋壁装饰，比较凝霞阁。', '缺少屏体，不认作拆屏。');
INSERT INTO topic_refs15 VALUES ('N09-EX', '9.6');
INSERT INTO topic_refs15 VALUES ('N09-EX', '9.7');
INSERT INTO topics15 VALUES ('N10-G', 10, '礼单四笔', '1401、1451、1472、1483年文书分列屏与扇。', '无对应收讫、改装凭证。旧编仅回接1401年。');
INSERT INTO topic_refs15 VALUES ('N10-G', '10.1');
INSERT INTO topic_refs15 VALUES ('N10-G', '10.2');
INSERT INTO topic_sources15 VALUES ('N10-G', '制/JP-室町-001');
INSERT INTO topic_objects15 VALUES ('N10-G', 'B493');
INSERT INTO topics15 VALUES ('N10-J10', 10, '尾道净土寺源氏屏', '六曲一双，六十幅源氏绘。', '平均数不能替代逐扇计数。');
INSERT INTO topic_refs15 VALUES ('N10-J10', '10.3');
INSERT INTO topic_refs15 VALUES ('N10-J10', '10.4');
INSERT INTO topic_refs15 VALUES ('N10-J10', '10.5');
INSERT INTO topic_sources15 VALUES ('N10-J10', '总/JP-室町-014');
INSERT INTO topics15 VALUES ('N10-J11', 10, '扇面散屏风', '六曲一双六十面，未见折线。与南禅寺对照。', '不能确定为本屏特制。');
INSERT INTO topic_refs15 VALUES ('N10-J11', '10.6');
INSERT INTO topic_refs15 VALUES ('N10-J11', '10.7');
INSERT INTO topics15 VALUES ('N10-K10', 10, '蝴蝶与扇', '德寿905，四幅百扇图与四幅花蝶交替。', '扇形纹样不计为独立纸件。');
INSERT INTO topic_refs15 VALUES ('N10-K10', '10.8');
INSERT INTO topics15 VALUES ('N10-NX', 10, '凝霞阁与礼单', '团扇百叶成架见于汪氏记述。', '不能以日本实物补足中国扇位。');
INSERT INTO topic_refs15 VALUES ('N10-NX', '10.9');
INSERT INTO topic_sources15 VALUES ('N10-NX', '总/CN-明-053');
INSERT INTO topic_objects15 VALUES ('N10-NX', 'B074b');
INSERT INTO topics15 VALUES ('N11-JP', 11, '雪舟贴画与制屏日记', '1490年题跋有十二片。1503年五月十六至十八先书、议尺寸、贴毕。', '年表分列十二事，保留旧历。');
INSERT INTO topic_refs15 VALUES ('N11-JP', '11.1');
INSERT INTO topics15 VALUES ('N11-EX', 11, '交流时序', '1434年扇流陈设早于雪舟1467年渡明。', '软屏和金屏题名不足以说明传播路线。');
INSERT INTO topic_refs15 VALUES ('N11-EX', '11.2');
INSERT INTO topic_refs15 VALUES ('N11-EX', '11.3');
INSERT INTO topic_refs15 VALUES ('N11-EX', '11.4');
INSERT INTO topics15 VALUES ('N12-NX-A', 12, '梅月美人', '巢云子，检“羅浮夢裏時”，团扇本。', '三吳与三弄待校。');
INSERT INTO topic_refs15 VALUES ('N12-NX-A', '12.1');
INSERT INTO topic_refs15 VALUES ('N12-NX-A', '12.2');
INSERT INTO topic_refs15 VALUES ('N12-NX-A', '12.3');
INSERT INTO topic_sources15 VALUES ('N12-NX-A', '总/CN-明-053');
INSERT INTO topics15 VALUES ('N12-NX-B', 12, '元人山水册', '豫章巢云子，检“半生無事傍煙霞”。', '条目相邻，未注团扇。');
INSERT INTO topic_refs15 VALUES ('N12-NX-B', '12.1');
INSERT INTO topic_refs15 VALUES ('N12-NX-B', '12.2');
INSERT INTO topic_sources15 VALUES ('N12-NX-B', '总/CN-明-053');
INSERT INTO topics15 VALUES ('N12-NX-C', 12, '团扇山水', '崆峒太史，检“可人山外更加山”。', '步蟾子、艮斋题诗是否同叶未明。');
INSERT INTO topic_refs15 VALUES ('N12-NX-C', '12.1');
INSERT INTO topic_refs15 VALUES ('N12-NX-C', '12.2');
INSERT INTO topic_refs15 VALUES ('N12-NX-C', '12.3');
INSERT INTO topic_sources15 VALUES ('N12-NX-C', '总/CN-明-053');
INSERT INTO topics15 VALUES ('N12-Y', 12, '严氏家藏', '倭金描蝴蝶五架、花草二架，小计栏一百零八座架。', '同文不重计，不推产地与装法。');
INSERT INTO topic_refs15 VALUES ('N12-Y', '12.4');
INSERT INTO topic_refs15 VALUES ('N12-Y', '12.5');
INSERT INTO topic_refs15 VALUES ('N12-Y', '12.6');
INSERT INTO topic_refs15 VALUES ('N12-Y', '12.7');
INSERT INTO topics15 VALUES ('N12-EX', 12, '元墓围屏图像', '通壁围屏、围屏床榻可比较。', '竖框未必是纸缝。');
INSERT INTO topic_refs15 VALUES ('N12-EX', '12.8');
INSERT INTO topics15 VALUES ('N13-Y', 13, '姚氏接洽', '易参与访姚分录，岱芝公暂系姚士慎。', '質字可能涉及评鉴或质押，入藏待证。');
INSERT INTO topic_refs15 VALUES ('N13-Y', '13.1');
INSERT INTO topic_refs15 VALUES ('N13-Y', '13.2');
INSERT INTO topic_refs15 VALUES ('N13-Y', '13.3');
INSERT INTO topic_sources15 VALUES ('N13-Y', '总/CN-明-053');
INSERT INTO topics15 VALUES ('N13-NX-C', 13, '题诗复查', '两种检索文本同见题诗。', '仅凭诗句、汪氏印不能定位某叶。');
INSERT INTO topic_refs15 VALUES ('N13-NX-C', '13.4');
INSERT INTO topic_refs15 VALUES ('N13-NX-C', '13.5');
INSERT INTO topic_refs15 VALUES ('N13-NX-C', '13.6');
INSERT INTO topic_sources15 VALUES ('N13-NX-C', '总/CN-明-053');
INSERT INTO topics15 VALUES ('N14-F', 14, '散扇归屏', '东京大学图录46、47号分配到右隻第四扇第三及第四位置。', '据图录次序，未自行叠图。底片是否同一待核。');
INSERT INTO topic_refs15 VALUES ('N14-F', '14.1');
INSERT INTO topic_refs15 VALUES ('N14-F', '14.2');
INSERT INTO topics15 VALUES ('N14-A', 14, '源氏物语画帖', '德川美术馆资料转述屏改手鉴，1675年献入，近年逐枚托裱。', '文书原件未核，与元久散扇分案。');
INSERT INTO topic_refs15 VALUES ('N14-A', '14.3');
INSERT INTO topics15 VALUES ('N14-Y', 14, '姚士慎字号', '《松风余韵》作字仲含、号岱芝。', '保留县志异录，官称不能硬定日期。');
INSERT INTO topic_refs15 VALUES ('N14-Y', '14.4');
INSERT INTO topics15 VALUES ('N14-EX', 14, '人日饰物', '剪彩、镂金人形贴屏。', '附饰反例。');
INSERT INTO topic_refs15 VALUES ('N14-EX', '14.5');
INSERT INTO topics15 VALUES ('N15-JP1', 15, '南禅寺折扇再用', '六曲八隻，逐扇五面。新稿据多数有折痕判旧扇再用。', '早稿称各有折痕，范围待逐件核。局部原板非全图。');
INSERT INTO topic_refs15 VALUES ('N15-JP1', '15.4');
INSERT INTO topic_refs15 VALUES ('N15-JP1', '15.5');
INSERT INTO topic_refs15 VALUES ('N15-JP1', '15.6');
INSERT INTO topic_sources15 VALUES ('N15-JP1', '总/JP-室町-013');
INSERT INTO topics15 VALUES ('N15-JP2', 15, '入江家旧藏', '田中喜作称除永德印一叶外未见折痕，疑预绘。', '未上骨的存纸亦可无折痕，未证原始委托。');
INSERT INTO topic_refs15 VALUES ('N15-JP2', '15.3');
INSERT INTO topics15 VALUES ('N15-KR1', 15, '刘淑百衲图', '据图说专绘再贴。八扇44幅，若每扇只取五或六，必各四扇。', '单幅小画约20×30厘米，逐扇顺序未明。');
INSERT INTO topic_refs15 VALUES ('N15-KR1', '15.1');
INSERT INTO topic_sources15 VALUES ('N15-KR1', '总/KR-朝鲜-030');
INSERT INTO topic_objects15 VALUES ('N15-KR1', 'B426');
INSERT INTO topics15 VALUES ('N15-KR2', 15, '潇湘八景百衲图', '温阳例据图说墨线分框后直接作画。', '77×29.5厘米量整扇，分区不计作纸片。');
INSERT INTO topic_refs15 VALUES ('N15-KR2', '15.2');
INSERT INTO topic_sources15 VALUES ('N15-KR2', 'ADD05');
INSERT INTO topic_objects15 VALUES ('N15-KR2', 'OX');
INSERT INTO topics15 VALUES ('N15-CN1', 15, '凝霞阁团扇', '有独立画叶，入屏前用途未明。', '不能据扇形或折痕判定曾装柄。');
INSERT INTO topic_refs15 VALUES ('N15-CN1', '15.7');
INSERT INTO topic_sources15 VALUES ('N15-CN1', '总/CN-明-053');
INSERT INTO topic_objects15 VALUES ('N15-CN1', 'B074b');
INSERT INTO topics15 VALUES ('N15-CN2', 15, '王尔烈百寿屏', '126幅按泥金纸计。', '框饰与题款另列，不能除以整屏九扇。');
INSERT INTO topic_refs15 VALUES ('N15-CN2', '15.8');
INSERT INTO topic_sources15 VALUES ('N15-CN2', 'C01');
INSERT INTO topic_objects15 VALUES ('N15-CN2', 'WANG');
INSERT INTO jp_log15 VALUES ('0320', '1434 七月初六', '《看闻御记》七夕陈设，内里一双源氏绘扇流屏', '题材和数量；真贴待核', '总/JP-室町-015', '11.1');
INSERT INTO jp_log15 VALUES ('0518', '1443 九月廿二', '同书，再见源氏绘扇流屏', '有此图式，未定与前件同一', '总/JP-室町-017', '11.1');
INSERT INTO jp_log15 VALUES ('1081', '1486 五月十九', '《实隆公记》细川家平家绘扇流屏', '题材扩及平家故事', '总/JP-室町-018', '11.1');
INSERT INTO jp_log15 VALUES ('1164', '1489 十二月十二', '同书，细川赞岐守新调源氏扇流画屏', '有新制记录，贴法未明', '总/JP-室町-019', '11.1');
INSERT INTO jp_log15 VALUES ('1168', '1490', '《梅花无尽藏》雪舟画屏跋', '十二片已贴', '总/JP-室町-026', '11.1');
INSERT INTO jp_log15 VALUES ('1201', '1490 闰八月十八', '《荫凉轩日录》相阿弥请赞', '贴画屏与题赞活动', '总/JP-室町-027', '11.1');
INSERT INTO jp_log15 VALUES ('1412', '1503 三月初二', '《实隆公记》八景屏与选诗歌十二首', '选文计划，非实贴张数', '总/JP-室町-005', '11.1');
INSERT INTO jp_log15 VALUES ('1414', '1503 五月十六', '同书，奉命书写潇湘八景题赞并进呈', '题赞另纸制作', '总/JP-室町-006', '11.1');
INSERT INTO jp_log15 VALUES ('1415', '1503 五月十七', '同书，议贴纸尺寸', '贴前协调', '总/JP-室町-007', '11.1');
INSERT INTO jp_log15 VALUES ('1416', '1503 五月十八', '同书，色纸等悉已贴上', '明确完成', '总/JP-室町-008', '11.1');
INSERT INTO jp_log15 VALUES ('1560', '1526 十一月十三', '同书，见送来的源氏绘扇面，拟用于贴屏', '画件先于装屏，未见完成', '总/JP-室町-009', '11.1');
INSERT INTO jp_log15 VALUES ('1604', '1532 正月初五', '《言继卿记》禁里四枚屏风，色纸十六枚，分书《贞观政要》，命校合', '有人数与分额，未给逐扇落位', '总/JP-室町-031', '11.1');
INSERT INTO gifts15 VALUES (1401, '应永八年（1401），检“肥富”', '日本向明', '屏風三双', '扇百本', '另见日明往还文书三则，同文只计一次', '10.1');
INSERT INTO gifts15 VALUES (1451, '景泰二年（1451）八月，检“本字清號”', '日本咨明礼部', '貼金屏風参副', '扇壹百把', '看“右咨礼部”下方落款，前面的正统元年属于上条', '10.1');
INSERT INTO gifts15 VALUES (1472, '文明四年（1472）《遣朝鮮國書》别幅', '日本向朝鲜', '裝金屏風貳張', '綵畫扇貳佰把', '两项紧邻，分行区别最清楚。“别幅”在此为附单', '10.1');
INSERT INTO gifts15 VALUES (1483, '成化十九年（1483）三月，检“馬肆疋”', '日本向明', '貼金屏風参副', '扇壹百把', '仍分列。不能因数额相同推定与1451年同一批货', '10.1');
INSERT INTO positions15 VALUES ('N07-K01', '郑敾归名1', NULL, 5, 2, NULL, NULL, '图录归郑敾', '图录第111号原序，观者左右未核');
INSERT INTO positions15 VALUES ('N07-K01', '郑敾归名2', NULL, 7, 3, NULL, NULL, '图录归郑敾', '图录第111号原序，观者左右未核');
INSERT INTO positions15 VALUES ('N07-K01', '郑敾归名3', NULL, 10, 3, NULL, NULL, '图录归郑敾', '图录第111号原序，观者左右未核');
INSERT INTO positions15 VALUES ('N14-F', '46', '右隻', 4, 3, 20.9, 53.8, '雪景山水图', '按东京大学图录列举次序，自上计。损伤吻合据馆方。');
INSERT INTO positions15 VALUES ('N14-F', '47', '右隻', 4, 4, 21.0, 52.8, '柳に鵯图（柳与鹎）', '按东京大学图录列举次序，自上计。损伤吻合据馆方。');
INSERT INTO transfers15 VALUES ('N13-Y', 1, '天启丁卯（1627）闻丧归里后', '凝霞阁斗方、团扇二屏各百叶，霉脱后交汤子改装。记《屏山余曲》《艺圃晶英》，余画另选入《英华三昧》两册', '1627是归里线索。未载完工日，也未说斗方、团扇各自完整装成一册');
INSERT INTO transfers15 VALUES ('N13-Y', 2, '据叙事次序在己巳秋之前', '徽友何秘书携官拣参欲得《屏山》册，汪称“遂以相易”', '交换明确，何氏全名待查');
INSERT INTO transfers15 VALUES ('N13-Y', 3, '己巳秋（1629）', '纳言姚公兄弟过访西垞，阅画品石，想得到陆子刚制白玉秋葵杯，未果', '“未果”指玉杯。此次未点名《艺圃》');
INSERT INTO transfers15 VALUES ('N13-Y', 4, '又过数年', '岱芝公委托钱君偕骆友天游来访，谈及《艺圃》，汪记“因取質於姚司冦”', '暂记接洽。质可涉及请人评鉴，也须保留质押读法。未见价款、赎还或入藏记录');
INSERT INTO transfers15 VALUES ('N14-A', 1, '原装', '屏风', '各扇分布未见');
INSERT INTO transfers15 VALUES ('N14-A', 2, '献入以前', '改装为手鉴', '初装与改装年份未定');
INSERT INTO transfers15 VALUES ('N14-A', 3, '1675年', '献给尾张德川家', '据图像档案引附属文书');
INSERT INTO transfers15 VALUES ('N14-A', 4, '近年', '逐枚托裱保存', '词书与绘画各54枚，不能回填最初配置');
INSERT INTO links_between15 VALUES ('N08-JP3', 'N15-JP1', '折痕范围以多数为保守口径，旧录保留');
INSERT INTO links_between15 VALUES ('N14-F', 'N15-JP2', '入江家旧藏与折痕');
INSERT INTO links_between15 VALUES ('N07-Q02', 'N15-CN2', '两则报道，屏心与框饰分计');
INSERT INTO links_between15 VALUES ('N08-S01', 'N09-S01', '宋用臣述事续核');
INSERT INTO links_between15 VALUES ('N07-M01', 'N08-NX', '倒推陈设时间');
INSERT INTO links_between15 VALUES ('N08-NX', 'N12-NX-A', '题者、题材与画幅形状');
INSERT INTO links_between15 VALUES ('N12-NX-C', 'N13-NX-C', '两条检索文本');
INSERT INTO links_between15 VALUES ('N13-Y', 'N14-Y', '字号异文');
INSERT INTO links_between15 VALUES ('N14-F', 'N14-A', '两案对照，切勿合并');
INSERT INTO links_between15 VALUES ('N07-J01', 'N08-JP3', '折痕对读');
INSERT INTO links_between15 VALUES ('N10-G', 'N11-JP', '文书与制屏记事分列');
INSERT INTO links_between15 VALUES ('N12-NX-B', 'N12-NX-C', '相邻山水分录');
CREATE VIEW v_topics15 AS SELECT code 编号,'v0.'||ver 版本,subject 题目,finding 摘要,limit_note 限制,
 (SELECT group_concat(ref,' ') FROM topic_refs15 t WHERE t.code=x.code) 引注,
 (SELECT group_concat(sid,' ') FROM topic_sources15 t WHERE t.code=x.code) 旧来源,
 (SELECT group_concat(oid,' ') FROM topic_objects15 t WHERE t.code=x.code) 旧对象
 FROM topics15 x ORDER BY x.rowid;
CREATE VIEW v_links15 AS SELECT 'v0.'||ver 版本,ref 引注,label 题名,wid 网址号,url 入口 FROM citations15 c JOIN web15 USING(wid) ORDER BY c.rowid;
CREATE VIEW v_timeline15 AS SELECT number 年表号,date_text 日期,entry 记事,scope 说明,sid 旧来源,ref 引注 FROM jp_log15 ORDER BY number;
CREATE VIEW v_gifts15 AS SELECT year 文书年,heading 检索位置,direction 方向,screen 屏,fan 扇,scope 说明,ref 引注 FROM gifts15;
CREATE VIEW v_positions15 AS SELECT code 编号,unit 分件,wing 隻,panel 扇,ordinal 位,height_cm 高厘米,width_cm 宽厘米,subject 题名,basis 依据 FROM positions15;
CREATE VIEW v_transfers15 AS SELECT code 编号,sequence 顺序,dating 时间,action 事件,boundary 限制 FROM transfers15 ORDER BY code,sequence;
CREATE VIEW v_search15 AS SELECT '旧来源' 类别,编号,题名,定位,判读 FROM v_catalog06 UNION ALL SELECT '研究判断',编号,题目,版本,摘要 FROM v_topics15;
COMMIT;
