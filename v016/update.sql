-- v0.16 | apply once to a copy of v0.15. Standalone extension tables and versioned views.
PRAGMA foreign_keys=ON;
BEGIN IMMEDIATE;
CREATE TABLE study16(version TEXT PRIMARY KEY,body TEXT NOT NULL);
CREATE TABLE themes16(code TEXT PRIMARY KEY,ver TEXT NOT NULL,subject TEXT NOT NULL,finding TEXT NOT NULL,limit_note TEXT NOT NULL);
CREATE TABLE refs16(ref TEXT PRIMARY KEY,title TEXT NOT NULL,locator TEXT NOT NULL,kind TEXT NOT NULL,url TEXT NOT NULL);
CREATE TABLE refmap16(code TEXT REFERENCES themes16,ref TEXT REFERENCES refs16,PRIMARY KEY(code,ref));
CREATE TABLE sourcemap16(code TEXT REFERENCES themes16,sid TEXT REFERENCES sources,PRIMARY KEY(code,sid));
CREATE TABLE objectmap16(code TEXT REFERENCES themes16,oid TEXT REFERENCES objects,PRIMARY KEY(code,oid));
CREATE TABLE related16(code TEXT REFERENCES themes16,previous TEXT REFERENCES topics15,PRIMARY KEY(code,previous));
CREATE TABLE changes16(prior_id TEXT PRIMARY KEY,locator TEXT NOT NULL,reading TEXT NOT NULL,scope TEXT NOT NULL,code TEXT NOT NULL REFERENCES themes16);
CREATE TABLE leaves16(uid TEXT PRIMARY KEY,album TEXT NOT NULL,seq INTEGER NOT NULL CHECK(seq BETWEEN 1 AND 20),artist TEXT,title TEXT,support TEXT,form TEXT,finding TEXT,explicit_shape INTEGER CHECK(explicit_shape IN (0,1)),comment TEXT,variant TEXT,pdf_page INTEGER,link TEXT,code TEXT REFERENCES themes16,UNIQUE(album,seq));
INSERT INTO study16 VALUES('v0.16','# 凝霞阁的两架画屏，拆下后去了哪里？

**集锦屏源流考 · 第十则　｜　v0.16　｜　2026年12月20日**

从册名查回画名，能把凝霞阁原屏的线索收窄到两张具体的团扇。它们是汪砢玉著录在《丹青三昧》第二、三幅的《霅川秋意》和《霅川雪景》，均归在江参名下，均记作绢画团扇。**这次认出了两条有力的著录线索。画的下落和它们在屏上的位置仍然未知。**  〔[16.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.08](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)〕

## 一　“英华三昧”应当在哪里断开

汪砢玉在《珊瑚网》名画题跋卷二十追忆，父亲的凝霞阁有两架画屏，一架斗方，一架团扇，各百叶。四十余年间，屏画逐渐霉脱。天启丁卯（1627）他闻丧归里，在居丧期间托汤子装册。后记先列《屏山余曲》《艺圃晶英》，继而连写“餘選入英華三昧兩冊”。旧稿把四字连作一个册名，读到前一卷后，宜把它分开。 〔[16.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[16.02](https://upload.wikimedia.org/wikipedia/commons/2/24/NLC892-411999012847-101495_汪氏珊瑚網名畫題跋_第23冊.pdf#page=12)、[16.03](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=103)〕

> 建议校读为“餘選入《英華》《三昧》兩冊，為小李金碧四景、江貫道諸幅”。标点和书名号为本次所加。写成全称时用《六法英华》《丹青三昧》。

**目录给出顺序。** 另一部《珊瑚网》的名画题跋目录连续开列《霞上宝玩》《韵斋真赏》《六法英华》《丹青三昧》。下一卷另列凝霞阁藏画册。目录的电子转录偶有讹字，册名和卷次以正文、书影复核。 〔[16.04](https://www.shidianguji.com/book/NGJ89241199902447747103/chapter/1lujs583f7xfu)、[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.06](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89)、[16.07](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=93)〕

**正文给出简称的用法。** 《六法英华》末跋将前两册连称为“霞玩韻賞”。紧接着，《丹青三昧》序又回指《六法英华》，第一幅从王右丞《雪图》重新起算。这提供了同一位作者在相邻文字中把四字册名各缩成两字、再并写的例子。卞永誉卷三十四也把两册分列，各记二十幅。卞书大量录汪氏文字，可以校名、校次，不能据此再算一次独立目验。 〔[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.07](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=93)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)〕

**画名也按相同顺序出现。** 后记先说小李，再说江贯道。前册有李昭道《金碧四景》，后册有相邻两件江参团扇。这一顺序比单看四字简称更有说服力。另须排除卷四十四转引《快雪日记》所提赵千里《丹青三昧图》。单件画名与汪氏编成的册名相近，不能合并履历。 〔[16.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.06](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89)、[16.08](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)〕

| 后记所指 | 对应的册与幅次 | 可以相合之处 | 还欠什么 |
|---|---|---|---|
| 小李金碧四景 | 《六法英华》第二至五幅 | 李昭道名下，四幅共题，题材相合 | 只记材质。外形、原架、每景次序无记载 |
| 江贯道诸幅 | 《丹青三昧》第二幅《霅川秋意》 | 江参、绢画团扇，题跋另提层峦与湖天 | 后记未逐件开列画题 |
| 江贯道诸幅 | 《丹青三昧》第三幅《霅川雪景》 | 题署贯道，绢画团扇，紧接前幅 | 未见原扇、原签，不能确定与前幅在屏上相邻 |

两件江画中，前一幅题署“江参”，下一幅只署“贯道”。卞书将前幅题作江贯道，另有《佩文斋书画谱》记贯道名参、居霅川。国图本第94页题中字形近“雪”，四库本和卞书均读“霅”。检索保留“雪川”这一异写线索，题名采用“霅川”。附表中作者、朝代均按旧题处理，不据此鉴定作品。 〔[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.08](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)、[16.12](https://zh.wikisource.org/wiki/御定佩文齋書畫譜_%28四庫全書本%29/卷084)〕

## 二　从两架到四册，中间发生了再选择

改装后的去处至少要分成两种。《屏山余曲》《艺圃晶英》是汪砢玉叙述拆屏时直接列出的两册。《六法英华》《丹青三昧》则收进了一部分余画。后者还收入其他来源的画。不能把一架斗方配给一册、一架团扇配给另一册，更不能把四本册页描成两架屏风的缩本。 〔[16.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.07](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=93)〕

| 册名 | 可以接着往下追的事 | 证据止点 |
|---|---|---|
| 屏山余曲 | 汪氏与徽友何秘书以册易参 | 交换有明文，后续流向未明 |
| 艺圃晶英 | 多有旧人临本，后与姚氏接洽 | “质”字的含义仍须另证，未定已入姚藏 |
| 六法英华 | 四景在此，后跋又提整理旧藏、搜求新得 | 汪家有旧藏并不等于全由屏来 |
| 丹青三昧 | 江氏两扇同册，另有截轴和别册拆出之画 | 有其他来路，不能整册回填原屏 |

**把四十个幅次逐一核过，可以看出仅凭形状会多认多少。** 两册共九个幅次明记团扇、六个明记斗方。卷四十四点名的两组画，能落实到六个候选幅次。两种条件同时成立的只有江氏两幅。另有十三个幅次明记团扇或斗方，却没有被后记明确点到。它们可以留作查找范围，尚无逐件归屏依据。 〔[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.06](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89)、[16.07](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=93)、[16.08](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)、[16.09](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96)、[16.10](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=97)〕

| 册中著录 | 明记团扇 | 明记斗方 | 其他或外形不详 | 幅次合计 |
|---|---:|---:|---:|---:|
| 六法英华 | 5 | 1 | 14 | 20 |
| 丹青三昧 | 4 | 5 | 11 | 20 |
| 合计 | 9 | 6 | 25 | 40 |

这里按著录用字计数。《六法英华》第一幅记“缣方”，暂不并入“斗方”。第二至五幅是合题下的四个位置，不给它们硬排春夏秋冬。《丹青三昧》末幅恰好反过来，一对倪端团扇合裱在一个幅次里。按这九个团扇幅次的文字，至少涉及十张扇画，仍不能说原屏已有十叶找回。 〔[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.10](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=97)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)〕

### 三件会改变判断的对照

- **倪端《牧羊图》**　汪氏说，高友明水曾得到一本画册，从中揭下倪迂山水独装成卷，余画散出，他因而得到倪端两幅。两张团扇在形状上与原屏很像，文献却给了它们另一条具体来路。 〔[16.10](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=97)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)〕
- **黄子久《山水》**　《丹青三昧》第十三幅原为绢挂轴，因损截入册。第十八幅林塘生《竹石》则是绢斗方，对题已失，诗仍录存。前者说明装式会变，后者说明文字可以比实物保存得更久。 〔[16.09](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)〕
- **赵松雪《古木竹石》**　《六法英华》第十八幅从项氏得来时为挂轴。嘉靖四十年购自吴淞张氏的记载出自项子京。将这次买画记到汪氏名下，时间就会错落一代。 〔[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.06](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)〕

## 三　1587年究竟给哪一件事断年

《六法英华》记四景由祖父明甫在松郡得到并带回，时在汪砢玉出生之际。画上积垢遮蔽，父亲世贤交装潢好手修治，颜色复显。卷十七又记万历癸卯季冬行冠礼时十七岁。按虚岁由1603年倒推，得1587年。现代研究也采用这个生年。**这能给《金碧四景》入汪家提供约期。题跋没有写修好后随即装屏。**  〔[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.06](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89)、[16.13](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷17)、[16.14](https://www.npm.edu.tw/NewChineseArtDownload.ashx?bid=3921#page=5)〕

假如这四幅正是后记所举的原屏画，且入藏即上屏，到1627年相差约四十年，和后记所说的“四十余年”很接近，又不能精确相等。屏可能先已存在，后来增补，也可能只是追记时取约数。何况1627年说的是归里，装册完工日没有写下。旧稿所说万历前期可以保留作估计，不能当作两屏每一叶共同的上屏年代。 〔[16.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)〕

另一处不合在作者时代。后记总称宋元人笔，李昭道却题作唐人。两册总题也都标唐宋元，《六法英华》第一幅却列梁张僧繇，《丹青三昧》末跋还自认倪端是明初人。汪氏总题有时不能涵盖全册，故不能只凭时代不符排除四景。也正因如此，仍须保留旧题改定或另有同题作品的可能。 〔[16.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[16.05](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)、[16.10](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=97)、[16.11](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)〕

## 四　从来札、寿屏到送绢约画

**约1575年春，张凤翼把王世贞的来札贴到屏上。** 王世贞诗题记伯起得其讯札，黏屏后夜遭风雨，作诗相赠。此诗排在乙亥元日与郧阳清明诗之间。张凤翼《处实堂集》另有接到王元美从郧阳寄来答诗后的复答，与王诗的屏脚用典相合。可据此约定唱和的时期，不能把它当贴札确日。张氏另致彭稚修的信也谈到粘屏增色，须与王札分案。这里已能看到日常来信改变用途，尚不知同扇有几纸。 〔[16.15](https://zh.wikisource.org/zh-hant/弇州四部稿_%28四庫全書本%29/卷043)、[16.16](https://www.shidianguji.com/book/CADAL02063903/chapter/1lmrrx7qxwisu)、[16.17](https://www.shidianguji.com/zh/book/CADAL02100672/chapter/1lcnjguovr1ne)、[16.18](https://www.shidianguji.com/zh/book/NA02551/chapter/1m5smzmsr0zsi)〕

### 祁彪佳日记校读

旧编“总/CN-明-049”把写屏和送屏系于1639年某月一日、三日。国图第八册的抄写方式可以解释误差。小引与正文纪年不同，几个日期的十位字又写到栏线之上。逐页连读，应该改到**崇祯十一年戊寅（1638）七月十一、十四日**。下文均用旧历，页码按 PDF 文件起算。 〔[16.19](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=4)、[16.20](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=39)、[16.21](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=40)、[16.22](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=41)、[16.23](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=42)、[16.24](https://www.shidianguji.com/zh/book/CADAL02037602/chapter/1l7kutd8voobn)、[16.25](https://zh.wikisource.org/zh-hant/甲乙日歷)〕

| 书影 | 核对处 | 校读结果 |
|---|---|---|
| 第4页 | 小引署年与其后的“戊寅岁”须分看 | 正文为1638年，不能用小引己卯替代 |
| 第39、40页 | 月初一日的“七”在栏上，初七又记乞巧 | 月份为七月 |
| 第41页 | 十日之后，下一日栏上有“十” | 十一日记“同陳長耀書王雲岫壽屏”。下接“予至寓山”，宜另断一句 |
| 第42页 | 三日、四日等上方有“十”。金顺高别在前，茅中初来晤另起日 | 十四日读“陳長耀送壽屏至”，后接与中初同饭 |

相隔三天，两条都出现陈长耀和寿屏，很可能说的是同一件。后一条没有重写王云岫之名，也没有说王氏收到礼物。可记书写与送至两事。写在哪里、何时装好、由谁交给受寿者，都不宜替日记作答。

**另有同一对合作者做的另一架寿屏。** 祁氏在甲申（1644）正月二十九日追记四十初度，年谱将四十岁系于辛巳（1641）。他以寓山诸景组织一屏，陈长耀按景采唐诗为题，再集唐诗赋咏。这里明确了按景分工，却未写每景各用一纸，也不能由“自制”推出每景为祁氏亲画。这次提到寓山，是景物题材的直接证据。 〔[16.25](https://zh.wikisource.org/zh-hant/甲乙日歷)〕

### 同一个“十二”，在两种制作中数的东西不同

**1756年暮春，卢见曾寄出一幅绢，请钱陈群补画。** 钱氏诗题写得很细。卢氏计划集十二幅，限定画者都在七十岁以上，已得十一幅，于是寄绢求画并索诗。钱陈群画松梅，另作长歌，诗中还写到差人等在门口。家族记录明系乾隆丙子，且说事见诗集。它有助于辨认雅雨和年次，不能重复算作一次交付。旧编“总/CN-清-051”合列三事，这里只校钱氏一事。未见卢氏签收、实际采用和装成记录。 〔[16.26](https://www.shidianguji.com/book/HY1118/chapter/1kdvf8rysx922)、[16.27](https://www.shidianguji.com/zh/book/NA14030/chapter/1m5br583ezi2b)、[16.28](https://www.shidianguji.com/zh/book/CADAL02025187/chapter/1lma5ttnfin16)、[16.29](https://www.dpm.org.cn/lemmas/244794.html)〕

**乾隆三十九年（1774）十一至十二月，清宫从十轴出发，画出十二扇纸样。** 王子林转引造办处档。十一月二十三日，于敏中所进旧题元人《莲池法会图》十轴奉命作围屏心。十二月初十，福庆呈一张十二扇的纸样，两侧添对子一副，获准照样制作。十四日另交青绢八块供糊饰绦环。后文换屏谕旨提到当时安设的莲池法会围屏，说明曾实际陈设。论文正文把换屏命令系于四十二年，脚注却写四十年，故不定撤换确日。未直接核读档案汇编原页。 〔[16.30](https://www.dpm.org.cn/Uploads/File/2020/04/15/u5e96b52d3fd47.pdf#page=44)、[16.31](https://www.dpm.org.cn/Uploads/File/2020/04/15/u5e96b52d3fd47.pdf#page=26)〕

前案征集十二幅，后案规划十二扇。十轴、十二扇、一副对子、一张纸样和八块青绢各有用途。即使知道扇数，也不能从这些数字推出某扇贴了几张画。

## 五　东亚比较中，怎样区分“为屏而作”与“后来上屏”

| 个案 | 材料能证明的动作 | 不能多走的一步 |
|---|---|---|
| 日本，1490年万里集九雪舟画屏跋 | 年表第1168条既称屏上已有十二片，又记雪舟在岐阳灵药山应请而画 | 时间系跋文。应请画小画不等于接到一份把十二片贴到此屏的委托，画题与扇位亦待核 |
| 中国，晚明凝霞阁 | 按形状分架，霉脱后拆出再编册 | 团扇二字不能证明画曾装柄使用 |
| 中国，1756年卢见曾 | 有明确制屏计划、应邀条件和送绢动作 | 尚缺验收及实装证据 |
| 朝鲜半岛，刘淑《百衲图》与温阳藏《潇湘八景百衲图》 | 据韩文图说，前者为屏另绘小画后贴，八扇共四十四幅。后者以墨线分格直接画出三十二个画面 | 画面数与独立纸片数分开。图说未提供两件作品装裱层的检测报告 |

日本一条本次据东京文化财研究所节引，未能复核刊本的全部上下文。朝鲜半岛两例据同一作者的两篇图说。三地材料各自给出“受请”“备料”“已经贴上”“另行装册”中不同的动作，没有把它们接成单向传播关系的材料。 〔[16.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[16.26](https://www.shidianguji.com/book/HY1118/chapter/1kdvf8rysx922)、[16.32](https://www.tobunken.go.jp/joho/japanese/nenpyo/doc15b.html)、[16.33](https://www.imaeil.com/page/view/2023013119050481733)、[16.34](https://www.imaeil.com/page/view/2023020810124844976)〕

## 六　下一件散页怎样才能认回原屏

若图录里出现一件旧署江参的雪景扇画，第一步查材料和外形，再查“霅川／雪川”“江参／贯道”及署款“鸳水菰芦中人”。秋景可检“層巒疊嶂”“三衢崇蘭圖”等跋语。须先辨识铭文是在画心、装裱边、对页还是后人抄本。书中有跋，不保证画心有同一段字。

第二步查能把它定到汪氏这本册的特征，例如旧签、幅次、相邻画件的早期照片、对应的装裱记录。仅有汪氏一方藏印，最多推进到曾经其手。即使认到《丹青三昧》第二、三幅，仍要另寻屏上旧照、退裱记录或可以配合定位的旧边，才能回答原来在哪一扇。

这次最值得保留的判断是，晚明收藏家至少会进行两次不同的编排。凝霞阁按斗方与团扇分架，拆下后又把旧画与别处所得合编。原先分开的画可能在册中相邻，同一架上的画也可能分散到不同册里。**册次记录了后一次选择。追原屏要从画件的经历入手。**

## 书影、文献与查阅位置

引号内短句据原文整理。书影页次按所链 PDF 的第一页起算，不是原书叶码。受阅览器影响，如未自动定位，请按标注页码翻阅。同文转录、异本和后人引文不重复计为独立实物证据。

- [16.01　汪砢玉《珊瑚网》四库本卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)　原著转录。检“凝霞閣舊蔵畫冊”后记，另看梅道人十景册跋。
- [16.02　国图藏《汪氏珊瑚网名画题跋》第23册](https://upload.wikimedia.org/wikipedia/commons/2/24/NLC892-411999012847-101495_汪氏珊瑚網名畫題跋_第23冊.pdf#page=12)　书影。PDF第12页，核两架、改册及人名。
- [16.03　国图藏《汪氏珊瑚网法书题跋、名画题跋》第13册](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=103)　书影。PDF第103页，凝霞阁跋，别本复核。
- [16.04　《珊瑚纲名画题跋目录》识典本](https://www.shidianguji.com/book/NGJ89241199902447747103/chapter/1lujs583f7xfu)　目录转录。依网站题名。检韵斋真赏上下，四题连列。电子转录有错字。
- [16.05　汪砢玉《珊瑚网》四库本卷四十三](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷43)　原著转录。检六法英华、丹青三昧、霞玩韵赏。两册全部幅次的底本。
- [16.06　国图藏汪氏本第13册，名画题跋卷十九](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89)　书影。PDF第89至93页。李昭道第二至五幅及第一册各条。
- [16.07　同册，两册交界](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=93)　书影。PDF第93页。前册末跋、后册序及第一幅。
- [16.08　同册，江参、贯道两条](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)　书影。PDF第94页。第二、三幅各注绢画团扇。
- [16.09　同册，黄子久、林塘生等](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96)　书影。PDF第96页。挂轴截入与绢斗方。
- [16.10　同册，倪端牧羊图](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=97)　书影。PDF第97页。原册拆散和一对合裱。
- [16.11　卞永誉《式古堂书画汇考》四库本卷三十四](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)　后出转录。检六法英华册、丹青三昧册。校册名、幅数、江贯道题名及异文。
- [16.12　《御定佩文斋书画谱》卷八十四](https://zh.wikisource.org/wiki/御定佩文齋書畫譜_%28四庫全書本%29/卷084)　后出汇编。检“貫道名參”，并载居霅川。只核名号。
- [16.13　汪砢玉《珊瑚网》四库本卷十七](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷17)　原著转录。检“十七而冠”。冠序另言凝霞阁，未明载两屏。
- [16.14　《宫中行乐——仇英〈汉宫春晓〉研究》](https://www.npm.edu.tw/NewChineseArtDownload.ashx?bid=3921#page=5)　研究。PDF第5页，汪砢玉生年采用1587。
- [16.15　王世贞《弇州四部稿》卷四十三](https://zh.wikisource.org/zh-hant/弇州四部稿_%28四庫全書本%29/卷043)　原著转录。检“伯起得余訊札”，并参乙亥元日及清明遇雨诗题。
- [16.16　张凤翼《处实堂集》卷三](https://www.shidianguji.com/book/CADAL02063903/chapter/1lmrrx7qxwisu)　原著转录。检“王元美中丞自郧阳”，核再次答诗。
- [16.17　张凤翼《处实堂集》卷五《答彭稚修书》](https://www.shidianguji.com/zh/book/CADAL02100672/chapter/1lcnjguovr1ne)　原著转录。检“小齋生色”，属另一通信。
- [16.18　《苏州府志》卷七十](https://www.shidianguji.com/zh/book/NA02551/chapter/1m5smzmsr0zsi)　人物旁证。张凤翼字伯起。
- [16.19　国图藏《祁忠敏公日记》第8册《自鉴录》](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=4)　书影。PDF第4页，区分小引署年与日记起首戊寅岁。
- [16.20　同册，七月起首](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=39)　书影。PDF第39页，栏上七字。次页可核初七乞巧。
- [16.21　同册，七夕](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=40)　书影。PDF第40页，初七乞巧，连读次页十日。
- [16.22　同册，七月十一日](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=41)　书影。PDF第41页，留意栏上十字及寿屏后“予至寓山”。
- [16.23　同册，七月十四日](https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=42)　书影。PDF第42页，四日上方十字。检陈长耀送寿屏至。
- [16.24　祁彪佳《祁忠敏公日记》卷八，识典本](https://www.shidianguji.com/zh/book/CADAL02037602/chapter/1l7kutd8voobn)　异读对照。检王云岫、陈长耀。与书影对读，日期与字形有误。
- [16.25　祁彪佳《甲乙日历》及附年谱](https://zh.wikisource.org/zh-hant/甲乙日歷)　原著及附录。甲申正月二十九日。年谱核崇祯十一年戊寅、十四年辛巳。
- [16.26　钱陈群《香树斋诗续集》卷六](https://www.shidianguji.com/book/HY1118/chapter/1kdvf8rysx922)　原著转录。丙子暮春得雅雨同年手札长题及诗，检致绢与松梅。
- [16.27　《如兰集》卷五](https://www.shidianguji.com/zh/book/NA14030/chapter/1m5br583ezi2b)　同文对读。检七十以上，同一诗题复见。
- [16.28　钱泰吉《甘泉乡人稿》卷十八](https://www.shidianguji.com/zh/book/CADAL02025187/chapter/1lma5ttnfin16)　后出记述。检“盧雅雨都轉”，《文端公遗事》明指乾隆丙子并追溯诗集。
- [16.29　故宫博物院词条《卢见曾》](https://www.dpm.org.cn/lemmas/244794.html)　人物旁证。核雅雨别号、两淮盐运使及生卒年。
- [16.30　王子林《乾隆太上皇宫陈设考》，《故宫学刊》总第18辑，2017年](https://www.dpm.org.cn/Uploads/File/2020/04/15/u5e96b52d3fd47.pdf#page=44)　档案转引。刊页164，PDF第44页及注4。转引《清宫内务府造办处档案总汇》第37册第687页。
- [16.31　王子林同文，养和精舍](https://www.dpm.org.cn/Uploads/File/2020/04/15/u5e96b52d3fd47.pdf#page=26)　档案转引。刊页146，PDF第26页及注4。换下之令正文与脚注年份相歧。注引《总汇》第40册第306页。
- [16.32　东京文化财研究所《日本美术年表》延德二年条](https://www.tobunken.go.jp/joho/japanese/nenpyo/doc15b.html)　年表节引。检“雪舟筆画貼付屏風”或“小蓬莱”。万里集九跋，年表摘录，旧号1168。
- [16.33　이인숙 《每日新闻》旧画礼赞第186篇](https://www.imaeil.com/page/view/2023013119050481733)　图说。2023年2月3日，刘淑八扇百衲图。图说举两扇，述全屏44幅。
- [16.34　이인숙 同栏第187篇](https://www.imaeil.com/page/view/2023020810124844976)　图说。2023年2月10日，温阳民俗博物馆藏潇湘八景百衲图，墨线分区直绘。
');
INSERT INTO refs16 VALUES('16.01','汪砢玉《珊瑚网》四库本卷四十四','检“凝霞閣舊蔵畫冊”后记，另看梅道人十景册跋','原著转录','https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷44');
INSERT INTO refs16 VALUES('16.02','国图藏《汪氏珊瑚网名画题跋》第23册','PDF第12页，核两架、改册及人名','书影','https://upload.wikimedia.org/wikipedia/commons/2/24/NLC892-411999012847-101495_汪氏珊瑚網名畫題跋_第23冊.pdf#page=12');
INSERT INTO refs16 VALUES('16.03','国图藏《汪氏珊瑚网法书题跋、名画题跋》第13册','PDF第103页，凝霞阁跋，别本复核','书影','https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=103');
INSERT INTO refs16 VALUES('16.04','《珊瑚纲名画题跋目录》识典本','依网站题名。检韵斋真赏上下，四题连列。电子转录有错字','目录转录','https://www.shidianguji.com/book/NGJ89241199902447747103/chapter/1lujs583f7xfu');
INSERT INTO refs16 VALUES('16.05','汪砢玉《珊瑚网》四库本卷四十三','检六法英华、丹青三昧、霞玩韵赏。两册全部幅次的底本','原著转录','https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷43');
INSERT INTO refs16 VALUES('16.06','国图藏汪氏本第13册，名画题跋卷十九','PDF第89至93页。李昭道第二至五幅及第一册各条','书影','https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89');
INSERT INTO refs16 VALUES('16.07','同册，两册交界','PDF第93页。前册末跋、后册序及第一幅','书影','https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=93');
INSERT INTO refs16 VALUES('16.08','同册，江参、贯道两条','PDF第94页。第二、三幅各注绢画团扇','书影','https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94');
INSERT INTO refs16 VALUES('16.09','同册，黄子久、林塘生等','PDF第96页。挂轴截入与绢斗方','书影','https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96');
INSERT INTO refs16 VALUES('16.10','同册，倪端牧羊图','PDF第97页。原册拆散和一对合裱','书影','https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=97');
INSERT INTO refs16 VALUES('16.11','卞永誉《式古堂书画汇考》四库本卷三十四','检六法英华册、丹青三昧册。校册名、幅数、江贯道题名及异文','后出转录','https://zh.wikisource.org/zh-hant/書畫彚考_(四庫全書本)/卷34');
INSERT INTO refs16 VALUES('16.12','《御定佩文斋书画谱》卷八十四','检“貫道名參”，并载居霅川。只核名号','后出汇编','https://zh.wikisource.org/wiki/御定佩文齋書畫譜_(四庫全書本)/卷084');
INSERT INTO refs16 VALUES('16.13','汪砢玉《珊瑚网》四库本卷十七','检“十七而冠”。冠序另言凝霞阁，未明载两屏','原著转录','https://zh.wikisource.org/zh-hant/珊瑚網_(四庫全書本)/卷17');
INSERT INTO refs16 VALUES('16.14','《宫中行乐——仇英〈汉宫春晓〉研究》','PDF第5页，汪砢玉生年采用1587','研究','https://www.npm.edu.tw/NewChineseArtDownload.ashx?bid=3921#page=5');
INSERT INTO refs16 VALUES('16.15','王世贞《弇州四部稿》卷四十三','检“伯起得余訊札”，并参乙亥元日及清明遇雨诗题','原著转录','https://zh.wikisource.org/zh-hant/弇州四部稿_(四庫全書本)/卷043');
INSERT INTO refs16 VALUES('16.16','张凤翼《处实堂集》卷三','检“王元美中丞自郧阳”，核再次答诗','原著转录','https://www.shidianguji.com/book/CADAL02063903/chapter/1lmrrx7qxwisu');
INSERT INTO refs16 VALUES('16.17','张凤翼《处实堂集》卷五《答彭稚修书》','检“小齋生色”，属另一通信','原著转录','https://www.shidianguji.com/zh/book/CADAL02100672/chapter/1lcnjguovr1ne');
INSERT INTO refs16 VALUES('16.18','《苏州府志》卷七十','张凤翼字伯起','人物旁证','https://www.shidianguji.com/zh/book/NA02551/chapter/1m5smzmsr0zsi');
INSERT INTO refs16 VALUES('16.19','国图藏《祁忠敏公日记》第8册《自鉴录》','PDF第4页，区分小引署年与日记起首戊寅岁','书影','https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=4');
INSERT INTO refs16 VALUES('16.20','同册，七月起首','PDF第39页，栏上七字。次页可核初七乞巧','书影','https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=39');
INSERT INTO refs16 VALUES('16.21','同册，七夕','PDF第40页，初七乞巧，连读次页十日','书影','https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=40');
INSERT INTO refs16 VALUES('16.22','同册，七月十一日','PDF第41页，留意栏上十字及寿屏后“予至寓山”','书影','https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=41');
INSERT INTO refs16 VALUES('16.23','同册，七月十四日','PDF第42页，四日上方十字。检陈长耀送寿屏至','书影','https://upload.wikimedia.org/wikipedia/commons/e/ea/NLC892-411999018506-67457_祁忠敏公日記_第8冊.pdf#page=42');
INSERT INTO refs16 VALUES('16.24','祁彪佳《祁忠敏公日记》卷八，识典本','检王云岫、陈长耀。与书影对读，日期与字形有误','异读对照','https://www.shidianguji.com/zh/book/CADAL02037602/chapter/1l7kutd8voobn');
INSERT INTO refs16 VALUES('16.25','祁彪佳《甲乙日历》及附年谱','甲申正月二十九日。年谱核崇祯十一年戊寅、十四年辛巳','原著及附录','https://zh.wikisource.org/zh-hant/甲乙日歷');
INSERT INTO refs16 VALUES('16.26','钱陈群《香树斋诗续集》卷六','丙子暮春得雅雨同年手札长题及诗，检致绢与松梅','原著转录','https://www.shidianguji.com/book/HY1118/chapter/1kdvf8rysx922');
INSERT INTO refs16 VALUES('16.27','《如兰集》卷五','检七十以上，同一诗题复见','同文对读','https://www.shidianguji.com/zh/book/NA14030/chapter/1m5br583ezi2b');
INSERT INTO refs16 VALUES('16.28','钱泰吉《甘泉乡人稿》卷十八','检“盧雅雨都轉”，《文端公遗事》明指乾隆丙子并追溯诗集','后出记述','https://www.shidianguji.com/zh/book/CADAL02025187/chapter/1lma5ttnfin16');
INSERT INTO refs16 VALUES('16.29','故宫博物院词条《卢见曾》','核雅雨别号、两淮盐运使及生卒年','人物旁证','https://www.dpm.org.cn/lemmas/244794.html');
INSERT INTO refs16 VALUES('16.30','王子林《乾隆太上皇宫陈设考》，《故宫学刊》总第18辑，2017年','刊页164，PDF第44页及注4。转引《清宫内务府造办处档案总汇》第37册第687页','档案转引','https://www.dpm.org.cn/Uploads/File/2020/04/15/u5e96b52d3fd47.pdf#page=44');
INSERT INTO refs16 VALUES('16.31','王子林同文，养和精舍','刊页146，PDF第26页及注4。换下之令正文与脚注年份相歧。注引《总汇》第40册第306页','档案转引','https://www.dpm.org.cn/Uploads/File/2020/04/15/u5e96b52d3fd47.pdf#page=26');
INSERT INTO refs16 VALUES('16.32','东京文化财研究所《日本美术年表》延德二年条','检“雪舟筆画貼付屏風”或“小蓬莱”。万里集九跋，年表摘录，旧号1168','年表节引','https://www.tobunken.go.jp/joho/japanese/nenpyo/doc15b.html');
INSERT INTO refs16 VALUES('16.33','이인숙 《每日新闻》旧画礼赞第186篇','2023年2月3日，刘淑八扇百衲图。图说举两扇，述全屏44幅','图说','https://www.imaeil.com/page/view/2023013119050481733');
INSERT INTO refs16 VALUES('16.34','이인숙 同栏第187篇','2023年2月10日，温阳民俗博物馆藏潇湘八景百衲图，墨线分区直绘','图说','https://www.imaeil.com/page/view/2023020810124844976');
INSERT INTO themes16 VALUES('N16-NX','v0.16','英华与三昧','卷四十四的连称很可能分指《六法英华》和《丹青三昧》。两册各排二十幅。','补出的书名号为本次句读。两册并非原来两架屏的逐架翻装。');
INSERT INTO refmap16 VALUES('N16-NX','16.01');
INSERT INTO refmap16 VALUES('N16-NX','16.02');
INSERT INTO refmap16 VALUES('N16-NX','16.03');
INSERT INTO refmap16 VALUES('N16-NX','16.04');
INSERT INTO refmap16 VALUES('N16-NX','16.05');
INSERT INTO refmap16 VALUES('N16-NX','16.07');
INSERT INTO refmap16 VALUES('N16-NX','16.11');
INSERT INTO sourcemap16 VALUES('N16-NX','总/CN-明-053');
INSERT INTO objectmap16 VALUES('N16-NX','B074');
INSERT INTO objectmap16 VALUES('N16-NX','B074b');
INSERT INTO related16 VALUES('N16-NX','N07-M01');
INSERT INTO related16 VALUES('N16-NX','N13-Y');
INSERT INTO themes16 VALUES('N16-L','v0.16','李昭道金碧四景','《六法英华》第二至五幅，题名吻合。祖父得画，父亲交人修治。按自述推至约1587年入藏。','只记缣素。入藏、修复、入屏分记。唐人旧题与宋元总称有出入。');
INSERT INTO refmap16 VALUES('N16-L','16.01');
INSERT INTO refmap16 VALUES('N16-L','16.05');
INSERT INTO refmap16 VALUES('N16-L','16.06');
INSERT INTO refmap16 VALUES('N16-L','16.11');
INSERT INTO refmap16 VALUES('N16-L','16.13');
INSERT INTO refmap16 VALUES('N16-L','16.14');
INSERT INTO sourcemap16 VALUES('N16-L','总/CN-明-053');
INSERT INTO objectmap16 VALUES('N16-L','B074');
INSERT INTO objectmap16 VALUES('N16-L','B074b');
INSERT INTO related16 VALUES('N16-L','N08-NX');
INSERT INTO related16 VALUES('N16-L','N13-Y');
INSERT INTO themes16 VALUES('N16-J','v0.16','江参两件团扇','《丹青三昧》第二、三幅均为绢画团扇，名号、册名、形制与凝霞阁后记相合。','题名由前卷补出，尚不能给两件安排原扇、认定真迹或指认为现存画。');
INSERT INTO refmap16 VALUES('N16-J','16.01');
INSERT INTO refmap16 VALUES('N16-J','16.05');
INSERT INTO refmap16 VALUES('N16-J','16.08');
INSERT INTO refmap16 VALUES('N16-J','16.11');
INSERT INTO refmap16 VALUES('N16-J','16.12');
INSERT INTO sourcemap16 VALUES('N16-J','总/CN-明-053');
INSERT INTO objectmap16 VALUES('N16-J','B074b');
INSERT INTO related16 VALUES('N16-J','N15-CN1');
INSERT INTO related16 VALUES('N16-J','N12-NX-C');
INSERT INTO themes16 VALUES('N16-M','v0.16','混合来源与合裱','两册兼有挂轴截取和别册散出之画。倪端两画共一幅次，林塘生竹石在第二册第十八幅。','同册、同形不足以归屏。幅次不能直接统计纸绢实物数量。');
INSERT INTO refmap16 VALUES('N16-M','16.05');
INSERT INTO refmap16 VALUES('N16-M','16.07');
INSERT INTO refmap16 VALUES('N16-M','16.09');
INSERT INTO refmap16 VALUES('N16-M','16.10');
INSERT INTO refmap16 VALUES('N16-M','16.11');
INSERT INTO sourcemap16 VALUES('N16-M','总/CN-明-059');
INSERT INTO sourcemap16 VALUES('N16-M','总/CN-明-053');
INSERT INTO related16 VALUES('N16-M','N13-Y');
INSERT INTO themes16 VALUES('N16-B','v0.16','张凤翼黏札','王世贞答诗题记伯起把来札黏屏，张氏复答相应。酬答约在万历三年春。','诗次只给约期。另一封信另记，未证一扇多札。');
INSERT INTO refmap16 VALUES('N16-B','16.15');
INSERT INTO refmap16 VALUES('N16-B','16.16');
INSERT INTO refmap16 VALUES('N16-B','16.17');
INSERT INTO refmap16 VALUES('N16-B','16.18');
INSERT INTO themes16 VALUES('N16-Q','v0.16','王云岫寿屏日记校订','崇祯十一年七月十一日同陈长耀书，十四日陈长耀送寿屏至。','后条不复署王名，疑为同屏。未明书写地点、装裱完成与最终收件人。');
INSERT INTO refmap16 VALUES('N16-Q','16.19');
INSERT INTO refmap16 VALUES('N16-Q','16.20');
INSERT INTO refmap16 VALUES('N16-Q','16.21');
INSERT INTO refmap16 VALUES('N16-Q','16.22');
INSERT INTO refmap16 VALUES('N16-Q','16.23');
INSERT INTO refmap16 VALUES('N16-Q','16.24');
INSERT INTO refmap16 VALUES('N16-Q','16.25');
INSERT INTO sourcemap16 VALUES('N16-Q','总/CN-明-049');
INSERT INTO themes16 VALUES('N16-Q2','v0.16','祁彪佳四十寿屏','约1641年祁氏自制，按寓山各景组织，陈长耀选题并集唐诗，1644年追述。','另案。未记一景一纸，亦未明执笔画家。');
INSERT INTO refmap16 VALUES('N16-Q2','16.25');
INSERT INTO themes16 VALUES('N16-C','v0.16','卢见曾征画','1756年暮春，征七十岁以上画者。计十二幅，已得十一幅，致绢请钱陈群，钱画松梅作歌。','只校旧条第一事。未明画是否入屏、成屏扇数及每扇画数。');
INSERT INTO refmap16 VALUES('N16-C','16.26');
INSERT INTO refmap16 VALUES('N16-C','16.27');
INSERT INTO refmap16 VALUES('N16-C','16.28');
INSERT INTO refmap16 VALUES('N16-C','16.29');
INSERT INTO sourcemap16 VALUES('N16-C','总/CN-清-051');
INSERT INTO themes16 VALUES('N16-P','v0.16','养和精舍莲池法会围屏','乾隆三十九年，十轴用于围屏心，十二扇样两边添对子一副。后文有陈设证据。','据论文转引。换屏年份有歧。未证一扇多画。');
INSERT INTO refmap16 VALUES('N16-P','16.30');
INSERT INTO refmap16 VALUES('N16-P','16.31');
INSERT INTO themes16 VALUES('N16-E','v0.16','东亚贴画和分格比较','日本雪舟题跋有十二片已贴，朝鲜半岛图说区分专绘再贴与墨线分区。','约画、实贴及画面分区各有不同依据。无跨境传承证明。');
INSERT INTO refmap16 VALUES('N16-E','16.32');
INSERT INTO refmap16 VALUES('N16-E','16.33');
INSERT INTO refmap16 VALUES('N16-E','16.34');
INSERT INTO sourcemap16 VALUES('N16-E','总/JP-室町-026');
INSERT INTO sourcemap16 VALUES('N16-E','总/KR-朝鲜-030');
INSERT INTO sourcemap16 VALUES('N16-E','ADD05');
INSERT INTO related16 VALUES('N16-E','N11-JP');
INSERT INTO related16 VALUES('N16-E','N15-KR1');
INSERT INTO related16 VALUES('N16-E','N15-KR2');
INSERT INTO changes16 VALUES('总/CN-明-049','明崇祯十一年（1638）七月十一日、十四日','十一日记与陈长耀书王云岫寿屏，十四日记陈长耀送寿屏至。两事或相连。另起一句“予至寓山”，不以寓山定书写地点。','旧录作1639年某月一日及三日，后条作书屏。查卷首、跨页日期和栏上数字后改订。','N16-Q');
INSERT INTO changes16 VALUES('总/CN-明-053','晚明，1627年闻丧归里后改册，装屏、改册确年未详','旧记的英华三昧两册宜分指《六法英华》《丹青三昧》。四景、两团扇分列为候选。','保留旧稿原字。四十余年为约数，不替各画定入屏年。','N16-NX');
INSERT INTO changes16 VALUES('总/CN-明-059','《珊瑚网》卷四十三，《丹青三昧》第十八幅','林塘生竹石为绢斗方，对题原件失而诗存。','补齐所属册名及幅次，未证曾装屏。','N16-M');
INSERT INTO changes16 VALUES('总/CN-清-051','第一事为乾隆二十一年（1756）暮春，余两事沿用旧录待核','卢见曾已集十一幅，致绢请钱陈群作松梅。十二是计划幅数。','仅限钱陈群一事。旧列版本年不作事件年，另外两事不能一并改年。','N16-C');
INSERT INTO changes16 VALUES('N13-Y','流转第1项，1627年闻丧归里以后','《屏山余曲》《艺圃晶英》之外，余画选入《六法英华》《丹青三昧》两册。后两册全称据前卷补。','原写《英华三昧》两册。此处校读只适用于流转第一项，不改姚氏接洽等三项。','N16-NX');
INSERT INTO changes16 VALUES('N08-NX','凝霞阁初装及续入时间','约1587年另有一层依据，是《金碧四景》可能进入汪家的时间。如属同组，初装、补入与入藏须分开。','原稿已保留估算性质。本条新增条件，不依四十余年反定所有画叶同年上屏。','N16-L');
INSERT INTO leaves16 VALUES('H01','六法英华',1,'梁张僧繇','画龙','缣','缣方','未证同屏',0,'列为梁画，卷首总题只列唐宋元。画上题名的时代归属须逐件看。','首题增列梁',89,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89','N16-M');
INSERT INTO leaves16 VALUES('H02','六法英华',2,'唐李昭道','金碧四景','缣素','未记外形','组题相合',0,'四幅同条。汪氏祖父明甫从松郡带回，父世贤交人修治。','四幅共题',89,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89','N16-L');
INSERT INTO leaves16 VALUES('H03','六法英华',3,'唐李昭道','金碧四景','缣素','未记外形','组题相合',0,'第二至五幅共一题。画四时，书中没有逐幅题名。','四幅共题',89,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89','N16-L');
INSERT INTO leaves16 VALUES('H04','六法英华',4,'唐李昭道','金碧四景','缣素','未记外形','组题相合',0,'入藏时积垢，修治后颜色恢复。未提当时即装屏。','四幅共题',89,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89','N16-L');
INSERT INTO leaves16 VALUES('H05','六法英华',5,'唐李昭道','金碧四景','缣素','未记外形','组题相合',0,'能追到同题一组，未分配屏架。不能从四时推定此幅画冬季。','四幅共题',89,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89','N16-L');
INSERT INTO leaves16 VALUES('H06','六法英华',6,'李昇','林壑高贤图','绢','未记外形','未证同屏',0,'署题地点在凝霞阁南的钓雪舫。题写地点不足以证明曾经贴屏。','第89—90页',89,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=89','N16-M');
INSERT INTO leaves16 VALUES('H07','六法英华',7,'周文矩','修竹美人','绢素','团扇','未证同屏',1,'有对板。署禹泉夏曰瑚题。','卞录作对版',90,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=90','N16-M');
INSERT INTO leaves16 VALUES('H08','六法英华',8,'黄要叔','锦葵','缣素','团扇','未证同屏',1,'题跋另举牡丹相比，不增计一幅。','',90,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=90','N16-M');
INSERT INTO leaves16 VALUES('H09','六法英华',9,'米友仁','山水','缣素','团扇','未证同屏',1,'汪氏评家学、烟云与林泉。','',90,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=90','N16-M');
INSERT INTO leaves16 VALUES('H10','六法英华',10,'夏圭','寒山行旅','绢','未记外形','未证同屏',0,'跋以禹玉称之。','卞录题夏禹玉',91,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=91','N16-M');
INSERT INTO leaves16 VALUES('H11','六法英华',11,'马和之','鹑奔图','绢','横披','未证同屏',0,'第十一至十四幅同见于项又新旧藏的说明。','依第十四幅后合跋',91,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=91','N16-M');
INSERT INTO leaves16 VALUES('H12','六法英华',12,'马和之','定中图','绢','横披','未证同屏',0,'同组，题首承上作又。','卞录补署马和之',91,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=91','N16-M');
INSERT INTO leaves16 VALUES('H13','六法英华',13,'马和之','干旄图','绢','横披','未证同屏',0,'同组，题首承上作又。','卞录补署马和之',91,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=91','N16-M');
INSERT INTO leaves16 VALUES('H14','六法英华',14,'马和之','载驱图','绢','横披','未证同屏',0,'合跋叙项又新藏及传闻价格，未说明汪氏怎样取得。','卞录补署马和之',91,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=91','N16-M');
INSERT INTO leaves16 VALUES('H15','六法英华',15,'马待诏','春郊牧放','绢','斗方','未证同屏',1,'平阳龙惕子题。不据前一组擅补马待诏名。','第91—92页',91,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=91','N16-M');
INSERT INTO leaves16 VALUES('H16','六法英华',16,'杨妹子','画菊并题','绢','横披','未证同屏',0,'有对板，载赐大知阁及印记说明。','卞录题菊花图并题',92,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=92','N16-M');
INSERT INTO leaves16 VALUES('H17','六法英华',17,'李蓟丘','墨竹','缣素','团扇','未证同屏',1,'跋称息斋。','国图本与卞录可检李蓟国，四库本《珊瑚网》作李蓟丘',92,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=92','N16-M');
INSERT INTO leaves16 VALUES('H18','六法英华',18,'赵松雪','古木竹石','绢','挂轴','另有来路',0,'汪称得自项氏时为挂轴。嘉靖四十年八月购画记属项氏。','项题又作枯木竹石',92,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=92','N16-M');
INSERT INTO leaves16 VALUES('H19','六法英华',19,'柯博士','山水','纸','小单条','未证同屏',0,'记丹丘柯九思至正三年夏五月题款。','',92,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=92','N16-M');
INSERT INTO leaves16 VALUES('H20','六法英华',20,'盛子昭','赤壁图','绢素','团扇','未证同屏',1,'有对板，录虚庵、荷锄散人二诗。','第92—93页，卞录作有对题',92,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=92','N16-M');
INSERT INTO leaves16 VALUES('S01','丹青三昧',1,'王右丞','雪图','缣素','小单条','未证同屏',0,'据旧题定名。册序另起，重新编号。','第93—94页',93,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=93','N16-M');
INSERT INTO leaves16 VALUES('S02','丹青三昧',2,'江参','霅川秋意','绢','团扇','名号及形制相合',1,'与下一幅连续，跋及湖天、平远及层峦。卷四十四以江贯道统称。','卞录作江贯道霅川秋意图，国图本可兼检雪川',94,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94','N16-J');
INSERT INTO leaves16 VALUES('S03','丹青三昧',3,'贯道','霅川雪景','绢','团扇','名号及形制相合',1,'江参又称江贯道。题跋另署鸳水菰芦中人，姓名及署款应分开检索。','卞录作贯道霅川雪景图，国图本可兼检雪川',94,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94','N16-J');
INSERT INTO leaves16 VALUES('S04','丹青三昧',4,'刘松年','长乐清吹','缣素','斗方','未证同屏',1,'宫中歌吹，跋中对是否曾经御览存疑。','',94,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94','N16-M');
INSERT INTO leaves16 VALUES('S05','丹青三昧',5,'刘松年','未央促麈图','缣素','斗方','未证同屏',1,'本条以又承前。题名先保留四库本读法。','卞录作未央捉麈图',94,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94','N16-M');
INSERT INTO leaves16 VALUES('S06','丹青三昧',6,'黄居寀','笋雀','缣素','斗方','未证同屏',1,'跋论画家家学。','第94—95页，原字亦作宷',94,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94','N16-M');
INSERT INTO leaves16 VALUES('S07','丹青三昧',7,'苏汉臣','写子卿持节','缣素','斗方','未证同屏',1,'与前三幅斗方连续，未载出自同屏。','',95,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=95','N16-M');
INSERT INTO leaves16 VALUES('S08','丹青三昧',8,'鲁宗贵','写黄莺海棠花','绢','未记外形','未证同屏',0,'题跋将此作归入花鸟。','',95,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=95','N16-M');
INSERT INTO leaves16 VALUES('S09','丹青三昧',9,'陈珏','观瀑图','绢','未记外形','未证同屏',0,'跋称钱塘陈桂岩。','',95,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=95','N16-M');
INSERT INTO leaves16 VALUES('S10','丹青三昧',10,'赵彝斋','设色水仙花','绢','横披','未证同屏',0,'汪氏题自己少年所作诗，不用诗的时间为画断代。','',95,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=95','N16-M');
INSERT INTO leaves16 VALUES('S11','丹青三昧',11,'钱玉潭','薝蔔画眉','笺','未记外形','未证同屏',0,'跋称舜举。','薝蔔原字保留',95,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=95','N16-M');
INSERT INTO leaves16 VALUES('S12','丹青三昧',12,'吴仲圭','山水','纸','横披','未证同屏',0,'记至正三年春三月款及沈周画上小字。','第95—96页',95,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=95','N16-M');
INSERT INTO leaves16 VALUES('S13','丹青三昧',13,'黄子久','山水','绢','挂轴','另有来路',0,'挂轴有损，截取入册。未指明截得哪一段的完整边界。','卞录较汪本多遂字',96,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96','N16-M');
INSERT INTO leaves16 VALUES('S14','丹青三昧',14,'商琦集贤','写升平宴意','纸','团扇','未证同屏',1,'苏伯衡题于画上。团扇用纸，不能全按绢本看待。','卞录作商集贤升平宴息图',96,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96','N16-M');
INSERT INTO leaves16 VALUES('S15','丹青三昧',15,'倪云林','竹石','绢','单条','未证同屏',0,'跋举汪家另一件旧藏相较。与末条所述被揭出的倪迂山水分开。','',96,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96','N16-M');
INSERT INTO leaves16 VALUES('S16','丹青三昧',16,'曹贞素','寒林白石','纸','横披','未证同屏',0,'记至正戊辰九月云西老人曹知白款。','',96,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96','N16-M');
INSERT INTO leaves16 VALUES('S17','丹青三昧',17,'盛子昭','秋林垂钓','绢','未记外形','未证同屏',0,'著录有武塘盛懋款。','',96,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96','N16-M');
INSERT INTO leaves16 VALUES('S18','丹青三昧',18,'林塘生','竹石','绢','斗方','未证同屏',1,'对题已失，文字录存。原库总/CN-明-059正是此幅。','不据斗方回填原屏',96,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96','N16-M');
INSERT INTO leaves16 VALUES('S19','丹青三昧',19,'陆天游','破窗风雨','纸','横披','未证同屏',0,'录陆广题诗。','卞录补并题',96,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=96','N16-M');
INSERT INTO leaves16 VALUES('S20','丹青三昧',20,'倪端','牧羊图','绢','团扇','另有来路',1,'记高友明水所得别册分散，汪得其中两画，一对合裱占一个幅次。','卞录题倪仲正，正文仍作倪端',97,'https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=97','N16-M');
CREATE VIEW v_leaves16 AS SELECT uid 幅次号,album 册名,seq 幅次,artist 著录归名,title 题名简录,support 材质,form 著录形制,finding 原屏关联,explicit_shape 明记团扇或斗方,comment 考释,variant 异题及补记,pdf_page 国图PDF页,link 书影直达,code 对应专题 FROM leaves16 ORDER BY uid;
CREATE VIEW v_changes16 AS SELECT prior_id 旧编号,locator 更新定位,reading 校读,scope 范围说明,code 对应专题 FROM changes16 ORDER BY rowid;
CREATE VIEW v_refs16 AS SELECT ref 引注,title 题名,locator 定位,kind 证据性质,url 入口 FROM refs16 ORDER BY ref;
CREATE VIEW v_new_topics16 AS SELECT code 编号,ver 版本,subject 题目,finding 摘要,limit_note 限制,
coalesce((SELECT group_concat(ref,' ') FROM (SELECT ref FROM refmap16 WHERE code=t.code ORDER BY rowid)),'') 引注,
coalesce((SELECT group_concat(sid,' ') FROM (SELECT sid FROM sourcemap16 WHERE code=t.code ORDER BY rowid)),'') 旧来源,
coalesce((SELECT group_concat(oid,' ') FROM (SELECT oid FROM objectmap16 WHERE code=t.code ORDER BY rowid)),'') 旧对象,
coalesce((SELECT group_concat(previous,' ') FROM (SELECT previous FROM related16 WHERE code=t.code ORDER BY rowid)),'') 关联旧专题 FROM themes16 t ORDER BY t.rowid;
CREATE VIEW v_topics16 AS SELECT *,'' 关联旧专题 FROM v_topics15 UNION ALL SELECT * FROM v_new_topics16;
CREATE VIEW v_transfers16 AS SELECT 编号,顺序,时间,
CASE WHEN 编号='N13-Y' AND 顺序=1 THEN '凝霞阁斗方、团扇两屏霉脱后交汤子改装。' || (SELECT reading FROM changes16 WHERE prior_id='N13-Y') ELSE 事件 END 事件,
CASE WHEN 编号='N13-Y' AND 顺序=1 THEN 限制 || '。后两册内另有其他来源，参N16-NX。' ELSE 限制 END 限制 FROM v_transfers15;
CREATE VIEW v_search16 AS SELECT v.类别,v.编号,v.题名,CASE WHEN v.类别='旧来源' THEN coalesce(c.locator,v.定位) ELSE v.定位 END 定位,
CASE WHEN c.prior_id IS NULL THEN v.判读 WHEN v.类别='旧来源' THEN c.reading || ' ' || c.scope ELSE v.判读 || '〔补〕' || c.reading END 判读
FROM v_search15 v LEFT JOIN changes16 c ON c.prior_id=v.编号
UNION ALL SELECT '研究判断',编号,题目,版本,摘要 || ' ' || 限制 FROM v_new_topics16
UNION ALL SELECT '册内幅次',幅次号,著录归名 || ' ' || 题名简录,册名 || ' 第' || 幅次 || '幅',材质 || ' ' || 著录形制 || '。' || 原屏关联 || '。' || 考释 || ' ' || 异题及补记 FROM v_leaves16;
COMMIT;
