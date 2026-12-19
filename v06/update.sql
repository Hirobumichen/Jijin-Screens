-- Jijin Screens | v0.3 -> v0.6 | SQLite | UTF-8
PRAGMA foreign_keys=ON;
BEGIN IMMEDIATE;
CREATE TABLE supplement (
 sid TEXT PRIMARY KEY REFERENCES sources, first_version TEXT NOT NULL,
 subject TEXT NOT NULL, search_hint TEXT NOT NULL, finding TEXT NOT NULL, caution TEXT NOT NULL);
CREATE TABLE source_pairs (
 source_a TEXT REFERENCES sources,source_b TEXT REFERENCES sources,relation TEXT NOT NULL,
 reason TEXT NOT NULL,decision TEXT NOT NULL,PRIMARY KEY(source_a,source_b),CHECK(source_a<>source_b));
CREATE TABLE screen_rates (
 sid TEXT REFERENCES sources, chi INTEGER CHECK(chi>0), size_text TEXT NOT NULL,
 strip_yuan INTEGER NOT NULL CHECK(strip_yuan>0), single_yuan INTEGER NOT NULL CHECK(single_yuan>0),
 PRIMARY KEY(sid,chi));
CREATE TABLE ad_items (
 sid TEXT REFERENCES sources,seq INTEGER CHECK(seq>0), position TEXT, reading TEXT, note TEXT, PRIMARY KEY(sid,seq));
CREATE TABLE market_sales (
 sid TEXT REFERENCES sources,lot INTEGER CHECK(lot>0), lot_title TEXT, estimate_min INTEGER CHECK(estimate_min>=0),
 estimate_max INTEGER CHECK(estimate_max>=estimate_min), price INTEGER CHECK(price>=0), currency TEXT,
 auction_date TEXT, auction_house TEXT, PRIMARY KEY(sid,lot));
CREATE TABLE qf_descriptions (
 sid TEXT PRIMARY KEY REFERENCES sources,title TEXT,artist_reading TEXT,inscription TEXT,material TEXT,
 original_count INTEGER CHECK(original_count>0), remaining INTEGER CHECK(remaining BETWEEN 0 AND original_count), motifs TEXT);
CREATE TABLE search_log (
 batch TEXT PRIMARY KEY, edition TEXT, platform TEXT, query_text TEXT, hits INTEGER CHECK(hits>=0), scope TEXT, note TEXT);
CREATE TABLE hit_review (
 batch TEXT REFERENCES search_log, page_no INTEGER CHECK(page_no BETWEEN 1 AND 29),
 item_no INTEGER CHECK(item_no BETWEEN 1 AND 15 AND (page_no<29 OR item_no<=7)), category TEXT NOT NULL,
 sid TEXT REFERENCES sources, PRIMARY KEY(batch,page_no,item_no));
