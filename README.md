# 集锦屏风研究库

[读史料长编](sources.md)　·　[旧编目录](catalog.csv)　·　[看增补材料](#增补材料)　·　[下载全库 ZIP](https://github.com/Hirobumichen/Jijin-Screens/archive/refs/heads/main.zip)

## 最新版　v0.17

[江参两扇与二王屏风](v017/考证.md) · [凝霞阁两册四十幅次](v016/考证.md) · [九篇源流考](v015/README.md) · [下载全库 ZIP](https://github.com/Hirobumichen/Jijin-Screens/archive/refs/heads/main.zip)

从凝霞阁拆下的团扇去了哪里？《丹青三昧》第二、三幅留下了《霅川秋意》和《霅川雪景》的著录。要查这两幅与原屏的关系，可以从[幅次表](v016/幅次.csv)的 S02、S03 读起，再对照[证据核对表](v017/证据核对.csv)前八项和[逐条出处](v017/逐条出处.csv)。

旧版把“英华三昧”连读为一个册名。新版对读《珊瑚网》前卷，认为此处宜分指《六法英华》和《丹青三昧》两册。[六项校订](v016/校订.csv)保留了原编号，便于回查。

| 要查的材料 | 入口 |
|---|---|
| 江参两扇、二王屏风与东亚装裱 | [v0.17 说明](v017/README.md) · [25 项证据核对](v017/证据核对.csv) · [补注](v017/补注.csv) |
| 凝霞阁拆屏改册、册名断句与幅次 | [v0.16 说明](v016/README.md) · [幅次表](v016/幅次.csv) · [校订](v016/校订.csv) |
| 按原始来源查书目、馆藏和旧录 | [579 条来源目录](v06/catalog.csv) |

解压后可直接打开 `v017/index.html` 阅读正文、筛选并导出附表。另两份查阅页在 `v016` 和 `v015` 目录。全库检索视图 `v_search17` 共 709 项，包括 579 条来源、65 条研究判断、40 个幅次和 25 项证据核对。实物及文献所述对象仍按 96 条登记。

如需 SQLite 文件，可在解压后的仓库根目录执行下行命令。程序依次读取各版 SQL，建库后校验正文、表格、引注和查阅页。

```sh
python -X utf8 v017/rebuild.py --out screens17.sqlite
```

## v0.15　源流考

[九篇源流考](v015/README.md) · [专题目录](v015/catalog.csv) · [全库下载](https://github.com/Hirobumichen/Jijin-Screens/archive/refs/heads/main.zip)

一架屏风拆散以后，哪一幅画还能认回原位？新收的九篇札记从宋代宫廷画屏、凝霞阁团扇追到散扇与旧照。礼单、日记、题诗和实物分别编目，另列原文定位与待核问题。

解压后双击 `v015/index.html` 查阅。需要含历次增补的 SQLite 库和分表时，在仓库根目录运行 `python -X utf8 v015/rebuild.py output15`。此前各版的建库程序和统计口径保留。

## v0.6　用名与制作

[本次考证与查证记录](v06/README.md)　·　[全库目录（579 条）](v06/catalog.csv)　·　[查阅页源文件](v06/index.html)　·　[下载全库 ZIP](https://github.com/Hirobumichen/Jijin-Screens/archive/refs/heads/main.zip)

一套集锦屏，能只请人写其中一幅吗？张元济的信谈到配齐整套纸，只寄给他一张。谭泽闿的润例另列了集锦屏单写一幅的价钱。两条材料各有出处，可以对读。

本次合并 v0.4 至 v0.6 的九条来源，另收曲阜画屏异录、广告品名、拍卖记录和嵌石分布。解压后双击 `v06/index.html`，可检索目录并导出筛选结果。需用 SQLite 及分表时，在仓库根目录运行 `python -X utf8 v06/rebuild.py output`。下方保留第三辑和第二辑的原始样本及建库说明。

## 研究缘起

汪砢玉在《珊瑚网》里记下了父亲收藏的两架画屏。一架装斗方，一架装团扇，各一百叶。四十多年过去，画幅渐渐发霉、脱落，汪家又请人把它们裱成了册页。

这两架屏风留下了一个很具体的问题。我们知道每架有一百叶画，却不知道它有几扇，每扇又怎样排列。要把这些画放回原来的位置，还能从哪里找线索？

这里辑录了中国、日本和朝鲜半岛有关屏风的文献、馆藏记录和修复资料，尤其关注书画、扇面和书札怎样装在同一架屏风上，以及屏风拆散以后，这些作品又去了哪里。检索时，除了“集锦”，也可以试试“合锦”“贴交”“貼交”“張交”和“百衲”。这些词在各地、各时期的用法有差别。

## 第三辑　用名与装裱（v0.3）

[读考释与六案](v03/README.md)　·　[查阅页源文件](v03/index.html)　·　[增补 SQL](v03/update.sql)

下载全库 ZIP，解压后双击 `v03/index.html`。查阅页可以按人名、用语或编号筛选，导出当前结果。试搜“澹泉”或“二轴”。需要建库时请用 `python -X utf8 v03/rebuild.py`。下方原有的建库说明、统计和目录只对应第二辑。

## 怎么查

| 想查的内容 | 从这里开始 |
| --- | --- |
| 古籍原文、出处和今译 | 打开[史料长编](sources.md)，用 Ctrl + F 或 ⌘ + F 搜书名、人名或编号。汪家的画屏见 `CN-明-053`。 |
| 按地区、年代或题材整理材料 | 下载[目录表](catalog.csv)，用 Excel 或 WPS 打开。若中文显示异常，按 UTF-8 导入，并将编号、年代两列设为文本。 |
| 藏品图、论文页码和拍卖图录 | 见下文[增补材料](#增补材料)。题名可以点开，图版链接失效时可凭馆藏号回查。 |
| 同一件屏风的装裱、拆移和修复记录 | 先在目录表查“关联对象编号”，再按文末的[数据库用法](#数据库用法)查找相关记录。 |

长编分为总编 475 条和制作编 25 条，两编各自编号。遇到重号，以 `总/` 和 `制/` 区别。查长编时去掉前缀，留意所在分编。目录另收增补材料 64 条，合计 **564 条**。金廷标的一册画按 24 幅分别编目，克利夫兰的一架屏风也分正背两面著录，按条数统计会把同一件作品算上好几次。

## 几处需要对读的记载

**凝霞阁画屏到底是哪一年改成册页的？**　总编 `CN-明-053` 的标题将改册系于 1627 年。细读汪砢玉的追述，天启丁卯是他闻丧返里的年份。至于汤氏何时动手改裱，现有文字还不能确定。引用时可写作“汪氏后来将屏画改装成册”。

**王尔烈寿屏上写的都是“寿”字吗？**　总编 `CN-清-107` 沿用旧说。郭平在《辽沈晚报》所记的数目更详细，中间七扇每扇十八幅，合计一百二十六幅。其中九十一幅写“寿”字，五幅为诗词，另有三十幅画。第 26 号寿字无款，作者仍有争议。详见 C01。

**十二扇、八十八张，能还原原来的贴法吗？**　乾隆十八年十二月的记载提到一架十二扇围屏，随后又记揭下斗方八十八张。假如这些斗方全贴在这一架屏上，同时展露，每张都不跨扇，那么即使正背两面都用上，至少也有一面贴了四张或更多。至于哪一扇贴了几张，仍要看纸样或逐扇记录。这段文字目前只见课程稿转引，原档待查，见 K3。

**图上的扇骨也可能是画出来的。**　弗利尔藏《散扇屏》上贴着四十二张扇形画，画中还有扇骨。馆方指出，扇骨出自画笔。要判断这些扇面是否曾经装成实用折扇，还得另找拆装痕迹。见 J06。

## 引用说明

长编中的“原文”是节录，“今译”和“按”出自整理者。“材料所见”有时依据展签、图录或论文。引用古籍或档案时，请核对所列卷次、页码或原图。只见转引的，注明转引出处。馆藏图像和论文的使用条件请参看原发布机构的说明。

引用本库的整理意见时，可写作《集锦屏风研究库》v0.2，条目“总/CN-明-053”，并附仓库链接及查阅日期。若发现误录、异文，或知道散佚画幅的去向，欢迎在 [Issues](https://github.com/Hirobumichen/Jijin-Screens/issues) 留下条目编号和出处。

## 增补材料

以下按编号列出书目、藏品和图版。K1 至 K4 来自课程稿，保留转引文字和图像说明。金廷标册页、范成大诗意图及两组屏风的分件索引附在后面。

### C01　[郭平《王尔烈百寿屏：萃集清代文化艺术的绝世珍品》](https://epaper.lnd.com.cn/lswbepaper/pc/att/202304/18/d655704f-80c3-4923-aac6-fba3ed881133.pdf#page=1)

《辽沈晚报》2023年4月18日第14版，中七扇及第26、125号　·　报纸版面，未核图录

全屏九扇，中间七扇各贴十八幅泥金方纸。报道还提到，第 125 号有 1797 年的题款，初装年代仍待查考。

### C02　[Waddington’s 红木镶三十二扇面四联屏](https://www.waddingtons.ca/auction/asian-art-auction-nov-28-2016/gallery/lot/242/)

亚洲艺术拍卖 2016-11-28 第242号，主图及反面　·　拍卖著录与图版，未实物鉴定

拍卖图录将木框定在 20 世纪初，三十二幅扇画则作于 19 世纪或更早。照片上每联可见数幅扇画纵向排列，背面为书法。每联约 152.5 × 60 厘米。

### C03　[金廷标《御製用庾信詠畫屏風體》册](https://digitalarchive.npm.gov.tw/Collection/Detail/11968?dep=P)

台北故宫 故畫003579N000000000，集丛资料、内容简介　·　据馆方编目

据馆方介绍，金廷标依御诗绘成二十四幅围屏画，现装成一册十二开。原屏是否陈设于安澜园，尚无定论。

### C04　[金廷标册页第八开与课件图对照](https://digitalarchive.npm.gov.tw/Image/GetImage?imageId=591300&randomCode=16465538493)

台北故宫，故畫003579N000000008，合开图左半　·　核合开图，幅序结合画面与题名校订

第八开左幅为《跨水作虹橋》（第 16 幅），亭中人物身后的屏风可见数格书画。右幅为《宣遊何處好》（第 15 幅）。画中屏风的分格与这套画自身的装裱经过须分别考察。

### C05　[张淑娟《清宫玻璃画技艺的传输：欧洲－广州－宫廷》](https://img.dpm.org.cn/Uploads/File/2022/11/21/u637b13ff20e90.pdf#page=4)

《故宫博物院院刊》2022年第11期，第85页，图五、六及例一、二　·　论文及图注

体和殿旧陈设围屏原有十二扇，曾陈设十一扇。每扇虽分四格，第三格却装着一面容镜，只有其余三格是画。文中另有一架五扇白檀心座屏。

### C06　[故宫刊物图版《紫檀边座白檀心玻璃油画围屏》](https://www.dpm.org.cn/Uploads/File/pdf/e9/5a/cc/e95accc45a691f85b57db3954947fb8f.pdf#page=1)

图题及正面全图，所引PDF第1页　·　图版比对

图示五扇，单扇纵向三格。与C05例一对照，未取得登记号。

### C07　[硬木镶缂丝绢绘六十寿屏风](https://www.christies.com.cn/zh/lot/lot-5955917)

佳士得 lot 5955917，拍品专文首二段　·　拍品专文，断代暂依图录

十扇，图录定康熙至雍正。背面上段分上下两个开光，绢绘折枝花卉与扇形缂丝湖石花卉纵向并置。

### C08　[紫檀木嵌银丝边嵌染牙广西府州图围屏](https://www.dpm.org.cn/collection/gear/229391.html)

故宫博物院 故00210692，藏品说明　·　据馆方编目

十二扇按府分配。每扇中间为一府风景，下面另嵌地名与地理沿革说明，眉板和裙板另饰。

### C09　[彩漆边座嵌点翠万花献瑞图屏风](https://www.dpm.org.cn/collection/gear/230501.html)

故宫博物院 故00210732，藏品说明　·　据馆方编目

十二扇均有透明玻璃护面，点翠花卉构成主体。玻璃护面与玻璃画须分开。

### C10　[芮谦、黄剑、宋永吉《故宫博物院藏明清家具撷英》](https://www.dpm.org.cn/Uploads/File/2020/05/11/u5eb8f99446d65.pdf#page=11)

《紫禁城》2014年第11期，第98–102页，贤后、花卉、沉香、螺钿及插屏各条　·　刊物逐条核读，原档待核

现藏贤后图围屏的中间十扇上赞下图，两端各配字条。文章转引的乾隆二年制作记录写作紫檀边，现存实物却是黄花梨边。两者是否为同一件，尚待考证。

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

杨丹霞据印记与著录，推测这组画在 1799 至 1816 年间从屏上揭下。具体改裱时间仍待查考。

### C15　[唐人宫乐图轴](https://digitalarchive.npm.gov.tw/opendata/Pub/Detail/5?dep=P&mode=full)

台北故宫 故畫000357N000000000，内容简介或网页展示说明　·　据馆方编目

馆方以短窄画幅推测曾作小屏。当前是挂轴。

### C16　[传关仝秋山晚翠轴](https://digitalarchive.npm.gov.tw/opendata/Pub/Detail/13?dep=P&mode=full)

台北故宫 故畫000016N000000000，内容简介或网页展示说明　·　据馆方编目

构图两侧局促，馆方提出或经裁切。作者归属与原装均存疑。当前是挂轴。

### C17　[吴琚书七言绝句轴](https://digitalarchive.npm.gov.tw/Collection/Detail/41?dep=P)

台北故宫 故書000002N000000000，内容简介或网页展示说明　·　据馆方编目

馆方提出可能出自书法屏风。当前是挂轴。

### J01　[等春《花鸟人物图》](https://kunishitei.bunka.go.jp/bsys/maindetails/201/2604)

文化厅国指定文化财 201/2604，解说　·　据馆方编目或解说

两隻逐扇贴画，上贴景徐周麟七绝赞。图缺一，诗集载十二首，赞约作于1512至1513年。

### J02　[源氏物语色纸贴交屏风](https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627)

栃木县 文资000627，佐野市立吉泽纪念美术馆，概要　·　据馆方编目或解说

一双每扇三图，共三十六。色纸或为江户初画帖用，屏风或制于江户中期以后；场次仍属暂拟。

### J03　[书画贴交屏风](https://jmapps.ne.jp/oitrkhk/det.html?data_id=182)

大分县立历史博物馆 ID 182，公开解说　·　据馆方编目或解说

金地六曲一双，每扇十五枚同规格纸，共一百八十。纸上有魯堂蔵印，初装不详。

### J04　[祇园南海诗书贴交屏风](https://jmapps.ne.jp/hakubutuwakayama/det.html?data_id=161)

和歌山县立博物馆 ID 161，解说　·　据馆方编目或解说

六纸诗书裱入六曲一隻。末扇题记中提到 1722 年，整屏制作时间未详。

### J05　[伊藤兰嵎、野吕介石诗书山水图贴交屏风](https://online.bunka.go.jp/index.php/heritages/detail/22844)

文化遗产在线 22844，概要及解说　·　据馆方编目或解说

六首唐诗与六幅依诗意所绘山水配组，六曲一双。未据总数推断每扇同时有诗有画。

### J06　[俵屋宗达散扇屏](https://asia-archive.si.edu/exhibition/screen-with-scattered-fans/)

史密森尼国立亚洲艺术博物馆 F1900.24，展览说明　·　据馆方编目或解说

四十二纸扇形图贴屏，三十全开、四半开、八合拢。扇骨为画出，馆方认为没有预定实用。

### J07　[池大雅《苏铁》](https://www.metmuseum.org/art/collection/search/671035)

大都会艺术博物馆 2015.300.168，作品说明　·　据馆方编目或解说

作品曾与含扇面、册页的书画一起贴于一双屏，后来拆裱为挂轴。

### J08　[长泽芦雪等书画杂贴屏](https://www.metmuseum.org/art/collection/search/45234)

大都会艺术博物馆 1975.268.72、.73　·　据馆方编目或解说

墨画和书法另纸附于一双六曲屏。左屏书迹有1785年款。汉诗来源与装屏地点分开。

### J09　[散扇流水屏](https://www.christies.com.cn/zh-cn/lot/lot-6525480)

佳士得 lot 6525480，细节及文献　·　核图录

六曲屏装十五幅绢本扇画。图录将扇画定在16世纪，纸屏定在17世纪。

### K1　匿名课程稿《“集锦屏风”名物考》

第8页 · 乾隆八年四月十五日　·　据课程稿转引，未核原档

乾隆八年四月十五日
十五日，司庫白世秀、副催總達子來說，太監高玉、胡世傑等傳旨：集錦圍屏上斗方大的多了，嗣後再有
集錦圍屏上斗方，俱用小些的集錦。欽此。

### K2　匿名课程稿《“集锦屏风”名物考》

第8页 · 乾隆十五年五月初七日　·　据课程稿转引，未核原档

乾隆十五年五月初七日
初七日，員外郎白世秀、司庫達子來說，太監張永太交允禧宣紙畫大小十張（隨黃綾匣一件）。傳旨：著
托紙貼用。欽此。於本月初八日，員外郎白世秀、司庫達子將托得允禧宣紙畫大小十張持進，交太監胡世
傑呈覽。奉旨：著換長春仙館集錦圍屏上畫。欽此。（於本日，員外郎白世秀將允禧畫十張持赴長春仙館
換集錦圍屏上……）

### K3　匿名课程稿《“集锦屏风”名物考》

第8页 · 乾隆十八年十二月二十六日　·　据课程稿转引，未核原档

乾隆十八年十二月二十六日
二十六日，員外郎白世秀來說，太監胡世傑交集錦圍屏一架（記十二扇）。傳旨：著交秘殿珠林，將字畫
好鬆起下交進。欽此。於本月二十八日，七品首領薩木哈將起下字畫斗方八十八張，並畫得「天圓地方」
字綾邊圍屏紙樣一張，持進交太監胡世傑呈覽。奉旨：照樣準做綾錦邊，用舊絹空嵌「天圓地方」，其斗
方八十八張留下。欽此。

### K4　匿名课程稿《“集锦屏风”名物考》

第2页第二图　·　据课程稿所附局部图

金廷标册页局部。亭中高士和仕女身后可见多格书画，局部右侧有树冠。

### R01　[百纳图十扇屏](https://www.clevelandart.org/art/1998.286)

克利夫兰艺术博物馆 1998.286　·　据馆方编目

套件总目。正反两面分别建有子号，合并为一件。

## 金廷标册页逐幅索引

| 次序 | 位置 | 题名 | 署名或作者 | 馆藏号或出处 |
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

| 次序 | 位置 | 题名 | 署名或作者 | 馆藏号或出处 |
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

| 次序 | 位置 | 题名 | 署名或作者 | 馆藏号或出处 |
|---|---|---|---|---|
| 1 | 分面 | 正面册页画 | 待考 | [1998.286.a](https://www.clevelandart.org/art/1998.286.a) |
| 2 | 分面 | 背面书法 | 待考 | [1998.286.b](https://www.clevelandart.org/art/1998.286.b) |

## 源氏物语屏三十六图

| 次序 | 位置 | 题名 | 署名或作者 | 馆藏号或出处 |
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

《源氏物语》的场次依栃木县暂拟的分组排列，实际陈设时的左右次序待考。范成大诗意图中有三幅未列馆号，题名据杨丹霞的文章。

## 数据库用法

从上方下载 ZIP，解压后在该目录中运行命令。只需查找或筛选材料时，打开 `catalog.csv` 即可。

**已有 SQLite**　用 [database.sql](database.sql) 建一个空库。下面的例子查王尔烈寿屏每扇的画幅数，再查总编条目的订正。

```sh
sqlite3 -bail screens.sqlite ".read database.sql"
sqlite3 -readonly screens.sqlite "SELECT 对象, 范围, 下限, 上限, 计量, 来源 FROM v_layouts WHERE 对象号='WANG';"
sqlite3 -readonly screens.sqlite "SELECT * FROM v_review WHERE 旧条='总/CN-清-107';"
```

**希望分别导出各表**　将 [build.py](build.py) 和 [sources.md](sources.md) 放在同一个目录，使用 Python 3.9 或以上版本。输出目录名请选尚未使用的名称。

```sh
python -X utf8 build.py --out screens
```

生成的 `screens` 目录里有 SQLite 文件、全库 JSON、查阅用的 CSV 表和常用查询。建库程序按原来的条目顺序对应旧编批注，改动长编后会中止。另行增补可用输出目录里的空表和维护程序。试填只检查部分格式和关联，画幅数等栏仍需人工核对。程序最后用一份临时副本演示了负数也能通过试填的情况。

### 收录范围与缺项

v0.2 收录的 91 个研究对象包括实物、画中屏风、文献记载和比较用例。原编初筛出 278 条屏风线索，其中 62 条已和对象档案关联。部分材料指向同一件器物，另有一些只记订制或传旨。目录里留空的对象编号表示尚未建立对应关系。

已有 26 个对象记了布局，38 个记了制作、改装或流转等情况，两类记录都有的共 5 个。若要考察某一幅画从屏风改为挂轴的经过，还须看原装、拆裱和今藏记录能否互相印证。日本与中国的屏风即使形制相近，也需要另找交接、见用或仿制的记载，才能讨论具体的传播途径。

查研究判断时，`v_evidence` 列出所据条目及存疑之处，`v_review` 另列订正。两条记录可能同引一篇文章，例如 C10 和 `制/CN-清-003`。引用时宜追到原文。初筛标签只覆盖两部长编，增补条目没有沿用这套标签。

<details>
<summary>v0.2 文件校验值（SHA-256）</summary>

按 UTF-8 和 LF 换行计算。全库 JSON 由建库程序生成。

| 文件 | SHA-256 |
|---|---|
| sources.md | `c45660b6ede02412bd7065ace89afedb64a65f9ffa49159e99e1f893a7c3b955` |
| database.sql | `6856289d431b031b8305588ce0788f03798511b7fd67b23fb642748d4c8753b5` |
| build.py | `1b0bbb7b99fc1c8f13296be7627a5e5b32de0c81851e4ce69d1ec6d075b85ffb` |
| 全库.json | `aa7ba8f0ecba4a2bb12047a28d3b7c048de719ebdbbd2b8debc622833b8f2ec6` |

</details>
