-- v0.17. Apply once to v0.16 in a new database or a disposable copy.
PRAGMA foreign_keys=ON;
BEGIN IMMEDIATE;
CREATE TABLE study17(version TEXT PRIMARY KEY,body TEXT NOT NULL);
CREATE TABLE themes17(code TEXT PRIMARY KEY,ver TEXT NOT NULL,subject TEXT NOT NULL,finding TEXT NOT NULL,limit_note TEXT NOT NULL);
CREATE TABLE refs17(ref TEXT PRIMARY KEY,title TEXT NOT NULL,locator TEXT NOT NULL,kind TEXT NOT NULL,url TEXT NOT NULL);
CREATE TABLE refmap17(code TEXT REFERENCES themes17,ref TEXT REFERENCES refs17,PRIMARY KEY(code,ref));
CREATE TABLE sourcemap17(code TEXT REFERENCES themes17,sid TEXT REFERENCES sources,PRIMARY KEY(code,sid));
CREATE TABLE objectmap17(code TEXT REFERENCES themes17,oid TEXT REFERENCES objects,PRIMARY KEY(code,oid));
CREATE TABLE related17(code TEXT REFERENCES themes17,previous TEXT NOT NULL,PRIMARY KEY(code,previous));
CREATE TABLE cards17(cid TEXT PRIMARY KEY,scope TEXT NOT NULL,item TEXT NOT NULL,locator TEXT NOT NULL,stage TEXT NOT NULL,finding TEXT NOT NULL,caution TEXT NOT NULL,code TEXT NOT NULL REFERENCES themes17);
CREATE TABLE cardrefs17(cid TEXT REFERENCES cards17,ref TEXT REFERENCES refs17,PRIMARY KEY(cid,ref));
CREATE TABLE notes17(prior TEXT PRIMARY KEY,note TEXT NOT NULL,cid TEXT REFERENCES cards17);

INSERT INTO study17 VALUES('v0.17','# 一张团扇怎样认回原屏？

**集锦屏源流考 · 第十一则　｜　江参两扇、唐代二王屏与东亚装裱　｜　v0.17　｜　2026年12月20日**

汪砢玉记得，父亲的凝霞阁有两架画屏，一架装斗方，一架装团扇，各有一百叶。画渐渐发霉剥落，他在天启七年（1627）奔丧归里，居丧期间让汤子把画装成册子。我们沿着后记里的“江贯道诸幅”，找到了另卷中归在江参名下的两张绢画团扇。现在若有一张保存完好的无款雪景小画摆在面前，凭什么能把它认回来？ 〔[17.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.03](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)〕

**这一次先排除几条看似有用的线索。** 汪氏写的茶与琴，不能当作雪景图里必须有的物件。更可靠的起点是两件的材质、形状、相邻的册次，以及它们和前后其他画的关系。两扇与原屏的关联仍是推定，眼下还没有一件能从明代著录连续追到现藏地点。 〔[17.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.04](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)、[17.05](https://zh.wikisource.org/zh-hant/畫繼/卷三)、[17.06](https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4)〕

## 一　秋意里多出来的山

《丹青三昧》第二幅《霅川秋意》在著录中归于江参。第三幅《霅川雪景》的画家名用他的字“贯道”。两条都记绢画团扇。卞永誉也保留了团扇形制。到了《佩文斋书画谱》，两件各有画题，却看不出原先是第二、第三幅，也读不到绢画团扇四字。两条末尾都注明出自《珊瑚网》。两部书留下了同一组题语。御编书收下文字，也没有证明这两幅画进过内府。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.03](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)、[17.04](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)、[17.09](https://zh.wikisource.org/wiki/御定佩文齋書畫譜_%28四庫全書本%29/卷084)〕

| 汪氏写到什么 | 同样的说法还见于何处 | 用来认画时怎么处理 |
|---|---|---|
| 秋意中的湖天、平远与方寸 | 夏文彦写江参生平时已有这一组词。张丑谈董其昌购得的长卷时也用过 | 只凭这些词，连长卷和团扇都分不开。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.06](https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4)、[17.08](https://zh.wikisource.org/zh-hant/清河書畫舫_%28四庫全書本%29/卷10下)〕 |
| 秋意中的“此则兼层峦叠嶂” | 前半段说江参画风，至“此则”转入眼下这一幅 | 山峦层叠可作图像比对条件，识别力有限。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.06](https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4)〕 |
| 雪景里的清瘦、嗜茶 | 南宋邓椿的江参小传就写过这两件事 | 描述的是画家。没有茶具的画仍可入选。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.05](https://zh.wikisource.org/zh-hant/畫繼/卷三)、[17.06](https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4)〕 |
| 雪景末尾想见画家抚弦 | 句中有“可想见” | 先按观画者的联想处理。琴、琴人和画家自画像都暂不录为画中实景。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)〕 |