INSERT INTO sources VALUES ('ZYJ-01', 'v0.4', '中国', '张树年、张人凤编《张元济书札》增订本下册', '1997年，第1050页，致蒋瑞山第一通，三十二年六月四日', NULL, '据增补稿所核排印本书影', '三尺集锦屏。张元济据第十一号知照单估计至少四幅，请将纸配齐，寄来一张，并询问行数、尺寸、上下款及样张。排印本“定□配齐”的方框未补。');
INSERT INTO passages VALUES (2219, 'ZYJ-01', '增补摘记（含释读）', '三尺集锦屏。张元济据第十一号知照单估计至少四幅，请将纸配齐，寄来一张，并询问行数、尺寸、上下款及样张。排印本“定□配齐”的方框未补。');
INSERT INTO supplement VALUES ('ZYJ-01', 'v0.4', '委托与配纸', '孙镜湖君属书', '一套纸须兼顾厚薄与色泽，一名书写者可以只收一张。', '未见交件、装裱或其余作者。第四十四号润资单归属未定，信末丁女士八幅屏条另计。');
INSERT INTO lookups VALUES ('ZYJ-01', '据增补稿所核排印本书影', NULL, '1997年，第1050页，致蒋瑞山第一通，三十二年六月四日', '一套纸须兼顾厚薄与色泽，一名书写者可以只收一张。 未见交件、装裱或其余作者。第四十四号润资单归属未定，信末丁女士八幅屏条另计。');
INSERT INTO sources VALUES ('TZK-01', 'v0.4', '中国', '黄显功、张伟主编《海派书画文献汇编》卷3《润例 诗词》', '2019年，第1469页，《瓶斋谭泽闿书例》', NULL, '据增补稿所核排印本书影', '篇下注《墨海潮》第2期，1930年10月。四尺、五尺、六尺、八尺、丈二尺，分列屏条每幅与集锦屏单写一幅。');
INSERT INTO passages VALUES (2220, 'TZK-01', '增补摘记（含释读）', '篇下注《墨海潮》第2期，1930年10月。四尺、五尺、六尺、八尺、丈二尺，分列屏条每幅与集锦屏单写一幅。');
INSERT INTO supplement VALUES ('TZK-01', 'v0.4', '润例', '集锦屏只写一幅', '同尺幅两栏基础价相差一至二元，详见价目表。', '未计附加条件，不推成交或价差原因。2013年汇编同文暂不重计，原刊待核。');
INSERT INTO lookups VALUES ('TZK-01', '据增补稿所核排印本书影', NULL, '2019年，第1469页，《瓶斋谭泽闿书例》', '同尺幅两栏基础价相差一至二元，详见价目表。 未计附加条件，不推成交或价差原因。2013年汇编同文暂不重计，原刊待核。');
INSERT INTO sources VALUES ('ZJZ-01', 'v0.4', '中国', '曾纪泽《出使英法俄国日记》，钟叔河编《走向世界丛书》第1辑第5册', '2008年，第679至680页，十一月初六，v0.5补断年', NULL, '据增补稿所核排印本书影', '“写集锦屏一方。饭后，核公文一件，写隶书屏四幅。”前页初二记四十五岁生日。');
INSERT INTO passages VALUES (2221, 'ZJZ-01', '增补摘记（含释读）', '“写集锦屏一方。饭后，核公文一件，写隶书屏四幅。”前页初二记四十五岁生日。');
INSERT INTO supplement VALUES ('ZJZ-01', 'v0.4', '日记量词', '写集锦屏一方', '初六分记两事。月日见排印本，光绪九年及公历1883年12月5日属推定。', '未核卷首。“一方”不能换算成“四幅”或一扇，初五另有委托。');
INSERT INTO lookups VALUES ('ZJZ-01', '据增补稿所核排印本书影', NULL, '2008年，第679至680页，十一月初六，v0.5补断年', '初六分记两事。月日见排印本，光绪九年及公历1883年12月5日属推定。 未核卷首。“一方”不能换算成“四幅”或一扇，初五另有委托。');
INSERT INTO sources VALUES ('QF-01', 'v0.5', '中国', '曲阜市地方史志编纂委员会编《曲阜市志》', '1993年，第621页右栏，第二十四篇《文物》第七节《其他字画》', NULL, '据增补稿所核方志书影，作者名待核', '著录绢本十二幅通景，修志时存八幅，记康熙甲子。作者识别字作“唐荧”。');
INSERT INTO passages VALUES (2222, 'QF-01', '增补摘记（含释读）', '著录绢本十二幅通景，修志时存八幅，记康熙甲子。作者识别字作“唐荧”。');
INSERT INTO supplement VALUES ('QF-01', 'v0.5', '方志著录', '花鸟集锦屏', '可证1993年方志称通景画为集锦屏。', '保留识别字。题名不可径溯康熙年间，与QF-02疑同物。');
INSERT INTO lookups VALUES ('QF-01', '据增补稿所核方志书影，作者名待核', NULL, '1993年，第621页右栏，第二十四篇《文物》第七节《其他字画》', '可证1993年方志称通景画为集锦屏。 保留识别字。题名不可径溯康熙年间，与QF-02疑同物。');
INSERT INTO sources VALUES ('QF-02', 'v0.5', '中国', '大众新闻《300多年的两朵“荷花”，依旧惊艳！》', '孔子博物馆藏品报道，题款及印文段', 'https://m.dzplus.dzng.com/share/general/0/NEWS3516169CCAPGQRNFDOMW', '据增补稿所引报道', '唐炗，字匹士。绢本设色，十二幅通景，报道存八幅。报道释款起首“庚午夏日”。');
INSERT INTO passages VALUES (2223, 'QF-02', '增补摘记（含释读）', '唐炗，字匹士。绢本设色，十二幅通景，报道存八幅。报道释款起首“庚午夏日”。');
INSERT INTO supplement VALUES ('QF-02', 'v0.5', '馆藏报道', '荷花水鸟图屏', '与方志所列残存幅数、质地和题材相合，纪年相差六年。', '待比落款、藏号与半园、唐于光、字子晋三印。');
INSERT INTO lookups VALUES ('QF-02', '据增补稿所引报道', 'https://m.dzplus.dzng.com/share/general/0/NEWS3516169CCAPGQRNFDOMW', '孔子博物馆藏品报道，题款及印文段', '与方志所列残存幅数、质地和题材相合，纪年相差六年。 待比落款、藏号与半园、唐于光、字子晋三印。');
INSERT INTO source_urls VALUES ('QF-02', 'https://m.dzplus.dzng.com/share/general/0/NEWS3516169CCAPGQRNFDOMW', '报道原页');
INSERT INTO sources VALUES ('SH-1921', 'v0.6', '中国', '徐珂编《上海商业名录》', '著录1921年，商務印書館發行广告，无可见印刷页码', NULL, '据增补稿所核广告书影', '从右向左依次见名人書畫扇面合錦屏、張子祥花卉合錦屏及一项残读。');
INSERT INTO passages VALUES (2224, 'SH-1921', '增补摘记（含释读）', '从右向左依次见名人書畫扇面合錦屏、張子祥花卉合錦屏及一项残读。');
INSERT INTO supplement VALUES ('SH-1921', 'v0.6', '商品目录', '合锦屏，命中27/2，横线下第二排，橫牓右邻三列', '同一广告列三个品名，按一个广告来源登记。', '第三项前文及价格未辨明。著录年不能确定广告初刊年，未定是否原迹。');
INSERT INTO lookups VALUES ('SH-1921', '据增补稿所核广告书影', NULL, '著录1921年，商務印書館發行广告，无可见印刷页码', '同一广告列三个品名，按一个广告来源登记。 第三项前文及价格未辨明。著录年不能确定广告初刊年，未定是否原迹。');
INSERT INTO sources VALUES ('YR-1187', 'v0.6', '中国', '倪文东主编《中国书法年鉴 2001》', '著录2006年，第340页上表第1187号', NULL, '据增补稿所核排印本书影', '于右任等四家书合锦屏 书法 四屏。估价人民币12000至15000元，成交24200元。');
INSERT INTO passages VALUES (2225, 'YR-1187', '增补摘记（含释读）', '于右任等四家书合锦屏 书法 四屏。估价人民币12000至15000元，成交24200元。');
INSERT INTO supplement VALUES ('YR-1187', 'v0.6', '拍卖记录', '合锦屏，命中29/3', '题名、件组描述与交易金额分栏。', '未见原拍卖图录。不套用下表公司名，不推拍卖年，不分派作者与屏位。');
INSERT INTO lookups VALUES ('YR-1187', '据增补稿所核排印本书影', NULL, '著录2006年，第340页上表第1187号', '题名、件组描述与交易金额分栏。 未见原拍卖图录。不套用下表公司名，不推拍卖年，不分派作者与屏位。');
INSERT INTO sources VALUES ('ST-14', 'v0.6', '中国', '张轮远作、卢开刚校注《万石斋灵岩大理石谱》', '2020年校注本，第137至138页，《雨花石铭》之四“雁荡一览”', NULL, '据增补稿所核排印本书影', '记嵌石十四幅。圆石居中，径八寸。上下横幅长九寸、高三寸。周围圆石径三寸。');
INSERT INTO passages VALUES (2226, 'ST-14', '增补摘记（含释读）', '记嵌石十四幅。圆石居中，径八寸。上下横幅长九寸、高三寸。周围圆石径三寸。');
INSERT INTO supplement VALUES ('ST-14', 'v0.6', '石屏布局', '雁荡一览集锦屏', '按总数扣除居中一块与上下各一块，得外围十一块。', '外围数为推算，逐块位置未明。前条“黄山云海”外尺寸不移用。');
INSERT INTO lookups VALUES ('ST-14', '据增补稿所核排印本书影', NULL, '2020年校注本，第137至138页，《雨花石铭》之四“雁荡一览”', '按总数扣除居中一块与上下各一块，得外围十一块。 外围数为推算，逐块位置未明。前条“黄山云海”外尺寸不移用。');
INSERT INTO sources VALUES ('ST-14B', 'v0.6', '中国', '郑逸梅著、郑有慧编《艺林人物琐记》', '2021年，第428页，《南北两大藏石家》', NULL, '据增补稿所核排印本书影', '记嵌石十四。华岳三峰、黄山云海、雁荡一览、白云在望的次序与石谱相合。');
INSERT INTO passages VALUES (2227, 'ST-14B', '增补摘记（含释读）', '记嵌石十四。华岳三峰、黄山云海、雁荡一览、白云在望的次序与石谱相合。');
INSERT INTO supplement VALUES ('ST-14B', 'v0.6', '平行记载', '雁荡一览集锦屏', '与ST-14连至同一文献所述对象。', '措辞接近，依存方向待核，不增加独立目验次数。');
INSERT INTO lookups VALUES ('ST-14B', '据增补稿所核排印本书影', NULL, '2021年，第428页，《南北两大藏石家》', '与ST-14连至同一文献所述对象。 措辞接近，依存方向待核，不增加独立目验次数。');
INSERT INTO source_urls VALUES ('ZJZ-01', 'https://zh.wikipedia.org/wiki/曾纪泽', '生年对照，非日记原页');
INSERT INTO source_urls VALUES ('ZJZ-01', 'https://zh.wikisource.org/zh-hans/申報/1883/12/05', '日期对照，非记事证据');
INSERT INTO dates VALUES ('ZYJ-01', '署信', '民国三十二年六月四日', 1943, '依三十二年推定民国纪年');
INSERT INTO dates VALUES ('TZK-01', '原刊', '1930年10月', 1930, '据篇题下注，未读初刊');
INSERT INTO dates VALUES ('ZJZ-01', '推定记事', '光绪九年十一月初六，推定1883-12-05', 1883, '第679页初二生日。按虚岁1839+45−1。未核年首，申报仅供校历。');
INSERT INTO dates VALUES ('QF-01', '志书纪年', '康熙甲子', 1684, '据志书所记，另见QF-02异录');
INSERT INTO dates VALUES ('QF-02', '报道释款', '庚午夏日', 1690, '报道释年，未核实物');
INSERT INTO dates VALUES ('YR-1187', '书名所署', '2001', 2001, '非拍卖年');
INSERT INTO dates VALUES ('ZYJ-01', '版本', '1997', 1997, '增补稿所据本或平台著录年');
INSERT INTO dates VALUES ('TZK-01', '版本', '2019', 2019, '增补稿所据本或平台著录年');
INSERT INTO dates VALUES ('ZJZ-01', '版本', '2008', 2008, '增补稿所据本或平台著录年');
INSERT INTO dates VALUES ('QF-01', '版本', '1993', 1993, '增补稿所据本或平台著录年');
INSERT INTO dates VALUES ('SH-1921', '版本', '1921', 1921, '增补稿所据本或平台著录年');
INSERT INTO dates VALUES ('YR-1187', '版本', '2006', 2006, '增补稿所据本或平台著录年');
INSERT INTO dates VALUES ('ST-14', '版本', '2020', 2020, '增补稿所据本或平台著录年');
INSERT INTO dates VALUES ('ST-14B', '版本', '2021', 2021, '增补稿所据本或平台著录年');
INSERT INTO source_pairs VALUES ('QF-01', 'QF-02', '疑似同物', '原十二、存八、绢本、通景及题材相合，纪年有异', '保留两来源，暂不计入实物数');
INSERT INTO source_pairs VALUES ('ST-14', 'ST-14B', '同物平行文本', '石数、列举次序及措辞相近', '同一对象，独立性待核');
INSERT INTO source_pairs VALUES ('SH-1921', 'ZYJ-01', '机构关联', '均涉商务印书馆', '不得据此推定同一业务、规格或品名');
INSERT INTO families VALUES ('雁荡一览', 'ST-14', '同一文献所述石屏，文本独立性待核');
INSERT INTO families VALUES ('雁荡一览', 'ST-14B', '同一文献所述石屏，文本独立性待核');
INSERT INTO screen_rates VALUES ('TZK-01', 4, '四尺', 3, 4);
INSERT INTO screen_rates VALUES ('TZK-01', 5, '五尺', 4, 5);
INSERT INTO screen_rates VALUES ('TZK-01', 6, '六尺', 5, 6);
INSERT INTO screen_rates VALUES ('TZK-01', 8, '八尺', 6, 8);
INSERT INTO screen_rates VALUES ('TZK-01', 12, '丈二尺', 10, 12);
INSERT INTO ad_items VALUES ('SH-1921', 1, '右', '名人書畫扇面合錦屏', '未证用旧扇');
INSERT INTO ad_items VALUES ('SH-1921', 2, '中', '張子祥花卉合錦屏', '未证全部出自其手');
INSERT INTO ad_items VALUES ('SH-1921', 3, '左', '……合錦屏', '前部小字待核');
INSERT INTO market_sales VALUES ('YR-1187', 1187, '于右任等四家书合锦屏 书法 四屏', 12000, 15000, 24200, 'CNY', NULL, NULL);
INSERT INTO qf_descriptions VALUES ('QF-01', '花鸟集锦屏', '唐荧（识别字）', '康熙甲子', '绢本', 12, 8, '荷花、柳、草、鸟、鱼');
INSERT INTO qf_descriptions VALUES ('QF-02', '荷花水鸟图屏', '唐炗', '庚午夏日', '绢本设色', 12, 8, '荷花、水鸟、鱼藻、垂柳等');
INSERT INTO objects VALUES ('ST14', 'CN', '雁荡一览集锦屏', NULL, '制作年待考', '文献所记石屏', NULL, 'ST-14', '十四幅计嵌石。未明屏架尺寸、折扇数及连接方式。');
INSERT INTO layouts VALUES (33, 'ST14', '全屏', '嵌石', 14, 14, '幅', '总数，以下三行是分项', '明记', 'ST-14');
INSERT INTO layouts VALUES (34, 'ST14', '居中', '圆石', 1, 1, '块', '径八寸', '明记', 'ST-14');
INSERT INTO layouts VALUES (35, 'ST14', '上下', '横幅', 2, 2, '块', '各长九寸、高三寸', '上下各一', 'ST-14');
INSERT INTO layouts VALUES (36, 'ST14', '围绕', '圆石', 11, 11, '块', '径三寸，具体位置不明', '推算 14−1−2', 'ST-14');
INSERT INTO search_log VALUES ('CN-T', 'v0.4', '知网', '集锦屏（主题）', 1, '题名', '跨词误命中');
INSERT INTO search_log VALUES ('CN-F', 'v0.4', '知网', '集锦屏（全文）', 71, '前四页题名', '未逐篇核全文');
INSERT INTO search_log VALUES ('DX-J', 'v0.4', '读秀', '集锦屏', 36, '浏览命中', '未逐条核书影');
INSERT INTO search_log VALUES ('DX-Q', 'v0.5', '读秀', '花鸟集锦屏', 1, '书影', '见QF-01');
INSERT INTO search_log VALUES ('DX-H', 'v0.6', '读秀', '合锦屏', 427, '精确匹配，默认排序，28×15+7，筛题名与片段', '宽筛376条与连续命中18条有交叠。连续命中中2条回看书影。');
INSERT INTO hit_review VALUES ('DX-H', 11, 5, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 13, 10, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 16, 9, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 21, 10, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 26, 6, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 27, 8, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 27, 12, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 28, 12, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 29, 2, '跨句或脱标点', NULL);
INSERT INTO hit_review VALUES ('DX-H', 3, 10, '工程、地名或水系', NULL);
INSERT INTO hit_review VALUES ('DX-H', 13, 7, '工程、地名或水系', NULL);
INSERT INTO hit_review VALUES ('DX-H', 18, 6, '工程、地名或水系', NULL);
INSERT INTO hit_review VALUES ('DX-H', 20, 5, '工程、地名或水系', NULL);
INSERT INTO hit_review VALUES ('DX-H', 21, 5, '工程、地名或水系', NULL);
INSERT INTO hit_review VALUES ('DX-H', 27, 6, '工程、地名或水系', NULL);
INSERT INTO hit_review VALUES ('DX-H', 28, 1, '工程、地名或水系', NULL);
INSERT INTO hit_review VALUES ('DX-H', 27, 2, '回看书影', 'SH-1921');
INSERT INTO hit_review VALUES ('DX-H', 29, 3, '回看书影', 'YR-1187');
INSERT INTO research_queue VALUES ('V6-ZJZ-01', 1, '日记断年', 'ZJZ-01', '核卷首纪年', '先核年，再核中西历日期');
INSERT INTO research_queue VALUES ('V6-QF-01', 1, '曲阜异录', 'QF-01', '查原画落款、三印及旧号', '以馆藏号与款图确认是否同物');
INSERT INTO research_queue VALUES ('V6-TZK-01', 1, '润例', 'TZK-01', '查1930年10月《墨海潮》', '比对五档金额及附加条件');
INSERT INTO research_queue VALUES ('V6-ZYJ-01', 1, '配纸', 'ZYJ-01', '检孙镜湖上款的存世书幅', '比对署名、尺寸和委托记录');
INSERT INTO research_queue VALUES ('V6-SH-1921', 1, '广告', 'SH-1921', '找高清版面', '复核第三项及价目');
INSERT INTO research_queue VALUES ('V6-YR-1187', 1, '交易', 'YR-1187', '查原图录与上表标题', '确认公司、拍卖日期及作者');
CREATE VIEW v_supplement AS
 SELECT s.sid AS 编号,first_version AS 初收,subject AS 主题,title AS 来源,locator AS 定位,
 status AS 核验范围,body AS 摘记,finding AS 判读,caution AS 限度,search_hint AS 复查词,url AS 原页
 FROM supplement x JOIN sources s USING(sid);
CREATE VIEW v_rates AS
 SELECT sid AS 编号,size_text AS 尺幅,strip_yuan AS 屏条每幅元,single_yuan AS 集锦屏单幅元,
 single_yuan-strip_yuan AS 差额元 FROM screen_rates ORDER BY chi;
CREATE VIEW v_catalog06 AS
 SELECT s.sid AS 编号,provenance AS 来源层,region AS 分编,title AS 题名,locator AS 定位,status AS 依据,
 coalesce(x.finding,r.finding,'') AS 判读,url AS 入口
 FROM sources s LEFT JOIN supplement x USING(sid) LEFT JOIN readings r USING(sid)
 ORDER BY (x.sid IS NULL),s.rowid;
COMMIT;