细读还有一个小差别。说到湖天，夏文彦用“景”，张丑、汪砢玉用“趣”。说到方寸，夏、汪用“在”，张用“归”。词句既近又交叉，足以表明这套说法在画史和鉴藏记录中通行，尚不足以指明汪氏直接照抄哪一本。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.06](https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4)、[17.08](https://zh.wikisource.org/zh-hant/清河書畫舫_%28四庫全書本%29/卷10下)〕

### 《崇兰图》能不能当别名

汪氏的评语是“不下三衢崇兰图”。陈与义《题崇兰图二首》的题下注，另讲了一件可以独立追索的委托。赵叔问在三衢经营园馆，与陈与义、程致道游其间，请江参作图，另令画史写真。注者还提到此图当时留在赵氏之子平甫家。园居、人物和家藏出于题下注，不能全部算作陈与义的诗中自述。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.07](https://zh.wikisource.org/zh-hant/增廣箋註簡齋詩集_%28四部叢刊本%29/卷第二十九)〕

这就能解释“不下”二字。汪氏拿一件有名的园居图品评眼前的秋景。若把《崇兰图》补作团扇异名，赵家的递藏、另请人画像的经过，都会被错接到汪家。 〔[17.06](https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4)、[17.07](https://zh.wikisource.org/zh-hant/增廣箋註簡齋詩集_%28四部叢刊本%29/卷第二十九)〕

### 雪景末署的人，还记过什么

卷四十三雪景条末见“鴛水菰蘆中人”。同书卷六说到家藏宋人墨迹，署相近的“夗水菰蘆中人”，后接自韵斋。李日华又记在玉水自韵斋看画。卷四十七的“夗水菰蘆中人”干脆追忆自己家里西垞凝霞阁、东垞墨花阁的陈设。三处相合，**这个署名很可能就是汪砢玉的自署**。异写照存，先不增加一名经手藏家。更不能默认署款原来写在扇面上。 〔[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.10](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷06)、[17.11](https://www.shidianguji.com/book/NGJ892411999012848103960/chapter/1lmu82tr08z6r)、[17.12](https://zh.wikisource.org/zh/珊瑚網_%28四庫全書本%29/卷45)、[17.13](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷47)〕

卷四十七还说，凝霞阁有大屏五座、小屏十数座。往前读，谈的是大理石连同几榻椅凳。卷四十四才专说斗方和团扇的两架画屏。同一间屋、同一人回忆，也要先按材料分清是哪一批东西。 〔[17.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[17.13](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷47)〕

## 二　三件容易认错的藏品

为检验这些条件，我把台北故宫可以按作品号复查的三件放回汪氏的描述里。表中尺寸为本幅纵×横，单位厘米。这里只记录三次有具体理由的排除，不代表已查遍公私收藏。

| 作品号与馆名简录 | 为什么会被检出 | 为什么不能据以认回原扇 |
|---|---|---|
| 故畫00099400000　宋江参《千里江山图》卷 | 《石渠宝笈》所录董其昌跋既有香茶，又有崇兰。有关香茶的段落还点出《画继》 | 绢本长卷，46.3 × 546.5。两组罕见语词都相合，形制仍不合。 〔[17.14](https://zh.wikisource.org/zh-hans/石渠寳笈_%28四庫全書本%29/卷42)、[17.15](https://digitalarchive.npm.gov.tw/Collection/Detail/14420?dep=P)〕 |
| 故畫00319600012　恽寿平《仿江贯道溪山暮雪》 | 贯道、雪景、册页 | 纸本，25.2 × 32.4。馆定清人仿作。 〔[17.16](https://digitalarchive.npm.gov.tw/Collection/Detail/7593?dep=P)〕 |
| 故畫00119200009　恽寿平《倣江参江山霁雪》 | 江参、雪景、册页，甚至也是绢本 | 43.5 × 33.6。恽氏题明临江贯道并自署。所临底本也不能由此指定为汪家旧扇。 〔[17.17](https://digitalarchive.npm.gov.tw/Collection/Detail/4616?dep=P)〕 |

这幅长卷还会把检索引向前面查过的严氏家藏。董其昌自述，严世蕃曾托一位有求于他的大官购卷，那人得卷时严氏已败，后来是那家人把画卖给董氏。就这条跋而言，可记严世蕃求购，不能写成严氏旧藏。卷后董氏又抄录吴宽旧跋，亲笔抄写和亲历其事也该分开。 〔[17.15](https://digitalarchive.npm.gov.tw/Collection/Detail/14420?dep=P)〕

以后遇到无款雪扇，值得先翻的是旧托、签条、对开页及同册余叶。若能找到连续旧号，或有拆册以前的照片同时拍到秋、雪二题和相邻画，才可能把单叶接回《丹青三昧》。再从册追到屏，还须另有装屏或拆屏的记录。两段经历不能合算。 〔[17.01](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)、[17.02](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)、[17.03](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)〕

## 三　唐代屏风上，究竟装了什么

旧库 B007 已收宗楚客一案。这次把得书、装屏和宴客几件事拆开看。徐浩《古迹记》文末署建中四年（783）三月，所记中宗朝事早了七十多年。先有武后取出二王书迹给宰相们看，当场收回。接着才到中宗赐书，宗楚客把王羲之、王献之的书迹装成十二扇屏风，另用褚遂良所书《闲居赋》《枯树赋》作屏脚。武延秀那时是座客，回去告诉安乐公主。后来武延秀另一次宴集，记的是举柜示人、散给朝臣。 〔[17.21](https://zh.wikisource.org/wiki/法書要録_%28四庫全書本%29/卷03)、[17.22](https://zh.wikisource.org/wiki/法書要錄/卷三)、[17.25](https://zh.wikisource.org/zh-hant/書苑菁華_%28四庫全書本%29/卷13)〕

**可以试着把事件放在景龙三年三月到次年六月中宗去世前，即709至710年间。** 依据是徐浩称宗楚客为中书令，《新唐书》本纪、宰相表和《资治通鉴》记他在景龙三年三月戊午得此职。月份沿用当时纪月。若是作者追称后来的官衔，就仍依中宗复位后至去世的宽限（705—710）。座客崔湜五月遭贬，十一月又被召入陪大礼，不能据贬官一事就把宴会锁定在当年春天。 〔[17.21](https://zh.wikisource.org/wiki/法書要録_%28四庫全書本%29/卷03)、[17.26](https://zh.wikisource.org/zh-hant/新唐書_%28維基文庫點校本%29/卷004)、[17.27](https://zh.wikisource.org/wiki/新唐書_%28維基文庫點校本%29/卷061)、[17.28](https://zh.wikisource.org/zh-hant/資治通鑑/卷209)〕

### 二十卷能不能分到十二扇上

| 传本或引文 | 所见的数字 | 读法 |
|---|---|---|
| 《法书要录》四库本、《书苑菁华》、《太平御览》四库本 | 二十卷，大小各十轴，十二扇 | 两个十与总数相合。 〔[17.21](https://zh.wikisource.org/wiki/法書要録_%28四庫全書本%29/卷03)、[17.24](https://zh.wikisource.org/zh-hans/太平御覽_%28四庫全書本%29/卷0748)、[17.25](https://zh.wikisource.org/zh-hant/書苑菁華_%28四庫全書本%29/卷13)〕 |
| 《法书要录》通行电子本、《太平御览》四部丛刊本 | 十二卷，大小各十轴，十二扇 | 同一句中的数量不合。先保留异读。 〔[17.22](https://zh.wikisource.org/wiki/法書要錄/卷三)、[17.23](https://zh.wikisource.org/zh-hant/太平御覽_%28四部叢刊本%29/卷之七百四十八)〕 |
| 苏颂集所引 | 二十轴，十二屏 | 计量字也变了。 〔[17.29](https://zh.wikisource.org/zh/蘇魏公文集_%28四庫全書本%29/卷72)〕 |
| 《金石录补》电子本转引苏颂 | 三十卷，十二扇 | 与苏集可见文字不合，待核版影。 〔[17.34](https://www.shidianguji.com/zh/book/CADAL01035234/chapter/1l1ucqdct12jo)〕 |

赐数暂以二十较通。所依据的是句内合数及不同传文，不能把几种转录算成几位目击者。即使二十无误，**卷数、帖数、扇数各在数不同的东西**。同卷所收褚遂良《晋右军王羲之书目》把正书五卷与四十帖并列，便是近在手边的例子。宗屏真正有用的细节是另以两赋作脚，说明文献记下了书迹在屏上的相对位置。下缘是否通贯、两赋怎样分割、正面一扇几纸，均未交代。 〔[17.21](https://zh.wikisource.org/wiki/法書要録_%28四庫全書本%29/卷03)、[17.22](https://zh.wikisource.org/wiki/法書要錄/卷三)、[17.23](https://zh.wikisource.org/zh-hant/太平御覽_%28四部叢刊本%29/卷之七百四十八)、[17.24](https://zh.wikisource.org/zh-hans/太平御覽_%28四庫全書本%29/卷0748)、[17.25](https://zh.wikisource.org/zh-hant/書苑菁華_%28四庫全書本%29/卷13)〕

### 谁把屏脚改成了横卷

北宋苏颂在寿春魏家本《枯树赋》上遇到一个难题。卷末只说贞观四年为燕国公书，未留书者姓名。苏颂相信出自褚遂良，又知道宗楚客屏脚的故事，但他所见偏偏是横卷。他提出两种可能，或后人为便于收藏重新装背，或褚氏另写过一本。末了说“不可复知也”。检索时尤其容易漏过此文，所查苏集的篇题作**《题枯木赋》**。 〔[17.29](https://zh.wikisource.org/zh/蘇魏公文集_%28四庫全書本%29/卷72)〕

晁补之所记更进一步。有人把雍元直临仿的一本当作魏家本，后面又接上苏颂的跋。这意味着即使苏跋的文字逐字无误，眼前的字也可能换成了另一个本子。这里依据《珊瑚网》和《六艺之一录》转录，未见晁氏手迹。 〔[17.30](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷01)、[17.31](https://zh.wikisource.org/zh-hant/六藝之一録_%28四庫全書本%29/卷087)〕

到了隆庆元年（1567），周天球六月题跋设想，武延秀若有赵孟頫这样的临本，也会拿来续屏脚。王世贞八月的跋则直接把装屏者写成武延秀。两人正合作钩摹合刻，不能算两条不同来路的早期证词。王氏另跋与台北故宫所录《经训堂法帖》同样归于武延秀，说明这种说法流传得很具体。就唐代故事本身，仍取能把两次宴客分清的徐浩一系。 〔[17.21](https://zh.wikisource.org/wiki/法書要録_%28四庫全書本%29/卷03)、[17.25](https://zh.wikisource.org/zh-hant/書苑菁華_%28四庫全書本%29/卷13)、[17.30](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷01)、[17.32](https://zh.wikisource.org/zh-hant/弇州四部稿_%28四庫全書本%29/卷131)、[17.33](https://digitalarchive.npm.gov.tw/Collection/Detail/27579?dep=P)、[17.34](https://www.shidianguji.com/zh/book/CADAL01035234/chapter/1l1ucqdct12jo)〕

## 四　把同一块板、同一扇、同一架分开

### 北魏的一块板可以数到哪一步

山西大同司马金龙墓给出太和八年（484）的墓葬年代。木板髹朱漆后作画，两面原各分四层，有榜题或题记。出土较完整的五块只表示保存情况，不能写成原有五扇。 〔[17.18](https://wwj.baoji.gov.cn/zzzb/wbwy/202502/t20250210_1117178.html)、[17.19](https://img.dpm.org.cn/Uploads/File/2022/06/23/u62b3fd8558059.pdf#page=1)〕

吕文平亲手安放过山西博物院2006年陈列的一块，记高81.5、宽20.5、厚2.5厘米。按他的释读，从上往下依次为帝舜尽孝六人、周室三母三人、鲁师春姜及女二人、班婕妤辞同辇六人。**同一板面四层故事**有了具体内容。另据刘永瑞，发掘简报编号第三块背面的第四层还可辨出傅玄铭文。两篇所举的板未在这里强行配号。 〔[17.19](https://img.dpm.org.cn/Uploads/File/2022/06/23/u62b3fd8558059.pdf#page=1)、[17.20](https://ygx.sxu.edu.cn/db/期刊/wwsj/wwsj2007/0705pdf/070514.pdf#page=1)〕

这一板回答了“同一面能不能分层组织多幅图文”。漆地上作画，不能自动推出每层都是一张可以拆下的画。韩国温阳《潇湘八景百衲图》也有相似的辨别问题，李仁淑指出所示画面是先用墨线划区，再往里画。两例只作制作方法的对照。 〔[17.18](https://wwj.baoji.gov.cn/zzzb/wbwy/202502/t20250210_1117178.html)、[17.20](https://ygx.sxu.edu.cn/db/期刊/wwsj/wwsj2007/0705pdf/070514.pdf#page=1)、[17.45](https://www.imaeil.com/page/view/2023020810124844976)〕

### 日本歌仙屏的背签能告诉我们什么

东京国立博物馆 B-3478《色纸三十六歌仙图屏风》为十七世纪六曲一双。每张色纸上有歌仙像与和歌，馆方明记共贴三十六枚，左右各十八枚，依歌合的方式配列。一张约29.2 × 25.2厘米。局部照里，两纸一在右上、一在左下，两角相近。**每隻平均一扇三纸**是算术结果。照片没有完整展示十二扇的折缝，尚不能逐扇填写三个位置。 〔[17.35](https://online.bunka.go.jp/db/heritages/detail/568606)、[17.36](https://colbase.nich.go.jp/collection_items/tnm/B-3478?locale=ja)、[17.38](https://www.tnm.jp/modules/rblog/1/?bclm=-18489600&lang=ja&start=575)、[17.39](https://www.tnm.jp/uploads/fckeditor/blog/201707/uid000233_20170630163902d7695458.jpg)〕

机构年报指明书家名单的来处。屏背贴纸将画归本阿弥光悦，书归光悦、小堀远州各十，乌丸光广、松花堂昭乘各五，近卫信尹六，合计三十六。报告对归笔有保留，较认可近卫、松花堂两家。背签能说明一组作品如何被归名，不能替每张色纸作真迹保证。另有一处值得保留的差别，馆藏页及一份展单记山本达雄旧藏，2023年展单的两个分号写原六郎旧藏。两人可能先后经手，尚无依据排出先后。 〔[17.36](https://colbase.nich.go.jp/collection_items/tnm/B-3478?locale=ja)、[17.37](https://www.nich.go.jp/wp-content/uploads/2018/01/nenpo2016_8-1.pdf#page=7)、[17.40](https://www.tnm.jp/modules/r_exhibition/index.php?controller=item&id=5336&lang=ja)、[17.41](https://www.tnm.jp/modules/r_exhibition/index.php?controller=item&id=7504&lang=ja)〕

### 一张旧纸怎样多出一把扇子

日本文化厅著录的《寸松庵色纸（しものたて并枫图扇面）》保留了更有意思的装法。上方是《古今和歌集》卷五第291首的旧册残叶，下方配一张以红枫表现诗意的金地扇面，两件共贴一张底纸，装成挂轴。箱内旧信与模写图所示和现装吻合。按该条说明，带扇面的四例中，它是当时所知仍把诗、画合留在同一底纸上的一例。 〔[17.42](https://kunishitei.bunka.go.jp/bsys/maindetails/201/10593)〕

再往前，是另一层把握较低的故事。相传堺南宗寺的拉门上贴过三十六枚拆册所得的色纸，佐久间真胜得到其中一批，请土佐光则配画。取走几枚，日本文化厅相关条目作十二，东京国立博物馆另一叶《秋のつき》的说明作十一。这里的“襖”是拉门，现物是挂轴，两者都不列进折屏总数。平安时代的旧纸，也不能用来给这次配扇定年。 〔[17.42](https://kunishitei.bunka.go.jp/bsys/maindetails/201/10593)、[17.43](https://emuseum.nich.go.jp/detail?content_base_id=100384&content_part_id=0&content_pict_id=0&langId=ja&webView=null)、[17.44](https://kunishitei.bunka.go.jp/bsys/maindetails/201/8698)〕

这件挂轴提示了凝霞阁材料中最容易忽略的一点。**今天合在一起的两件东西，可能是在离开原陈设之后才互相配上的。** 即使将来找到秋、雪二扇同册的实物，也只能先证当时同册。要说原来就在一扇屏上相邻，仍需更早的位置记录。

## 五　下一条材料要能回答什么

眼下最值得优先搜寻的是**保留拆装前位置的材料**。例如屏背签条写明某扇上、中、下贴谁家哪件，揭裱记录把旧号与新册次同时抄下，或者同一张旧照既能辨出折缝也能认出画题。单独一条新画名，只能增加候选。

保存记录时分列三种日期，分别记书画完成、装屏、拆下再裱。另把每件作品的署名、题跋署名、屏背归名分栏。这样，一块北魏漆板、一架唐代书屏、晚明的一对团扇著录和一双江户歌仙屏，便各自回答一个问题。**这一轮仍未取得明中期以前中国某一扇上实贴多件独立纸绢书画的逐件记录，也没有建立东亚各地间的定向传承关系。**

## 引注与核对范围

数字指向本次查用的条目。转录、同书异本、馆藏页、局部图各有用途，条目数不代表独立证人数量。古书引文从简，部分用简体并补标点。未见原件处，以所列版本、图说或馆方记录为限。日期为2026年12月20日。

- **[17.01 · 明·汪砢玉《珊瑚网》卷四十四](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44)**　凝霞阁藏画册后记，检“先君凝霞閣”至“砢玉記”。收藏人自述 · 四库本转录。
- **[17.02 · 汪砢玉《珊瑚网》卷四十三](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43)**　《丹青三昧》第二、三幅，检“霅川秋意”及“雪景”。原著录 · 四库本转录。
- **[17.03 · 《汪氏珊瑚网》法书题跋、名画题跋第十三册](https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94)**　国图本 PDF 第94页，第二、三幅相接。沿用 v0.16 书影定位。书影 · 前版复用。
- **[17.04 · 清·卞永誉《书画彚考》卷三十四](https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34)**　《丹青三昧》下江贯道两题，核“绢本团扇”。转录汪氏，校名及形制。
- **[17.05 · 宋·邓椿《画继》卷三](https://zh.wikisource.org/zh-hant/畫繼/卷三)**　江参条，外貌、香茶及宇文氏得画事。画家小传 · 电子本。
- **[17.06 · 元·夏文彦《图绘宝鉴》卷四](https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4)**　江参条，形貌、茶、霅川、湖天及崇兰图。画家小传 · 四库本转录。
- **[17.07 · 宋·陈与义《增广笺注简斋诗集》卷二十九](https://zh.wikisource.org/zh-hant/增廣箋註簡齋詩集_%28四部叢刊本%29/卷第二十九)**　《题崇兰图二首》题下注及第一首，检“趙叔問”。诗与注分读 · 四部丛刊本转录。
- **[17.08 · 明·张丑《清河书画舫》卷十下](https://zh.wikisource.org/zh-hant/清河書畫舫_%28四庫全書本%29/卷10下)**　董玄宰购龚氏《江山不尽图》段，检“湖天之趣”。另一卷画的著录 · 四库本转录。
- **[17.09 · 清·《御定佩文斋书画谱》卷八十四](https://zh.wikisource.org/wiki/御定佩文齋書畫譜_%28四庫全書本%29/卷084)**　宋江参两题，检“霅川”，核条末所注来源。摘录汪氏 · 四库本转录。
- **[17.10 · 汪砢玉《珊瑚网》卷六](https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷06)**　宋人墨迹四十则记末，“夗水”及自韵斋。同书署名 · 四库本转录。
- **[17.11 · 《汪氏珊瑚网法书题跋》卷六](https://www.shidianguji.com/book/NGJ892411999012848103960/chapter/1lmu82tr08z6r)**　国图本电子文字，检“鸳水菰芦中人”。同书异文 · 识典，斋名有识别疑字。
- **[17.12 · 汪砢玉《珊瑚网》卷四十五](https://zh.wikisource.org/zh/珊瑚網_%28四庫全書本%29/卷45)**　李日华跋，检“玉水自韻齋”。同书转录他人跋语。
- **[17.13 · 汪砢玉《珊瑚网》卷四十七](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷47)**　华氏真赏斋段末，检“西垞凝霞閣”，至分宜严氏画品之前。自记家藏石屏 · 四库本转录。
- **[17.14 · 清·《石渠宝笈》卷四十二](https://zh.wikisource.org/zh-hans/石渠寳笈_%28四庫全書本%29/卷42)**　江参《千里江山图》卷董其昌跋及续跋，检“香茶”“崇兰”。卷后题跋著录 · 四库本转录。
- **[17.15 · 台北故宫《宋江参千里江山图》卷](https://digitalarchive.npm.gov.tw/Collection/Detail/14420?dep=P)**　作品号故畫00099400000，藏品14420，核尺寸、质地及拖尾董其昌各跋，检“世藩”“香茶”“崇蘭”。馆藏记录。
- **[17.16 · 台北故宫《清恽寿平仿古山水》册·仿江贯道溪山暮雪](https://digitalarchive.npm.gov.tw/Collection/Detail/7593?dep=P)**　作品号故畫00319600012，藏品7593，核作者及纸本。馆藏记录。
- **[17.17 · 台北故宫《清恽寿平仿古山水》册·倣江参江山霁雪](https://digitalarchive.npm.gov.tw/Collection/Detail/4616?dep=P)**　作品号故畫00119200009，藏品4616，核绢本及南田自题。馆藏记录。
- **[17.18 · 宝鸡市文物局《司马金龙墓出土漆屏》](https://wwj.baoji.gov.cn/zzzb/wbwy/202502/t20250210_1117178.html)**　首批禁止出国（境）展览文物系列，检“朱漆”。文物部门介绍，取材质与保存情况。
- **[17.19 · 刘永瑞《新发现傅玄〈拟金人铭作口铭〉原文》](https://img.dpm.org.cn/Uploads/File/2022/06/23/u62b3fd8558059.pdf#page=1)**　PDF 第1页开头及注1，转引《文物》1972年第3期发掘简报，简报三号板背第四层。论文，墓年、分层与榜题。
- **[17.20 · 吕文平《司马金龙墓屏风漆画赏析》](https://ygx.sxu.edu.cn/db/期刊/wwsj/wwsj2007/0705pdf/070514.pdf#page=1)**　《文物世界》2007年第5期第38页，图一及左栏，PDF 第1页。陈列经手人观察，单板尺寸及画面。
- **[17.21 · 唐·徐浩《古迹记》，载张彦远《法书要录》卷三](https://zh.wikisource.org/wiki/法書要録_%28四庫全書本%29/卷03)**　四库本，检“中書令宗楚客”，正文作二十卷，兼核在座者。唐人追述 · 四库本转录。
- **[17.22 · 《法书要录》卷三，通行分卷电子本](https://zh.wikisource.org/wiki/法書要錄/卷三)**　《晋右军王羲之书目》正书总目、武平一记、徐浩《古蹟记》正文及建中四年结衔。同卷异篇，屏事此本作十二卷，有缺字。
- **[17.23 · 《太平御览》卷七百四十八，四部丛刊本](https://zh.wikisource.org/zh-hant/太平御覽_%28四部叢刊本%29/卷之七百四十八)**　引徐浩《古跡記》，检“楚客”，赐数作十二卷。引文异读 · 电子转录。
- **[17.24 · 《太平御览》卷七百四十八，四库本](https://zh.wikisource.org/zh-hans/太平御覽_%28四庫全書本%29/卷0748)**　引徐浩《古迹记》，检“楚客”，赐数作二十卷。同书他本 · 电子转录。
- **[17.25 · 宋·陈思《书苑菁华》卷十三](https://zh.wikisource.org/zh-hant/書苑菁華_%28四庫全書本%29/卷13)**　检“宗楚客”，注意武后、中宗两事先后及第二场宴会。引文异读 · 四库本转录。
- **[17.26 · 《新唐书》卷四·中宗纪](https://zh.wikisource.org/zh-hant/新唐書_%28維基文庫點校本%29/卷004)**　景龙三年三月戊午、四年六月壬午。纪年约束 · 电子本。
- **[17.27 · 《新唐书》卷六十一·宰相表](https://zh.wikisource.org/wiki/新唐書_%28維基文庫點校本%29/卷061)**　景龙三年己酉三月戊午，宗楚客为中书令。同书表、纪互校。
- **[17.28 · 《资治通鉴》卷二百零九](https://zh.wikisource.org/zh-hant/資治通鑑/卷209)**　景龙二年安乐公主与武延秀、三年三月宗楚客、五月及十一月崔湜。官衔与出入朝时间。
- **[17.29 · 宋·苏颂《苏魏公文集》卷七十二](https://zh.wikisource.org/zh/蘇魏公文集_%28四庫全書本%29/卷72)**　篇题《題枯木賦》，检“壽春魏公”“横巻”，引徐浩作二十轴。所见横卷与推测分记 · 四库本转录。
- **[17.30 · 汪砢玉《珊瑚网》卷一](https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷01)**　褚河南书枯树赋真迹条，晁无咎记、隆庆元年六月周天球题、八月王世贞识。宋明跋语汇录，分署名使用。
- **[17.31 · 清·《六艺之一录》卷八十七](https://zh.wikisource.org/zh-hant/六藝之一録_%28四庫全書本%29/卷087)**　检“雍元直”，条末标《鸡肋集》，署名用字与汪本有异。晁跋平行转录，非另次目验。
- **[17.32 · 明·王世贞《弇州四部稿》卷一百三十一](https://zh.wikisource.org/zh-hant/弇州四部稿_%28四庫全書本%29/卷131)**　《趙子昻枯樹賦真蹟》，检“武延秀”。明人题跋 · 四库本转录。
- **[17.33 · 台北故宫《经训堂法帖（六）》册·元赵孟頫临褚遂良枯树赋](https://digitalarchive.npm.gov.tw/Collection/Detail/27579?dep=P)**　作品号贈帖00006000001，藏品27579，王世贞跋。法帖著录，非原屏书迹。
- **[17.34 · 《金石录补》卷十](https://www.shidianguji.com/zh/book/CADAL01035234/chapter/1l1ucqdct12jo)**　唐褚遂良枯树赋条，检“蘇頌子容”，引文数字与苏集冲突。识典电子文字，未据版影定字。
- **[17.35 · 日本文化遗产数据库《色紙三十六歌仙図屏風》](https://online.bunka.go.jp/db/heritages/detail/568606)**　记录568606，屏制、色纸尺寸、两隻分配及传称书者。馆藏说明。
- **[17.36 · 日本国立博物馆 ColBase《色紙三十六歌仙図屏風》](https://colbase.nich.go.jp/collection_items/tnm/B-3478?locale=ja)**　东京国立博物馆 B-3478，详情栏核旧藏、管理号及尺寸。馆藏动态页，需启用脚本。
- **[17.37 · 日本国立文化财机构《平成28年度年报》](https://www.nich.go.jp/wp-content/uploads/2018/01/nenpo2016_8-1.pdf#page=7)**　东京国立博物馆新收品第4项，检“色紙三十六”，第5项另记贴柜后重卷。机构年报，背签文字据报告转述。
- **[17.38 · 东京国立博物馆《平成28年度新収品展》](https://www.tnm.jp/modules/rblog/1/?bclm=-18489600&lang=ja&start=575)**　2017年7月馆方博客存档，检“色紙三十六歌仙図屏風”，图注标部分。局部图说明，分页位置可能移动。
- **[17.39 · 东京国立博物馆《色紙三十六歌仙図屏風》局部原图](https://www.tnm.jp/uploads/fckeditor/blog/201707/uid000233_20170630163902d7695458.jpg)**　馆方博客配图，右上、左下两纸，仅核局部。图像目验，未收入图像文件。
- **[17.40 · 东京国立博物馆《近衞信尹と三藐院流の書》展品表](https://www.tnm.jp/modules/r_exhibition/index.php?controller=item&id=5336&lang=ja)**　检 B-3478，一双内六曲一隻，山本达雄旧藏。展品表。
- **[17.41 · 东京国立博物馆《近世のやまと絵》展品表](https://www.tnm.jp/modules/r_exhibition/index.php?controller=item&id=7504&lang=ja)**　2023年，检 B-3478-1、B-3478-2，标原六郎旧藏。分期展出记录，旧藏异记。
- **[17.42 · 日本文化厅《寸松庵色紙（しものたて并楓図扇面）》](https://kunishitei.bunka.go.jp/bsys/maindetails/201/10593)**　国指定文化财数据库201/10593，详解末段含付札、书信及模写图。指定说明，区分传说和现装观察。
- **[17.43 · 日本 e国宝《寸松庵色紙（秋のつき）》](https://emuseum.nich.go.jp/detail?content_base_id=100384&content_part_id=0&content_pict_id=0&langId=ja&webView=null)**　东京国立博物馆 B-2750，原册形态及十一枚说。不同残叶，同组传说。
- **[17.44 · 日本文化厅《寸松庵色紙（あきはきの）》](https://kunishitei.bunka.go.jp/bsys/maindetails/201/8698)**　国指定文化财数据库201/8698，指定号02417，十二枚说。不同残叶，同组传说。
- **[17.45 · 李仁淑《옛그림 예찬》第187篇，韩国《每日新闻》](https://www.imaeil.com/page/view/2023020810124844976)**　检“구획”，作者谈八幅中所示两幅的墨线分区，参 N15-KR2。图说，限此例。
');
INSERT INTO refs17 VALUES('17.01','明·汪砢玉《珊瑚网》卷四十四','凝霞阁藏画册后记，检“先君凝霞閣”至“砢玉記”','收藏人自述 · 四库本转录','https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷44');
INSERT INTO refs17 VALUES('17.02','汪砢玉《珊瑚网》卷四十三','《丹青三昧》第二、三幅，检“霅川秋意”及“雪景”','原著录 · 四库本转录','https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷43');
INSERT INTO refs17 VALUES('17.03','《汪氏珊瑚网》法书题跋、名画题跋第十三册','国图本 PDF 第94页，第二、三幅相接。沿用 v0.16 书影定位','书影 · 前版复用','https://upload.wikimedia.org/wikipedia/commons/3/33/NLC892-411999028983-160449_汪氏珊瑚網法書題跋_名畫題跋_第13冊.pdf#page=94');
INSERT INTO refs17 VALUES('17.04','清·卞永誉《书画彚考》卷三十四','《丹青三昧》下江贯道两题，核“绢本团扇”','转录汪氏，校名及形制','https://zh.wikisource.org/zh-hant/書畫彚考_%28四庫全書本%29/卷34');
INSERT INTO refs17 VALUES('17.05','宋·邓椿《画继》卷三','江参条，外貌、香茶及宇文氏得画事','画家小传 · 电子本','https://zh.wikisource.org/zh-hant/畫繼/卷三');
INSERT INTO refs17 VALUES('17.06','元·夏文彦《图绘宝鉴》卷四','江参条，形貌、茶、霅川、湖天及崇兰图','画家小传 · 四库本转录','https://zh.wikisource.org/zh-hant/圖繪寳鑑_%28四庫全書本%29/卷4');
INSERT INTO refs17 VALUES('17.07','宋·陈与义《增广笺注简斋诗集》卷二十九','《题崇兰图二首》题下注及第一首，检“趙叔問”','诗与注分读 · 四部丛刊本转录','https://zh.wikisource.org/zh-hant/增廣箋註簡齋詩集_%28四部叢刊本%29/卷第二十九');
INSERT INTO refs17 VALUES('17.08','明·张丑《清河书画舫》卷十下','董玄宰购龚氏《江山不尽图》段，检“湖天之趣”','另一卷画的著录 · 四库本转录','https://zh.wikisource.org/zh-hant/清河書畫舫_%28四庫全書本%29/卷10下');
INSERT INTO refs17 VALUES('17.09','清·《御定佩文斋书画谱》卷八十四','宋江参两题，检“霅川”，核条末所注来源','摘录汪氏 · 四库本转录','https://zh.wikisource.org/wiki/御定佩文齋書畫譜_%28四庫全書本%29/卷084');
INSERT INTO refs17 VALUES('17.10','汪砢玉《珊瑚网》卷六','宋人墨迹四十则记末，“夗水”及自韵斋','同书署名 · 四库本转录','https://zh.wikisource.org/zh-hant/珊瑚網_%28四庫全書本%29/卷06');
INSERT INTO refs17 VALUES('17.11','《汪氏珊瑚网法书题跋》卷六','国图本电子文字，检“鸳水菰芦中人”','同书异文 · 识典，斋名有识别疑字','https://www.shidianguji.com/book/NGJ892411999012848103960/chapter/1lmu82tr08z6r');
INSERT INTO refs17 VALUES('17.12','汪砢玉《珊瑚网》卷四十五','李日华跋，检“玉水自韻齋”','同书转录他人跋语','https://zh.wikisource.org/zh/珊瑚網_%28四庫全書本%29/卷45');
INSERT INTO refs17 VALUES('17.13','汪砢玉《珊瑚网》卷四十七','华氏真赏斋段末，检“西垞凝霞閣”，至分宜严氏画品之前','自记家藏石屏 · 四库本转录','https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷47');
INSERT INTO refs17 VALUES('17.14','清·《石渠宝笈》卷四十二','江参《千里江山图》卷董其昌跋及续跋，检“香茶”“崇兰”','卷后题跋著录 · 四库本转录','https://zh.wikisource.org/zh-hans/石渠寳笈_%28四庫全書本%29/卷42');
INSERT INTO refs17 VALUES('17.15','台北故宫《宋江参千里江山图》卷','作品号故畫00099400000，藏品14420，核尺寸、质地及拖尾董其昌各跋，检“世藩”“香茶”“崇蘭”','馆藏记录','https://digitalarchive.npm.gov.tw/Collection/Detail/14420?dep=P');
INSERT INTO refs17 VALUES('17.16','台北故宫《清恽寿平仿古山水》册·仿江贯道溪山暮雪','作品号故畫00319600012，藏品7593，核作者及纸本','馆藏记录','https://digitalarchive.npm.gov.tw/Collection/Detail/7593?dep=P');
INSERT INTO refs17 VALUES('17.17','台北故宫《清恽寿平仿古山水》册·倣江参江山霁雪','作品号故畫00119200009，藏品4616，核绢本及南田自题','馆藏记录','https://digitalarchive.npm.gov.tw/Collection/Detail/4616?dep=P');
INSERT INTO refs17 VALUES('17.18','宝鸡市文物局《司马金龙墓出土漆屏》','首批禁止出国（境）展览文物系列，检“朱漆”','文物部门介绍，取材质与保存情况','https://wwj.baoji.gov.cn/zzzb/wbwy/202502/t20250210_1117178.html');
INSERT INTO refs17 VALUES('17.19','刘永瑞《新发现傅玄〈拟金人铭作口铭〉原文》','PDF 第1页开头及注1，转引《文物》1972年第3期发掘简报，简报三号板背第四层','论文，墓年、分层与榜题','https://img.dpm.org.cn/Uploads/File/2022/06/23/u62b3fd8558059.pdf#page=1');
INSERT INTO refs17 VALUES('17.20','吕文平《司马金龙墓屏风漆画赏析》','《文物世界》2007年第5期第38页，图一及左栏，PDF 第1页','陈列经手人观察，单板尺寸及画面','https://ygx.sxu.edu.cn/db/期刊/wwsj/wwsj2007/0705pdf/070514.pdf#page=1');
INSERT INTO refs17 VALUES('17.21','唐·徐浩《古迹记》，载张彦远《法书要录》卷三','四库本，检“中書令宗楚客”，正文作二十卷，兼核在座者','唐人追述 · 四库本转录','https://zh.wikisource.org/wiki/法書要録_%28四庫全書本%29/卷03');
INSERT INTO refs17 VALUES('17.22','《法书要录》卷三，通行分卷电子本','《晋右军王羲之书目》正书总目、武平一记、徐浩《古蹟记》正文及建中四年结衔','同卷异篇，屏事此本作十二卷，有缺字','https://zh.wikisource.org/wiki/法書要錄/卷三');
INSERT INTO refs17 VALUES('17.23','《太平御览》卷七百四十八，四部丛刊本','引徐浩《古跡記》，检“楚客”，赐数作十二卷','引文异读 · 电子转录','https://zh.wikisource.org/zh-hant/太平御覽_%28四部叢刊本%29/卷之七百四十八');
INSERT INTO refs17 VALUES('17.24','《太平御览》卷七百四十八，四库本','引徐浩《古迹记》，检“楚客”，赐数作二十卷','同书他本 · 电子转录','https://zh.wikisource.org/zh-hans/太平御覽_%28四庫全書本%29/卷0748');
INSERT INTO refs17 VALUES('17.25','宋·陈思《书苑菁华》卷十三','检“宗楚客”，注意武后、中宗两事先后及第二场宴会','引文异读 · 四库本转录','https://zh.wikisource.org/zh-hant/書苑菁華_%28四庫全書本%29/卷13');
INSERT INTO refs17 VALUES('17.26','《新唐书》卷四·中宗纪','景龙三年三月戊午、四年六月壬午','纪年约束 · 电子本','https://zh.wikisource.org/zh-hant/新唐書_%28維基文庫點校本%29/卷004');
INSERT INTO refs17 VALUES('17.27','《新唐书》卷六十一·宰相表','景龙三年己酉三月戊午，宗楚客为中书令','同书表、纪互校','https://zh.wikisource.org/wiki/新唐書_%28維基文庫點校本%29/卷061');
INSERT INTO refs17 VALUES('17.28','《资治通鉴》卷二百零九','景龙二年安乐公主与武延秀、三年三月宗楚客、五月及十一月崔湜','官衔与出入朝时间','https://zh.wikisource.org/zh-hant/資治通鑑/卷209');
INSERT INTO refs17 VALUES('17.29','宋·苏颂《苏魏公文集》卷七十二','篇题《題枯木賦》，检“壽春魏公”“横巻”，引徐浩作二十轴','所见横卷与推测分记 · 四库本转录','https://zh.wikisource.org/zh/蘇魏公文集_%28四庫全書本%29/卷72');
INSERT INTO refs17 VALUES('17.30','汪砢玉《珊瑚网》卷一','褚河南书枯树赋真迹条，晁无咎记、隆庆元年六月周天球题、八月王世贞识','宋明跋语汇录，分署名使用','https://zh.wikisource.org/wiki/珊瑚網_%28四庫全書本%29/卷01');
INSERT INTO refs17 VALUES('17.31','清·《六艺之一录》卷八十七','检“雍元直”，条末标《鸡肋集》，署名用字与汪本有异','晁跋平行转录，非另次目验','https://zh.wikisource.org/zh-hant/六藝之一録_%28四庫全書本%29/卷087');
INSERT INTO refs17 VALUES('17.32','明·王世贞《弇州四部稿》卷一百三十一','《趙子昻枯樹賦真蹟》，检“武延秀”','明人题跋 · 四库本转录','https://zh.wikisource.org/zh-hant/弇州四部稿_%28四庫全書本%29/卷131');
INSERT INTO refs17 VALUES('17.33','台北故宫《经训堂法帖（六）》册·元赵孟頫临褚遂良枯树赋','作品号贈帖00006000001，藏品27579，王世贞跋','法帖著录，非原屏书迹','https://digitalarchive.npm.gov.tw/Collection/Detail/27579?dep=P');
INSERT INTO refs17 VALUES('17.34','《金石录补》卷十','唐褚遂良枯树赋条，检“蘇頌子容”，引文数字与苏集冲突','识典电子文字，未据版影定字','https://www.shidianguji.com/zh/book/CADAL01035234/chapter/1l1ucqdct12jo');
INSERT INTO refs17 VALUES('17.35','日本文化遗产数据库《色紙三十六歌仙図屏風》','记录568606，屏制、色纸尺寸、两隻分配及传称书者','馆藏说明','https://online.bunka.go.jp/db/heritages/detail/568606');
INSERT INTO refs17 VALUES('17.36','日本国立博物馆 ColBase《色紙三十六歌仙図屏風》','东京国立博物馆 B-3478，详情栏核旧藏、管理号及尺寸','馆藏动态页，需启用脚本','https://colbase.nich.go.jp/collection_items/tnm/B-3478?locale=ja');
INSERT INTO refs17 VALUES('17.37','日本国立文化财机构《平成28年度年报》','东京国立博物馆新收品第4项，检“色紙三十六”，第5项另记贴柜后重卷','机构年报，背签文字据报告转述','https://www.nich.go.jp/wp-content/uploads/2018/01/nenpo2016_8-1.pdf#page=7');
INSERT INTO refs17 VALUES('17.38','东京国立博物馆《平成28年度新収品展》','2017年7月馆方博客存档，检“色紙三十六歌仙図屏風”，图注标部分','局部图说明，分页位置可能移动','https://www.tnm.jp/modules/rblog/1/?bclm=-18489600&lang=ja&start=575');
INSERT INTO refs17 VALUES('17.39','东京国立博物馆《色紙三十六歌仙図屏風》局部原图','馆方博客配图，右上、左下两纸，仅核局部','图像目验，未收入图像文件','https://www.tnm.jp/uploads/fckeditor/blog/201707/uid000233_20170630163902d7695458.jpg');
INSERT INTO refs17 VALUES('17.40','东京国立博物馆《近衞信尹と三藐院流の書》展品表','检 B-3478，一双内六曲一隻，山本达雄旧藏','展品表','https://www.tnm.jp/modules/r_exhibition/index.php?controller=item&id=5336&lang=ja');
INSERT INTO refs17 VALUES('17.41','东京国立博物馆《近世のやまと絵》展品表','2023年，检 B-3478-1、B-3478-2，标原六郎旧藏','分期展出记录，旧藏异记','https://www.tnm.jp/modules/r_exhibition/index.php?controller=item&id=7504&lang=ja');
INSERT INTO refs17 VALUES('17.42','日本文化厅《寸松庵色紙（しものたて并楓図扇面）》','国指定文化财数据库201/10593，详解末段含付札、书信及模写图','指定说明，区分传说和现装观察','https://kunishitei.bunka.go.jp/bsys/maindetails/201/10593');
INSERT INTO refs17 VALUES('17.43','日本 e国宝《寸松庵色紙（秋のつき）》','东京国立博物馆 B-2750，原册形态及十一枚说','不同残叶，同组传说','https://emuseum.nich.go.jp/detail?content_base_id=100384&content_part_id=0&content_pict_id=0&langId=ja&webView=null');
INSERT INTO refs17 VALUES('17.44','日本文化厅《寸松庵色紙（あきはきの）》','国指定文化财数据库201/8698，指定号02417，十二枚说','不同残叶，同组传说','https://kunishitei.bunka.go.jp/bsys/maindetails/201/8698');
INSERT INTO refs17 VALUES('17.45','李仁淑《옛그림 예찬》第187篇，韩国《每日新闻》','检“구획”，作者谈八幅中所示两幅的墨线分区，参 N15-KR2','图说，限此例','https://www.imaeil.com/page/view/2023020810124844976');
INSERT INTO themes17 VALUES('N17-A','v0.17','《霅川秋意》的层峦','湖天、平远和方寸在江参小传及长卷评语中已见。此则二字以后才转向眼前的层峦。','可保留叠山作为辅助项。册中相邻不能证明原屏相邻。');
INSERT INTO refmap17 VALUES('N17-A','17.01');
INSERT INTO refmap17 VALUES('N17-A','17.02');
INSERT INTO refmap17 VALUES('N17-A','17.03');
INSERT INTO refmap17 VALUES('N17-A','17.04');
INSERT INTO refmap17 VALUES('N17-A','17.06');
INSERT INTO refmap17 VALUES('N17-A','17.08');
INSERT INTO refmap17 VALUES('N17-A','17.09');
INSERT INTO sourcemap17 VALUES('N17-A','总/CN-明-053');
INSERT INTO objectmap17 VALUES('N17-A','B074b');
INSERT INTO related17 VALUES('N17-A','N16-J');
INSERT INTO themes17 VALUES('N17-B','v0.17','《霅川雪景》中的茶与琴','形貌和香茶出自旧传语汇，想见抚弦属评者联想。','不将茶具、琴和画家肖像设为查找图像的必要条件。');
INSERT INTO refmap17 VALUES('N17-B','17.01');
INSERT INTO refmap17 VALUES('N17-B','17.02');
INSERT INTO refmap17 VALUES('N17-B','17.03');
INSERT INTO refmap17 VALUES('N17-B','17.04');
INSERT INTO refmap17 VALUES('N17-B','17.05');
INSERT INTO refmap17 VALUES('N17-B','17.06');
INSERT INTO refmap17 VALUES('N17-B','17.09');
INSERT INTO sourcemap17 VALUES('N17-B','总/CN-明-053');
INSERT INTO objectmap17 VALUES('N17-B','B074b');
INSERT INTO related17 VALUES('N17-B','N16-J');
INSERT INTO themes17 VALUES('N17-C','v0.17','《崇兰图》另有园主','陈与义诗题下注述赵叔问三衢园馆、江参作图、另请写真及平甫家藏。汪氏作比较用。','不能视为《霅川秋意》异名，也不能据此说团扇系多人合作。');
INSERT INTO refmap17 VALUES('N17-C','17.02');
INSERT INTO refmap17 VALUES('N17-C','17.06');
INSERT INTO refmap17 VALUES('N17-C','17.07');
INSERT INTO sourcemap17 VALUES('N17-C','总/CN-明-053');
INSERT INTO objectmap17 VALUES('N17-C','B074b');
INSERT INTO related17 VALUES('N17-C','N16-J');
INSERT INTO themes17 VALUES('N17-D','v0.17','菰芦中人和凝霞阁石屏','鴛水、夗水两种署名与自韵斋及自述家藏相联。汪氏自署可能性高。','不添一位独立藏家。大理石屏五大、十数小另记，勿与二架画屏相加。');
INSERT INTO refmap17 VALUES('N17-D','17.01');
INSERT INTO refmap17 VALUES('N17-D','17.02');
INSERT INTO refmap17 VALUES('N17-D','17.10');
INSERT INTO refmap17 VALUES('N17-D','17.11');
INSERT INTO refmap17 VALUES('N17-D','17.12');
INSERT INTO refmap17 VALUES('N17-D','17.13');
INSERT INTO sourcemap17 VALUES('N17-D','总/CN-明-053');
INSERT INTO objectmap17 VALUES('N17-D','B074');
INSERT INTO objectmap17 VALUES('N17-D','B074b');
INSERT INTO related17 VALUES('N17-D','N07-M01');
INSERT INTO related17 VALUES('N17-D','N16-J');
INSERT INTO themes17 VALUES('N17-E','v0.17','从三个馆藏号排除误认','长卷上也有香茶和崇兰。两件清人雪景册页分别为纸、绢，均属恽寿平仿古。','只排除三件现物的直接对应，未断其底本。董跋所记严世蕃求购不等于入严家。');
INSERT INTO refmap17 VALUES('N17-E','17.02');
INSERT INTO refmap17 VALUES('N17-E','17.05');
INSERT INTO refmap17 VALUES('N17-E','17.07');
INSERT INTO refmap17 VALUES('N17-E','17.14');
INSERT INTO refmap17 VALUES('N17-E','17.15');
INSERT INTO refmap17 VALUES('N17-E','17.16');
INSERT INTO refmap17 VALUES('N17-E','17.17');
INSERT INTO sourcemap17 VALUES('N17-E','总/CN-明-053');
INSERT INTO objectmap17 VALUES('N17-E','B074b');
INSERT INTO related17 VALUES('N17-E','N16-J');
INSERT INTO related17 VALUES('N17-E','N12-Y');
INSERT INTO themes17 VALUES('N17-F','v0.17','司马金龙墓同板四层','一板前面可辨四层人物。墓年484，木板髹漆作画。','五块是保存数量。暂不把陈列板定为简报三号，不属纸绢实贴。');
INSERT INTO refmap17 VALUES('N17-F','17.18');
INSERT INTO refmap17 VALUES('N17-F','17.19');
INSERT INTO refmap17 VALUES('N17-F','17.20');
INSERT INTO related17 VALUES('N17-F','N12-EX');
INSERT INTO themes17 VALUES('N17-G','v0.17','宗楚客与武延秀两宴','宗楚客置屏，武延秀在座。武另会宾客时举柜示书。官称若为当时实职，可试限709年三月至710年六月中宗崩前。','徐浩为后记。若是追称，仍用705至710年。月份均为旧历。');
INSERT INTO refmap17 VALUES('N17-G','17.21');
INSERT INTO refmap17 VALUES('N17-G','17.22');
INSERT INTO refmap17 VALUES('N17-G','17.25');
INSERT INTO refmap17 VALUES('N17-G','17.26');
INSERT INTO refmap17 VALUES('N17-G','17.27');
INSERT INTO refmap17 VALUES('N17-G','17.28');
INSERT INTO sourcemap17 VALUES('N17-G','总/CN-唐-004');
INSERT INTO objectmap17 VALUES('N17-G','B007');
INSERT INTO themes17 VALUES('N17-H','v0.17','二王屏的卷、轴、扇和脚','二十卷与大小各十轴相合，另有十二卷及后出转引三十卷。装十二扇，褚书两赋作脚。','计数对象不同。异文据电子转录，不能还原逐扇件数。');
INSERT INTO refmap17 VALUES('N17-H','17.21');
INSERT INTO refmap17 VALUES('N17-H','17.22');
INSERT INTO refmap17 VALUES('N17-H','17.23');
INSERT INTO refmap17 VALUES('N17-H','17.24');
INSERT INTO refmap17 VALUES('N17-H','17.25');
INSERT INTO refmap17 VALUES('N17-H','17.29');
INSERT INTO refmap17 VALUES('N17-H','17.34');
INSERT INTO sourcemap17 VALUES('N17-H','总/CN-唐-004');
INSERT INTO objectmap17 VALUES('N17-H','B007');
INSERT INTO related17 VALUES('N17-H','N16-M');
INSERT INTO themes17 VALUES('N17-I','v0.17','苏颂两说和晁补之所记配跋','苏集篇题作《题枯木赋》。魏氏横卷或重装或别本，晁记有临本配苏跋。','苏氏自己未决。跋文相符不保证书迹同一，未登记作实有拆屏。');
INSERT INTO refmap17 VALUES('N17-I','17.29');
INSERT INTO refmap17 VALUES('N17-I','17.30');
INSERT INTO refmap17 VALUES('N17-I','17.31');
INSERT INTO sourcemap17 VALUES('N17-I','总/CN-唐-004');
INSERT INTO objectmap17 VALUES('N17-I','B007');
INSERT INTO related17 VALUES('N17-I','N09-S01');
INSERT INTO themes17 VALUES('N17-J','v0.17','明人为何另题武延秀','周天球揣想可续屏脚，王世贞又题武延秀集二王书。二人合作钩刻，王跋还见法帖。','后出异说是接受史材料，不能据此新增一架武氏屏。');
INSERT INTO refmap17 VALUES('N17-J','17.21');
INSERT INTO refmap17 VALUES('N17-J','17.25');
INSERT INTO refmap17 VALUES('N17-J','17.30');
INSERT INTO refmap17 VALUES('N17-J','17.32');
INSERT INTO refmap17 VALUES('N17-J','17.33');
INSERT INTO refmap17 VALUES('N17-J','17.34');
INSERT INTO sourcemap17 VALUES('N17-J','总/CN-唐-004');
INSERT INTO objectmap17 VALUES('N17-J','B007');
INSERT INTO themes17 VALUES('N17-K','v0.17','歌仙屏的贴纸和背签','东博B-3478六曲一双，左右各18枚。五家份额据屏背签，局部图可见两纸对角错落。','归笔分歧、旧藏异记并存。每扇平均三纸，不据均值补逐扇图。');
INSERT INTO refmap17 VALUES('N17-K','17.35');
INSERT INTO refmap17 VALUES('N17-K','17.36');
INSERT INTO refmap17 VALUES('N17-K','17.37');
INSERT INTO refmap17 VALUES('N17-K','17.38');
INSERT INTO refmap17 VALUES('N17-K','17.39');
INSERT INTO refmap17 VALUES('N17-K','17.40');
INSERT INTO refmap17 VALUES('N17-K','17.41');
INSERT INTO sourcemap17 VALUES('N17-K','总/JP-江户-019');
INSERT INTO related17 VALUES('N17-K','N16-E');
INSERT INTO themes17 VALUES('N17-L','v0.17','拉门旧纸与新配枫扇','《寸松庵色纸》现装一例同一底纸上诗下扇，箱中模写与现装相合。取自拉门的张数有十一、十二两说。','襖属拉门，挂轴为后装。旧纸断代不及装配。只作过程对照。');
INSERT INTO refmap17 VALUES('N17-L','17.42');
INSERT INTO refmap17 VALUES('N17-L','17.43');
INSERT INTO refmap17 VALUES('N17-L','17.44');
INSERT INTO related17 VALUES('N17-L','N16-M');
INSERT INTO related17 VALUES('N17-L','N14-A');
INSERT INTO themes17 VALUES('N17-M','v0.17','墨线分画与实贴的区别','韩国温阳例画中分框，北魏例板上分层，日本歌仙屏为色纸实贴。','仅比较不同载体的制作方式。不得推为相传的一条谱系。');
INSERT INTO refmap17 VALUES('N17-M','17.18');
INSERT INTO refmap17 VALUES('N17-M','17.19');
INSERT INTO refmap17 VALUES('N17-M','17.20');
INSERT INTO refmap17 VALUES('N17-M','17.35');
INSERT INTO refmap17 VALUES('N17-M','17.37');
INSERT INTO refmap17 VALUES('N17-M','17.45');
INSERT INTO sourcemap17 VALUES('N17-M','总/KR-朝鲜-030');
INSERT INTO related17 VALUES('N17-M','N15-KR2');
INSERT INTO related17 VALUES('N17-M','N16-E');
INSERT INTO cards17 VALUES('V17-01','认画','《霅川秋意》','S02 · 《丹青三昧》第二幅','著录可查','江参名下，绢画团扇。层峦可辅助比对。','须有旧签、册次或装裱证据把今物接到本册。','N17-A');
INSERT INTO cardrefs17 VALUES('V17-01','17.01');
INSERT INTO cardrefs17 VALUES('V17-01','17.02');
INSERT INTO cardrefs17 VALUES('V17-01','17.03');
INSERT INTO cardrefs17 VALUES('V17-01','17.04');
INSERT INTO cardrefs17 VALUES('V17-01','17.06');
INSERT INTO cardrefs17 VALUES('V17-01','17.08');
INSERT INTO cards17 VALUES('V17-02','认画','《霅川雪景》','S03 · 《丹青三昧》第三幅','著录可查','贯道名下，绢画团扇。查异文时可兼检雪川。','无琴、无茶仍能入选。须与汪藏经历另核。','N17-B');
INSERT INTO cardrefs17 VALUES('V17-02','17.01');
INSERT INTO cardrefs17 VALUES('V17-02','17.02');
INSERT INTO cardrefs17 VALUES('V17-02','17.03');
INSERT INTO cardrefs17 VALUES('V17-02','17.04');
INSERT INTO cardrefs17 VALUES('V17-02','17.05');
INSERT INTO cardrefs17 VALUES('V17-02','17.06');
INSERT INTO cards17 VALUES('V17-03','认画','三衢《崇兰图》','陈与义诗题下注','异作对照','画园并有人物，关联赵氏。','勿作《霅川秋意》旧题。','N17-C');
INSERT INTO cardrefs17 VALUES('V17-03','17.02');
INSERT INTO cardrefs17 VALUES('V17-03','17.06');
INSERT INTO cardrefs17 VALUES('V17-03','17.07');
INSERT INTO cards17 VALUES('V17-04','认画','《千里江山图》','故畫00099400000','排除今物','绢，46.3 × 546.5 cm。董跋有香茶、崇兰。','长卷形制不合。董跋提严世蕃托购，未证入严家。','N17-E');
INSERT INTO cardrefs17 VALUES('V17-04','17.14');
INSERT INTO cardrefs17 VALUES('V17-04','17.15');
INSERT INTO cards17 VALUES('V17-05','认画','《仿江贯道溪山暮雪》','故畫00319600012','排除今物','清恽寿平，纸，25.2 × 32.4 cm。','材料及归属均不合。','N17-E');
INSERT INTO cardrefs17 VALUES('V17-05','17.16');
INSERT INTO cards17 VALUES('V17-06','认画','《倣江参江山霁雪》','故畫00119200009','排除今物','清恽寿平，绢，43.5 × 33.6 cm。','临本自署可查，未明其所见底本。','N17-E');
INSERT INTO cardrefs17 VALUES('V17-06','17.17');
INSERT INTO cards17 VALUES('V17-07','认画','鴛水／夗水菰蘆中人','雪景条末、宋人墨迹及华氏画品末','署名推断','自韵斋、西垞凝霞阁相联，很可能是汪砢玉。','未明题在原叶还是册后，勿据署名新增藏主。','N17-D');
INSERT INTO cardrefs17 VALUES('V17-07','17.02');
INSERT INTO cardrefs17 VALUES('V17-07','17.10');
INSERT INTO cardrefs17 VALUES('V17-07','17.11');
INSERT INTO cardrefs17 VALUES('V17-07','17.12');
INSERT INTO cardrefs17 VALUES('V17-07','17.13');
INSERT INTO cards17 VALUES('V17-08','认画','凝霞阁石屏','西垞 · 大五座，小十数座','分案','同室另有大理石陈设。','与斗方、团扇画屏分记。','N17-D');
INSERT INTO cardrefs17 VALUES('V17-08','17.01');
INSERT INTO cardrefs17 VALUES('V17-08','17.13');
INSERT INTO cards17 VALUES('V17-09','装屏','宗楚客装二王屏','B007 · 景龙三年三月至次年六月中宗崩前','条件断年','官衔当时有效才可取709年三月至710年六月中宗崩前。','保留中宗复位后705—710年总范围。','N17-G');
INSERT INTO cardrefs17 VALUES('V17-09','17.21');
INSERT INTO cardrefs17 VALUES('V17-09','17.26');
INSERT INTO cardrefs17 VALUES('V17-09','17.27');
INSERT INTO cardrefs17 VALUES('V17-09','17.28');
INSERT INTO cards17 VALUES('V17-10','装屏','二王书赐数甲','二十卷，大小各十轴','传文较合','《法书要录》四库本、《太平御览》四库本、《书苑菁华》。','卷数仅指赐书，装十二扇，以褚书作脚。','N17-H');
INSERT INTO cardrefs17 VALUES('V17-10','17.21');
INSERT INTO cardrefs17 VALUES('V17-10','17.24');
INSERT INTO cardrefs17 VALUES('V17-10','17.25');
INSERT INTO cards17 VALUES('V17-11','装屏','二王书赐数乙','十二卷，大小各十轴','异文','《法书要录》通行电子本与《太平御览》四部丛刊本。','与两个十未合，不能猜测一扇一卷。','N17-H');
INSERT INTO cardrefs17 VALUES('V17-11','17.22');
INSERT INTO cardrefs17 VALUES('V17-11','17.23');
INSERT INTO cards17 VALUES('V17-12','装屏','苏颂引徐浩','二十轴，十二屏','转引','现查苏集卷七十二。','当区别卷与轴、屏与扇。','N17-H');
INSERT INTO cardrefs17 VALUES('V17-12','17.29');
INSERT INTO cards17 VALUES('V17-13','装屏','《金石录补》转引','三十卷，十二扇','数字待校','所查电子本托于苏说，实际与苏集不合。','未核此字版影。','N17-H');
INSERT INTO cardrefs17 VALUES('V17-13','17.29');
INSERT INTO cardrefs17 VALUES('V17-13','17.34');
INSERT INTO cards17 VALUES('V17-14','装屏','武延秀的第二次宴会','亦见《书苑菁华》','分案','武延秀先在宗宴，另得书后举柜展示及分散。','未明另有武氏装屏。','N17-G');
INSERT INTO cardrefs17 VALUES('V17-14','17.21');
INSERT INTO cardrefs17 VALUES('V17-14','17.22');
INSERT INTO cardrefs17 VALUES('V17-14','17.25');
INSERT INTO cards17 VALUES('V17-15','改装','魏家《枯树赋》横卷','苏颂《题枯木赋》','两说未决','改装屏脚、同文别本皆由苏提出。','不可据此登记已经拆屏。','N17-I');
INSERT INTO cardrefs17 VALUES('V17-15','17.29');
INSERT INTO cards17 VALUES('V17-16','改装','雍元直临本配苏跋','晁补之记，汪氏及清人转录','转录可查','临本也能附上原有跋文。','不能从跋文单独认定同一卷。','N17-I');
INSERT INTO cardrefs17 VALUES('V17-16','17.30');
INSERT INTO cardrefs17 VALUES('V17-16','17.31');
INSERT INTO cards17 VALUES('V17-17','改装','赵孟頫临本的王世贞题跋','贈帖00006000001','后出说法','王世贞以武延秀为装屏者，周天球有假设语。','查到法帖所载跋语，未见唐屏实物。','N17-J');
INSERT INTO cardrefs17 VALUES('V17-17','17.30');
INSERT INTO cardrefs17 VALUES('V17-17','17.32');
INSERT INTO cardrefs17 VALUES('V17-17','17.33');
INSERT INTO cardrefs17 VALUES('V17-17','17.34');
INSERT INTO cards17 VALUES('V17-18','分区','司马金龙墓漆板前面','吕文平图一 · 81.5 × 20.5 × 2.5 cm','单板观察','自上而下为舜、周室三母、鲁师母女、班婕妤。人物数依吕释为6、3、2、6。','仅此陈列板。四层为直接作画，未证纸绢贴附。','N17-F');
INSERT INTO cardrefs17 VALUES('V17-18','17.18');
INSERT INTO cardrefs17 VALUES('V17-18','17.19');
INSERT INTO cardrefs17 VALUES('V17-18','17.20');
INSERT INTO cards17 VALUES('V17-19','分区','司马金龙墓三号板','简报三号板背面第四层','题记研究','刘永瑞与傅玄铭文比勘。','未将此板与陈列板强合。','N17-F');
INSERT INTO cardrefs17 VALUES('V17-19','17.19');
INSERT INTO cards17 VALUES('V17-20','分区','《潇湘八景百衲图》','温阳 · 八幅中所示两幅','图说','墨线界画区而后作画。','不能因外观似贴就计作分贴作品。','N17-M');
INSERT INTO cardrefs17 VALUES('V17-20','17.45');
INSERT INTO cards17 VALUES('V17-21','实贴','《色纸三十六歌仙图屏风》','B-3478 · 六曲一双','著录及局部图','左右各18枚，局部两纸对角排。色纸各29.2 × 25.2 cm。','无全屏逐扇图，勿填每扇恰三张。','N17-K');
INSERT INTO cardrefs17 VALUES('V17-21','17.35');
INSERT INTO cardrefs17 VALUES('V17-21','17.36');
INSERT INTO cardrefs17 VALUES('V17-21','17.38');
INSERT INTO cardrefs17 VALUES('V17-21','17.39');
INSERT INTO cards17 VALUES('V17-22','实贴','歌仙屏背签','B-3478 · 年报新收品第4项','背签转述','本阿弥光悦10、小堀远州10、乌丸光广5、松花堂昭乘5、近卫信尹6。','传称书者，馆方较认可后两家。未直见背签。','N17-K');
INSERT INTO cardrefs17 VALUES('V17-22','17.37');
INSERT INTO cards17 VALUES('V17-23','实贴','歌仙屏旧藏异记','B-3478 与分号 -1、-2','并存待核','馆藏及旧展单记山本达雄，2023年展单记原六郎。','可先后经手，未获次序证据。','N17-K');
INSERT INTO cardrefs17 VALUES('V17-23','17.36');
INSERT INTO cardrefs17 VALUES('V17-23','17.38');
INSERT INTO cardrefs17 VALUES('V17-23','17.40');
INSERT INTO cardrefs17 VALUES('V17-23','17.41');
INSERT INTO cards17 VALUES('V17-24','改装','寸松庵色纸并枫图扇面','日本文化厅 201/10593','现装记录','上《古今和歌集》第291歌，下配金地枫扇，同纸装轴。旧信附图可校。','拉门贴纸与委托配扇属传说。此轴不计入屏数。','N17-L');
INSERT INTO cardrefs17 VALUES('V17-24','17.42');
INSERT INTO cards17 VALUES('V17-25','改装','南宗寺拉门的三十六纸','东博 B-2750 与指定号02417','异说','佐久间取走十一或十二枚，所引两个馆藏条目各记不同残叶。','不能把相关残叶视为一物，也不能当作十一或十二扇。','N17-L');
INSERT INTO cardrefs17 VALUES('V17-25','17.42');
INSERT INTO cardrefs17 VALUES('V17-25','17.43');
INSERT INTO cardrefs17 VALUES('V17-25','17.44');
INSERT INTO notes17 VALUES('S02','层峦是较具体的画面信息，湖天平远为画家通评。崇兰图为比较对象。','V17-01');
INSERT INTO notes17 VALUES('S03','嗜茶见于画家小传，琴为想象。鴛水／夗水菰蘆中人或即汪氏。','V17-02');
INSERT INTO notes17 VALUES('总/CN-唐-004','中书令若为时称，可试限709年三月至710年六月中宗崩前。宗宴装屏，武宴举柜。原卷数异读保留。','V17-09');
INSERT INTO notes17 VALUES('总/CN-明-053','同阁石屏另记，分见卷四十七。','V17-08');
INSERT INTO notes17 VALUES('N16-J','两团扇仍为候选，核对画家传记及三件馆藏后未认回原物。','V17-04');
CREATE VIEW v_refs17 AS SELECT ref 引注号,title 题名,locator 位置,kind 性质,url 链接 FROM refs17 ORDER BY ref;
CREATE VIEW v_cards17 AS SELECT cid 核对号,scope 类别,item 条目,locator 定位,stage 证据性质,finding 所见,caution 限制,code 专题, (SELECT group_concat(ref,' ') FROM (SELECT ref FROM cardrefs17 WHERE cid=c.cid ORDER BY rowid)) 引注 FROM cards17 c ORDER BY c.rowid;
CREATE VIEW v_new_topics17 AS SELECT code 编号,ver 版本,subject 题目,finding 摘要,limit_note 限制,
coalesce((SELECT group_concat(ref,' ') FROM (SELECT ref FROM refmap17 WHERE code=t.code ORDER BY rowid)),'') 引注,
coalesce((SELECT group_concat(sid,' ') FROM (SELECT sid FROM sourcemap17 WHERE code=t.code ORDER BY rowid)),'') 旧来源,
coalesce((SELECT group_concat(oid,' ') FROM (SELECT oid FROM objectmap17 WHERE code=t.code ORDER BY rowid)),'') 旧对象,
coalesce((SELECT group_concat(previous,' ') FROM (SELECT previous FROM related17 WHERE code=t.code ORDER BY rowid)),'') 关联旧专题 FROM themes17 t ORDER BY t.rowid;
CREATE VIEW v_topics17 AS SELECT * FROM v_topics16 UNION ALL SELECT * FROM v_new_topics17;
CREATE VIEW v_notes17 AS SELECT prior 对应旧号,note 补注,cid 核对号 FROM notes17 ORDER BY rowid;
CREATE VIEW v_search17 AS SELECT v.类别,v.编号,v.题名,v.定位,trim(coalesce(v.判读,'')||CASE WHEN n.prior IS NULL THEN '' ELSE ' 〔v0.17〕'||n.note END) 判读 FROM v_search16 v LEFT JOIN notes17 n ON n.prior=v.编号
UNION ALL SELECT '研究判断',编号,题目,版本,摘要 || ' ' || 限制 FROM v_new_topics17
UNION ALL SELECT '证据核对',核对号,条目,定位,证据性质 || ' · ' || 所见 || ' ' || 限制 FROM v_cards17;
CREATE VIEW v_citations17 AS SELECT c.cid 核对号, c.item 条目,c.code 专题, r.ref 引注号, r.title 题名,r.locator 位置,r.kind 性质,r.url 链接 FROM cards17 c JOIN cardrefs17 m ON m.cid=c.cid JOIN refs17 r ON r.ref=m.ref ORDER BY c.cid,m.rowid;
COMMIT;
