"""Rebuild the anonymized v0.2 snapshot from sources.md. Python 3.9+, offline.
Run as a script. Refuses an existing output directory. The numeric labels below
encode human decisions on a fixed input order. Do not apply to reordered data.
"""
from pathlib import Path
import argparse, json, re, sqlite3, csv, subprocess, sys, hashlib, collections, tempfile
if __name__ != '__main__':
    raise SystemExit('Run build.py as a standalone script')
ap=argparse.ArgumentParser()
ap.add_argument('--out',type=Path,default=Path('review-output'))
args=ap.parse_args()
out=args.out.resolve()
raw=Path(__file__).with_name('sources.md').read_text(encoding='utf-8').rstrip()+'\n'
src_hash=hashlib.sha256(raw.encode()).hexdigest()
if src_hash!='c45660b6ede02412bd7065ace89afedb64a65f9ffa49159e99e1f893a7c3b955':
    raise ValueError('sources.md content/order differs from v0.2')
main_text,craft_text=raw.split('\n<!-- SECTION:CRAFT -->\n')
def parse(s,k):
 items=re.split(r'(?m)^'+k+' ',s)[1:]
 return {x.split('　')[0]:x for x in items}
a=parse(main_text,'####')
b=parse(craft_text,'###')
assert (len(a),len(b))==(475,25)
out.mkdir()
output_folder=out
# 1. 旧编筛选及逐条判读
rows=list(a.values())+list(b.values())
def nums(s):
 out=set()
 for x in s.split():
  n=list(map(int,x.split('-')));out.update(range(n[0],n[-1]+1))
 return out
obj=nums('1 3-11 13 14 17 18 20-22 25 26 30 34 35 57 62-64 67 74 83 90 92 100 101 103 114 117 119 121 122 132 135 139 140 142 154 159 161-166 170-173 175 176 180 181 188-192 198 199 201-210 217 220 224-226 228-231 237-240 243-249 251-260 263 264 266 269-272 274-280 282 283 284 285 288-291 293-295 297-300 302-306 310 312-329 331-339 341-348 352-355 357-361 364 367 368 371-378 382-394 399-401 403-406 408 409 413-415 417-423 425-428 430-432 436 439-442 445-448 450-452 454 461-463 465 467-475 476-479 481 483-485 487 490 491 493-495 497 500')
frag=nums('77 200 214 223 236 296 309 311 340 411 416 435 456 457 482')
ref=nums('51 193-197 219 281')
shape={317:'各扇画面上方附诗笺。1584年是题诗年。',322:'每扇有近方形书迹与扇形花鸟画，逐扇异形并置。',337:'每扇三人，歌与画像各一枚，共六枚扇面。',353:'据按语，每扇贴团扇画六枚。入朝时间不明。',355:'通常每扇三枚，一曲两枚，合计十七枚。',358:'每扇三图。全屏形状多样，不能推定每扇所配形状。',419:'按语记每扇三格。须查各格是实贴还是分绘。',426:'刘淑名下八曲屏每扇五至六幅。另列的六曲屏不沿用此数。',427:'每扇四至六个单元。总数含三处空白，须区分画面分区与粘贴。',436:'据摘要，一幅中绘有五种以上扇形。按视觉构图收录，实体扇纸未证。',500:'制作编说明馆图可见一扇多幅。未核原装层次。'}
border={74:'两架各百叶，屏扇数不明。',139:'六十八块是整架数据，且为玻璃。',171:'展文与藏品号能否对应仍待核。',217:'总编仅记整屏。另见补证，未回填本轮计数。',224:'十二枚的分配待核。',246:'便面与斗方同见题名，未明是否同扇。',261:'小说写一方方小楷，未明是另纸或同纸。',264:'三挖为馆名用语，载体和逐扇配置须看图。',266:'八件与屏架的关系未明。',270:'三十二扇面与四联可作条件推算，图录题名未列逐扇分布。',283:'馆图描述指向纵向悬挂条屏，单独列为比较。',299:'全屏十二片，未交代各扇片数。',312:'四枚屏风与十六枚色纸，尚缺贴法。',316:'六曲与二十四扇面均为总量信息。',320:'六十条故事不直接等于六十枚贴片。',342:'两屏三段，须核每扇图版。',359:'有总数和取下数，未定位到具体一扇。',378:'文图的扇数记法相异，暂缓采信单扇分布。',450:'六十件、十二幅，不能按平均值复原。',462:'二十四册页与六扇，不等同每扇四幅。',468:'第九扇第五段是局部定位，逐格内容须核图。',490:'十四张交贴、两屏呈览，两屏用量仍待核。',491:'背面文字所在格待查。',497:'本条说总数与修复，逐扇数见总编。同物不加算。'}
change={18:'贴屏后拆出四帧，再购补入。',74:'两架屏画霉脱，后改册。1627年为闻丧时间。',122:'扇面形式改作腰圆吊屏，记有呈进。',132:'已拆下美人画，配杆为谕令，挂轴装年代未明。',135:'不能配扇股的画面改作插屏，有做得记录。',164:'御识称从旧画和集古屏风间选画入册，各幅出处不详。',269:'旧扇揭裱于屏，屏敝后仅存三十二字。',274:'大轴剪为册页，后改六条屏。',279:'祖扇裱屏，记有散失，勿据此复原原数。',283:'馆方说明册页改装为悬挂条屏。',337:'据修复记录，曾揭取、重贴，修复时间与原制时间分列。',359:'馆方称原贴五十九件，后取下三件。',378:'据附注，寺中襖障子于1985年修理时改屏。',383:'部分佛画由屏拆出改为挂轴。',385:'歌集残卷断简分贴入屏。',387:'不同时期扇画后集为屏，装屏年未定。',390:'题名指出绘卷断简入屏，仅据题名列线索。',436:'据摘要，修理中有换序。',450:'整屏散为残片，现存九件。',462:'论文将六扇所配书画追溯到册页。',478:'由原屏组拆出，今为轴。与总编拆屏记录对读。',487:'有起下和试移记录，命贴回与贴回完成分开。',497:'修复时分托扇面与台纸，后逐件贴回。',500:'据馆方说明，跨期扇画后来集成屏。'}
pending={77:'原拟糊屏，未成。',140:'另集锦为指令，未见完成情况。',142:'要求取下旧画并改绘通景，未见完工记载。',154:'围屏和十轴见于不同著录，转换时间与过程待核。',181:'若易册页为条屏是条件句。',271:'原著录者推断册页散失后改屏。',309:'索古扇拟贴屏。',311:'扇面图预备用于贴屏。',422:'调换扇序的原因是研究者判断。',471:'计划修复，未见完成报告。'}
cross=nums('13 14 57 62 119 190 191 199 220 284 294 394 399-401 403 404 406 408 409 415 472 473 493 495 499')
extra={393:'赐高丽紧接秋景烟岚，不能确认前列屏风同赐。',67:'清单列倭屏，摘文缺流向。',392:'礼物清单节录未见双方，需补原文。',57:'郎瑛记软屏传入说。须区别折叠结构与扇内贴画。',105:'方以智质疑软屏外来说，讨论折叠结构。',119:'转引郎瑛，不作第二个独立见证。',106:'合锦可配大小画幅，未指明一件成品。',111:'标号再拼合属于冰裂法。',92:'装屏后易去，未写明画幅再次改装。',121:'十二幅合成一景，可作通景对照。',175:'六幅连景，对照。',176:'十二幅连景，对照。',139:'郎世宁受命画油画，不能替代纸绢装裱证据。',220:'寿屏序文与团扇同时馈赠，文中说已书于屏，不能推成扇面贴屏。',322:'中国书迹在日本屏上，不证整屏来华。',402:'索取礼物，无交付结果。',471:'现代送修不纳入历史礼单。',489:'图中复现贴落，不等于现场安装记录。',495:'订制不等于抵达。'}
groups=[('同一著录',[252,259]),('同一著录',[255,260]),('同篇不同段',[106,107,110,111,112]),('软屏来历之争',[57,105,119]),('同日不同屏',[140,142]),('同一屏组',[132,478]),('同物分录',[337,497]),('同馆同题，核藏号',[387,500]),('同一制作事项，制作编另含1526年条',[303,304,305,306,494]),('另见1526年备贴事项',[311,494]),('同屏不同局部',[427,428,430,431,432,447]),('总表与分录，核日期',[399,400,401,403,406,408]),('同一题材，核是否同物',[353,470]),('同一扇画屏的连续日记',[302]),('同一稿本不同页',[244,245,247,248,249,254,256]),('同类聚藏，比较动因',[74,269,279]),('册页与屏的转换，比较对象',[74,274,283,462]),('寿屏记录疑有重合',[189,237]),('礼单分别列屏、扇',[14,190,404,493,495]),('同一寺藏线索',[327,375])]
groups=[(x,y) for x,y in groups if len(y)>1]
assert not obj&frag and not obj&ref
assert set(shape)|set(change)|cross <= obj|{499}, (set(shape)|set(change)|cross)-obj
def key(i):return ('总/' if i<=475 else '制/')+rows[i-1].split('　')[0]
data=[]
for i,v in enumerate(rows,1):
 t=v.split('\n##')[0].strip();head,body=t.split('\n',1);ident,date=head.split('　',1);src=body.strip().splitlines()[0]
 title=re.split(' · |　\\*\\*作者|\\[出处入口',src.replace('**出处**　',''))[0] if i<=475 else date
 title=title.replace(']（本地地址已移除）','](redacted)')
 title=re.sub(r'\[(.*?)\]\(.*?\)',r'\1',title).strip()
 tags=[k for k,d in [('屏例',obj),('局部或拟作',frag),('检索',ref),('单扇多单元',shape),('布局待查',border),('改装或拆移',change),('改装待查',pending),('跨境礼贸',cross)] if i in d]
 if not tags or not (i in obj|frag|ref):tags.insert(0,'其他参照')
 note=' '.join(d[i] for d in [shape,border,change,pending,extra] if i in d)
 if i in cross:note+=' 礼单、交接或贸易线索，不能据此认定特定形制被仿。'
 connects=[dict(reason=x,keys=[key(j) for j in y if j!=i]) for x,y in groups if i in y]
 data.append(dict(key=key(i),region=ident.split('-')[0],period=ident.split('-')[1],heading=date,title=title,labels=tags,notes=note.strip(),related=connects,source=body.strip()))
assert len({d['key'] for d in data})==500
for sub in (data[:475],data[:283],data[283:391],data[391:475],data[475:]):
 print(collections.Counter(t for d in sub for t in d['labels']))
print('both',[(d['key'],d['title'][:12]) for d in data[:475] if {'改装或拆移','单扇多单元'}<=set(d['labels'])])
print('short',[(d['key'],d['title']) for d in data if len(d['title'])<3])
print([d['key'] for d in data if '跨境礼贸' in d['labels']])
rules={
'屏例':'能指向某件、某组屏或一次具体制屏、题屏、用屏活动。含物名、清单、条屏、通景、题咏、传闻及研究题录。只表示可以追查对象，不要求实物尚存或成品已完成。',
'局部或拟作':'仅有屏用材料、委托意向、备件或局部题诗，无法稳定指向具体成屏。混合条目若另有具体屏例，优先列屏例。',
'检索':'以查词、查目、检索范围或旧札汇总为主。检索未命中不等于古代没有此物。',
'其他参照':'其余材料，如扇、册、装潢通论、词义、市场背景、文学类比及非屏载体。可支持别的问题。',
'单扇多单元':'条文、译文、按语或所录图版说明明确落到一扇或可对应的单幅，且说明多个书画单元或视觉分区。也收分绘与扇形图案，不能据此认定实贴。排除仅列整架总数、含混扇数或只说条屏纵幅者。',
'布局待查':'精选值得回查图版、扇界、载体或计数的近例。没有把总数除以扇数当成观察结果。',
'改装或拆移':'可指出既有作品、局部或屏架经历的一次改作、重组、揭取、易位或解体。包括现代修复、条屏及据题录追索的案例。排除单纯初制、交易和只见指令者。仅一环有据即可，不要求完整履历。',
'改装待查':'只有意向、命令、条件句、前后异名或后人推测等，尚缺执行记录。只收选定的近例。',
'跨境礼贸':'摘录或出处指向跨政权赠送、进贡、进献订制、使节礼单或贸易中的屏风。包括转述和总表，不等于到货。仅扇子、异地收藏、书画作者国籍、近代送修均不计。'}
claims=[]
def c(i,kind,claim,limit,task):
 claims.append(dict(id=f'P{len(claims)+1:02}',sources=[key(j) for j in i],level=kind,claim=claim,limit=limit,next_check=task))
c([74],'文献记载','凝霞阁两架画屏分装斗方和团扇，各百叶。','一架总量不能落实到扇。','查汪氏题跋、旧藏目录及早期图像中的扇界。')
c([74],'文献记载','汪氏追记屏画霉脱后改册。','丁卯系闻丧返里之年，改装具体日期未明。','核对册后题记与各叶题跋。')
c([74,269,279],'比较推断','不同家庭记录中都可见小幅书画随保存状况而改变装式或散失。','家族经历可比较，不能据此建立师承。','分别登记原载体与存留单位，避免补造个体身份。')
c([269],'文献记载','叶氏旧扇破损后揭裱于屏，屏坏后所存仅三十二字。','原扇用途有线索，屏面配置仍未知。','核族谱卷五十八对应页及诗题。')
c([274],'文献记载','张照书迹从大轴剪为册页，再改成六条屏。','挂条不能自动归入折立围屏。','查图录和原条形制，检验裁缝。')
c([106,111],'文本辨析','李渔谈合锦配幅，另谈冰裂法的编号与复合。','不能把冰裂法当成所有合锦的制作程序。','核同篇上下文和初刻本字形。')
c([140,142],'同日对读','同日传旨对花卉围屏与冷枚字画围屏提出不同处理。','两屏不能合并，也未见完工回报。','按原档作别、日期查呈进与收讫。')
c([337,497],'修复资料','女房三十六歌仙屏每扇六枚，修复报告又记录了拆分与重贴。','两编指向同一件作品。现代处理不能直接复原初装。','核报告94–97、113、119页及配位墨书。')
c([436],'研究转述','百扇图一幅内有多种扇形，摘要称修理时曾调换顺序。','多扇形图像不自动等于多张实扇。','核原论文图版与修理层次。')
c([57,105,119],'竞争解释','软屏来源在明清文本中已有分歧。','讨论折叠结构的材料不能直接解释同扇多画。','区分转引、反驳与独立见证。')
c([322,62,493,495],'待检假说','特定日式贴交布局可能曾被中国制作者借鉴。','所举日方实物、输入记录与礼单未指向同一件屏。','优先找描述贴扇布局的来华记录，再核观看或仿制证据。')
c([74,106,217],'待检假说','明清之间的画幅搭配偏好可能发生变化。','个案与装裱议论不能测出各时期的流行比例。','同地区、同用途、相近年代精度下收集能辨扇界的样本。')
supp=[dict(key='补/01',target=key(217),title='王尔烈百寿屏',body='《辽宁日报》2023年4月17日采访记中间七扇每扇十八幅，版面规整。报道还记有诗词，故总编所说书法全为寿字须订正。此处可补布局，仍应回查馆藏图录与现装时间。',url='https://news.lnd.com.cn/system/2023/04/17/030399968.shtml'),dict(key='补/02',target='',title='乾隆十八年十二月二十六、二十八日',body='课件第8页转引，尚未核原档。若八十八张原来分别平贴在同一架十二扇的至多二十四面上，不跨扇、不重叠、无另附散件，则至少一面有四张。不能给出逐扇分配。请先核作别、册页、交接对象和起下范围。',url='')]
out=dict(version='0.1',unit='长编条目。总编475条，制作编25条。每条保留一项主类，其他标签可重叠。未标出不等于不存在。',inputs=[dict(file='sources.md',sha256=src_hash)],rules=rules,records=data,claims=claims,supplement=supp)
for d in data:
 assert all(k in {z['key'] for z in data} for g in d['related'] for k in g['keys'])
 assert len(set(d['labels'])&set(list(rules)[:4]))==1

base=out
out=output_folder

# 2. 经挑选的馆藏与出版物入口、匿名课件第八页节录
research={
 "jin": [
  [
   1,
   "翠管因風颺",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11969?dep=P",
   "故畫00357900001",
   "故畫003579N000000001",
   "馆方列屏风类目"
  ],
  [
   2,
   "錦帆涇曲注",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11970?dep=P",
   "故畫00357900002",
   "故畫003579N000000001",
   "未检出该类目"
  ],
  [
   3,
   "底稱江國春",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11971?dep=P",
   "故畫00357900003",
   "故畫003579N000000002",
   "馆方列屏风类目"
  ],
  [
   4,
   "由來武陵水",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11972?dep=P",
   "故畫00357900004",
   "故畫003579N000000002",
   "未检出该类目"
  ],
  [
   5,
   "珠履陪芳醼",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11973?dep=P",
   "故畫00357900005",
   "故畫003579N000000003",
   "馆方列屏风类目"
  ],
  [
   6,
   "承陛礝磩接",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11974?dep=P",
   "故畫00357900006",
   "故畫003579N000000003",
   "馆方列屏风类目"
  ],
  [
   7,
   "言裝百寶鞍",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11975?dep=P",
   "故畫00357900007",
   "故畫003579N000000004",
   "未检出该类目"
  ],
  [
   8,
   "殊勝水晶域",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11976?dep=P",
   "故畫00357900008",
   "故畫003579N000000004",
   "未检出该类目"
  ],
  [
   9,
   "即樹以為柱",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11977?dep=P",
   "故畫00357900009",
   "故畫003579N000000005",
   "未检出该类目"
  ],
  [
   10,
   "金風入閒庭",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11978?dep=P",
   "故畫00357900010",
   "故畫003579N000000005",
   "馆方列屏风类目"
  ],
  [
   11,
   "賢才非鴻雁",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11979?dep=P",
   "故畫00357900011",
   "故畫003579N000000006",
   "馆方列屏风类目"
  ],
  [
   12,
   "雲霞光上搖",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11980?dep=P",
   "故畫00357900012",
   "故畫003579N000000006",
   "未检出该类目"
  ],
  [
   13,
   "阿閣搆層峰",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11981?dep=P",
   "故畫00357900013",
   "故畫003579N000000007",
   "馆方列屏风类目"
  ],
  [
   14,
   "榿林游涉騁",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11982?dep=P",
   "故畫00357900014",
   "故畫003579N000000007",
   "未检出该类目"
  ],
  [
   15,
   "宣遊何處好",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11983?dep=P",
   "故畫00357900015",
   "故畫003579N000000008",
   "馆方列屏风类目"
  ],
  [
   16,
   "跨水作虹橋",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11984?dep=P",
   "故畫00357900016",
   "故畫003579N000000008",
   "馆方列屏风类目"
  ],
  [
   17,
   "所貴豪俠者",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11985?dep=P",
   "故畫00357900017",
   "故畫003579N000000009",
   "馆方列屏风类目"
  ],
  [
   18,
   "票姚成功還",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11986?dep=P",
   "故畫00357900018",
   "故畫003579N000000009",
   "未检出该类目"
  ],
  [
   19,
   "驚飇無靜柯",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11987?dep=P",
   "故畫00357900019",
   "故畫003579N000000010",
   "馆方列屏风类目"
  ],
  [
   20,
   "叢木成雲林",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11988?dep=P",
   "故畫00357900020",
   "故畫003579N000000010",
   "馆方列屏风类目"
  ],
  [
   21,
   "叢林閑遠閭",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11989?dep=P",
   "故畫00357900021",
   "故畫003579N000000011",
   "馆方列屏风类目"
  ],
  [
   22,
   "王孫去何久",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11990?dep=P",
   "故畫00357900022",
   "故畫003579N000000011",
   "馆方列屏风类目"
  ],
  [
   23,
   "昔日汾河曲",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/11991?dep=P",
   "故畫00357900023",
   "故畫003579N000000012",
   "未检出该类目"
  ],
  [
   24,
   "溫嶠玉鏡臺",
   "https://digitalarchive.npm.gov.tw/Collection/Detail/20289?dep=P",
   "故畫00357900024",
   "故畫003579N000000012",
   "馆方列屏风类目"
  ]
 ],
 "d": {
  "gl": "https://img.dpm.org.cn/Uploads/File/2022/11/21/u637b13ff20e90.pdf#page=4",
  "glasspic": "https://www.dpm.org.cn/Uploads/File/pdf/e9/5a/cc/e95accc45a691f85b57db3954947fb8f.pdf#page=1",
  "furn": "https://www.dpm.org.cn/Uploads/File/2020/05/11/u5eb8f99446d65.pdf#page=11",
  "shou": "https://www.christies.com.cn/zh/lot/lot-5955917",
  "gx": "https://www.dpm.org.cn/collection/gear/229391.html",
  "wan": "https://www.dpm.org.cn/collection/gear/230501.html",
  "wang": "https://epaper.lnd.com.cn/lswbepaper/pc/att/202304/18/d655704f-80c3-4923-aac6-fba3ed881133.pdf#page=1",
  "jin": "https://digitalarchive.npm.gov.tw/Collection/Detail/11968?dep=P",
  "ta": "https://digitalarchive.npm.gov.tw/opendata/Pub/Detail/5?dep=P&mode=full",
  "guan": "https://digitalarchive.npm.gov.tw/opendata/Pub/Detail/13?dep=P&mode=full",
  "wu": "https://digitalarchive.npm.gov.tw/Collection/Detail/41?dep=P",
  "mg": "https://img.dpm.org.cn/Uploads/pdf/6172/T00220_00.pdf#page=1",
  "lh": "https://www.dpm.org.cn/Uploads/pdf/1530/T00050_00.pdf#page=1",
  "jy": "https://www.dpm.org.cn/Uploads/File/2019/12/15/u5df5f0c30fe12.pdf#page=7",
  "yy": "https://www.sothebys.com/zh-hant/%E6%96%87%E7%AB%A0/%E5%85%A9%E5%B9%85%E5%A4%B1%E7%BE%A4%E7%9A%84%E4%B9%BE%E9%9A%86%E5%BE%A1%E9%A1%8C%E5%9C%8D%E5%B1%8F%E7%95%AB",
  "jp1": "https://kunishitei.bunka.go.jp/bsys/maindetails/201/2604",
  "jp2": "https://www.digitalmuseum.pref.tochigi.lg.jp/museweb/detail?cls=collect3b&pkey=%E6%96%87%E8%B3%87-000627",
  "jp3": "https://jmapps.ne.jp/oitrkhk/det.html?data_id=182",
  "jp4": "https://jmapps.ne.jp/hakubutuwakayama/det.html?data_id=161",
  "jp5": "https://online.bunka.go.jp/index.php/heritages/detail/22844",
  "jp6": "https://asia-archive.si.edu/exhibition/screen-with-scattered-fans/",
  "jp7": "https://www.metmuseum.org/art/collection/search/671035",
  "jp8": "https://www.metmuseum.org/art/collection/search/45234",
  "jp9": "https://www.christies.com.cn/zh-cn/lot/lot-6525480",
  "kr1": "https://www.clevelandart.org/art/1998.286.a",
  "kr2": "https://www.clevelandart.org/art/1998.286.b",
  "kr": "https://www.clevelandart.org/art/1998.286",
  "fa3": "https://digitalarchive.npm.gov.tw/Collection/Detail/6585?dep=P",
  "fa5": "https://digitalarchive.npm.gov.tw/Collection/Detail/6580?dep=P",
  "fa6": "https://digitalarchive.npm.gov.tw/Collection/Detail/6583?dep=P",
  "fa7": "https://digitalarchive.npm.gov.tw/Collection/Detail/6582?dep=P",
  "fa8": "https://digitalarchive.npm.gov.tw/Collection/Detail/6576?dep=P",
  "fa9": "https://digitalarchive.npm.gov.tw/Collection/Detail/6584?dep=P",
  "fa10": "https://digitalarchive.npm.gov.tw/Collection/Detail/6586?dep=P",
  "fan": "https://www.waddingtons.ca/auction/asian-art-auction-nov-28-2016/gallery/lot/242/",
  "p1": "https://www.waddingtons.ca/media2/779/waddingtons-6a5b14b369ca21ffc31e6fd4993198bf.jpg",
  "p2": "https://digitalarchive.npm.gov.tw/Image/GetImage?imageId=591300&randomCode=16465538493"
 },
 "gen": [
  [
   [
    "帚木",
    "空蝉",
    "若紫"
   ],
   [
    "紅葉賀",
    "朝顔",
    "花宴"
   ],
   [
    "明石",
    "葵",
    "花散里"
   ],
   [
    "蓬生",
    "関屋",
    "絵合"
   ],
   [
    "竹河",
    "須磨",
    "薄雲"
   ],
   [
    "常夏",
    "野分",
    "篝火"
   ]
  ],
  [
   [
    "蛍",
    "真木柱",
    "匂宮"
   ],
   [
    "藤裏葉",
    "横笛",
    "行幸"
   ],
   [
    "御法",
    "夕霧",
    "幻"
   ],
   [
    "紅梅",
    "梅枝",
    "末摘花"
   ],
   [
    "総角",
    "宿木",
    "早蕨"
   ],
   [
    "椎本",
    "東屋",
    "手習"
   ]
  ]
 ]
}
url=research["d"]
course_extract="""何谓“集锦”？
“合锦”还是“集锦”？

乾隆八年四月十五日
十五日，司庫白世秀、副催總達子來說，太監高玉、胡世傑等傳旨：集錦圍屏上斗方大的多了，嗣後再有
集錦圍屏上斗方，俱用小些的集錦。欽此。

乾隆十五年五月初七日
初七日，員外郎白世秀、司庫達子來說，太監張永太交允禧宣紙畫大小十張（隨黃綾匣一件）。傳旨：著
托紙貼用。欽此。於本月初八日，員外郎白世秀、司庫達子將托得允禧宣紙畫大小十張持進，交太監胡世
傑呈覽。奉旨：著換長春仙館集錦圍屏上畫。欽此。（於本日，員外郎白世秀將允禧畫十張持赴長春仙館
換集錦圍屏上……）

乾隆十八年十二月二十六日
二十六日，員外郎白世秀來說，太監胡世傑交集錦圍屏一架（記十二扇）。傳旨：著交秘殿珠林，將字畫
好鬆起下交進。欽此。於本月二十八日，七品首領薩木哈將起下字畫斗方八十八張，並畫得「天圓地方」
字綾邊圍屏紙樣一張，持進交太監胡世傑呈覽。奉旨：照樣準做綾錦邊，用舊絹空嵌「天圓地方」，其斗
方八十八張留下。欽此。"""

# 3. 数据结构、增补编目、个案判读与假说
db=out/'集锦屏风研究库_v0.2.sqlite'

c=sqlite3.connect(db)
schema="""
PRAGMA foreign_keys=ON;
CREATE TABLE sources(sid TEXT PRIMARY KEY, provenance TEXT NOT NULL, region TEXT, title TEXT NOT NULL, locator TEXT, url TEXT, status TEXT NOT NULL, body TEXT NOT NULL);
CREATE TABLE passages(pid INTEGER PRIMARY KEY, sid TEXT NOT NULL REFERENCES sources, section TEXT, passage TEXT NOT NULL);
CREATE TABLE screening(sid TEXT REFERENCES sources, label TEXT, definition TEXT, PRIMARY KEY(sid,label));
CREATE TABLE links(sid TEXT REFERENCES sources, target TEXT REFERENCES sources, reason TEXT, PRIMARY KEY(sid,target,reason));
CREATE TABLE objects(oid TEXT PRIMARY KEY, region TEXT, name TEXT NOT NULL, accession TEXT, dating TEXT, category TEXT, panels INTEGER CHECK(panels>0), basis TEXT NOT NULL REFERENCES sources, caution TEXT NOT NULL);
CREATE TABLE units(uid TEXT PRIMARY KEY,oid TEXT NOT NULL REFERENCES objects,sequence INTEGER,location TEXT,subject TEXT,agent TEXT,catalog_id TEXT,group_id TEXT,sid TEXT NOT NULL REFERENCES sources,qualification TEXT);
CREATE TABLE events(eid INTEGER PRIMARY KEY,oid TEXT NOT NULL REFERENCES objects,seq INTEGER,dating TEXT,action TEXT,before_state TEXT,after_state TEXT,certainty TEXT,sid TEXT NOT NULL REFERENCES sources,UNIQUE(oid,seq));
CREATE TABLE layouts(lid INTEGER PRIMARY KEY,oid TEXT NOT NULL REFERENCES objects,scope TEXT,material TEXT,low INTEGER,high INTEGER,unit TEXT,description TEXT,method TEXT,sid TEXT NOT NULL REFERENCES sources, CHECK(high>=low));
CREATE TABLE claims(cid TEXT PRIMARY KEY, type TEXT, proposition TEXT NOT NULL, boundary TEXT, next_test TEXT);
CREATE TABLE evidence(cid TEXT REFERENCES claims,sid TEXT REFERENCES sources,relation TEXT NOT NULL,note TEXT, PRIMARY KEY(cid,sid,relation));
CREATE TABLE vocabulary(tid INTEGER PRIMARY KEY,term TEXT,referent TEXT,context TEXT,sid TEXT REFERENCES sources);
CREATE TABLE revisions(rid INTEGER PRIMARY KEY,old_sid TEXT REFERENCES sources,check_sid TEXT REFERENCES sources,issue TEXT,decision TEXT);
CREATE VIEW v_sources AS SELECT sid AS 编号,provenance AS 来源层,region AS 分编,title AS 题名,locator AS 定位,status AS 核验范围,body AS 内容,url AS 链接 FROM sources;
CREATE VIEW v_cases AS SELECT oid AS 对象号,name AS 对象,dating AS 时间,category AS 类别,panels AS 扇数或曲数,accession AS 馆号,basis AS 主据,caution AS 限制 FROM objects;
CREATE VIEW v_evidence AS SELECT c.cid AS 命题号,proposition AS 命题,relation AS 关系,e.note AS 理由,s.sid AS 依据,s.title AS 出处,s.locator AS 定位,boundary AS 不能推出,next_test AS 待查,s.url AS 链接 FROM claims c JOIN evidence e USING(cid) JOIN sources s USING(sid);
CREATE VIEW v_changes AS SELECT e.oid AS 对象号,o.name AS 对象,seq AS 顺序,e.dating AS 时点,action AS 操作,before_state AS 操作前,after_state AS 操作后,certainty AS 证据状态,e.sid AS 据,s.url AS 链接 FROM events e JOIN objects o USING(oid) JOIN sources s ON s.sid=e.sid ORDER BY e.oid,seq;
CREATE VIEW v_layouts AS SELECT l.oid AS 对象号,o.name AS 对象,o.region AS 归属,scope AS 范围,material AS 材质,low AS 下限,high AS 上限,unit AS 计量,description AS 布局,method AS 判读,l.sid AS 来源,s.url AS 链接 FROM layouts l JOIN objects o USING(oid) JOIN sources s ON s.sid=l.sid;
CREATE VIEW v_units AS SELECT u.oid AS 对象号,o.name AS 所属组,sequence AS 次序,location AS 位置,subject AS 单元,agent AS 署名或作者,catalog_id AS 作品或馆号,group_id AS 开号或组号,qualification AS 判定,u.sid AS 依据,s.url AS 链接 FROM units u JOIN objects o USING(oid) JOIN sources s ON s.sid=u.sid ORDER BY u.oid,sequence;
CREATE VIEW v_review AS SELECT old_sid AS 旧条,issue AS 问题,decision AS 处理,check_sid AS 核对据,s.url AS 链接 FROM revisions JOIN sources s ON s.sid=check_sid;
CREATE VIEW v_matches AS SELECT a.oid AS 对象甲,b.oid AS 对象乙,a.material AS 共用材料,a.scope AS 甲范围,b.scope AS 乙范围,a.sid AS 甲据,b.sid AS 乙据 FROM layouts a JOIN layouts b ON a.oid<b.oid AND a.material=b.material WHERE a.low>=2 AND b.low>=2 AND a.unit=b.unit;
CREATE INDEX by_source ON passages(sid);
CREATE INDEX by_basis ON objects(basis);
CREATE INDEX by_mention ON evidence(sid);
CREATE INDEX by_form ON layouts(material,low);
"""
c.executescript(schema)
def put(t,*a):c.execute('INSERT INTO '+t+' VALUES('+','.join(['?']*len(a))+')',a)
def k(n):return base['records'][n-1]['key'] if type(n)==int else n
def source(s,prov,reg,title,loc,link,status,body):
 put('sources',s,prov,reg,title,loc,link,status,body)
 for line in body.splitlines():
  if line.strip():
   m=re.match(r'^\*\*([^*]+)\*\*\s*(.*)',line)
   z,t=m.groups() if m else ('编录正文' if prov in ('总编','制作编') else '摘要或摘录',line)
   put('passages',None,s,z,t)
for i,r in enumerate(base['records'],1):
 urls=re.findall(r'\]\((https?://[^\s]+?)\)(?=\s|$|；|。|，)',r['source'])
 source(k(i),'总编' if i<=475 else '制作编',r['region'],r['title'],r['heading'],urls[0] if urls else None,'沿用长编，核验状态见原条',r['source'])
 for t in r['labels']:put('screening',k(i),t,base['rules'][t])
for r in base['records']:
 for g in r['related']:
  for x in g['keys']:put('links',r['key'],x,g['reason'])
def ext(s,kind,reg,name,loc,web,body,stage='核公开编目'):
 source(s,kind,reg,name,loc,url.get(web,web),stage,body)
def obj(o,reg,name,number,d,kind,n,s,lim):
 put('objects',o,reg,name,number or None,d,kind,n,k(s),lim)
def unit(o,i,loc,t,a,id,g,s,notes):put('units',f'{o}.{i:03}',o,i,loc,t,a or None,id or None,g or None,k(s),notes)
def lay(o,scope,mat,n,u,t,m,s):
 lo,hi=n if type(n)==tuple else (n,n)
 put('layouts',None,o,scope,mat,lo,hi,u,t,m,k(s))
def event(o,i,d,act,b,a,state,s):put('events',None,o,i,d,act,b,a,state,k(s))
def rev(a,b,t,n):put('revisions',None,k(a),k(b),t,n)
def claim(id,kind,what,limit,task,ls):
 put('claims',id,kind,what,limit,task)
 for n,rel,note in ls:put('evidence',id,k(n),rel,note)
for r in base['claims']:claim(r['id'],r['level'],r['claim'],r['limit'],r['next_check'],[(s,'旧版引据','保留原关联，未按支持或反证重新计权。') for s in r['sources']])
cn='CN';jp='JP';kr='KR'
new='新增对象材料';review='旧条补证';sub='分件编目';xref='相关来源'
for i,r in enumerate(course_extract.strip().split('\n\n')[1:],1):
 source('K'+str(i),'课件转引',cn,'匿名课程稿《“集锦屏风”名物考》','第8页 · '+r.splitlines()[0],None,'核课件，原档待查',r)
source('K4','课件图像',cn,'匿名课程稿《“集锦屏风”名物考》','第2页第二图',None,'原课件截图','金廷标册页局部。亭中高士和仕女身后可见多格书画，局部右侧有树冠。')
ext('C01',review,cn,'郭平《王尔烈百寿屏：萃集清代文化艺术的绝世珍品》','《辽沈晚报》2023年4月18日第14版，中七扇及第26、125号','wang','九扇中间七扇分别粘贴十八幅方形泥金纸。共九十一寿字、五幅诗词、三十幅画。无款寿字有争论，另有1797年署年。','报纸版面，未核图录')
ext('C02',review,cn,'Waddington’s 红木镶三十二扇面四联屏','亚洲艺术拍卖 2016-11-28 第242号，主图及反面','fan','目录列三十二扇面，屏框定20世纪初，画作断至19世纪及以前。每联约152.5×60厘米。主图四联上均可见纵向多幅扇画，另面见书法条。','拍卖著录与图版，未实物鉴定')
ext('C03',new,cn,'金廷标《御製用庾信詠畫屏風體》册','台北故宫 故畫003579N000000000，集丛资料、内容简介','jin','馆方介绍依御诗绘围屏二十四幅，现编一册十二开。对安澜园陈设地点保留研究推测。')
ext('C04',review,cn,'金廷标册页第八开与课件图对照','台北故宫，故畫003579N000000008，合开图左半','p2','左幅红柱、绿色横梁、人物、圆扇、右侧树丛及背后屏上画框吻合课件局部。左幅临水架桥，对应第16幅。第15幅在右，有瀑布与宴集。','核合开图，幅序结合画面与题名校订')
ext('C05',new,cn,'张淑娟《清宫玻璃画技艺的传输：欧洲－广州－宫廷》','《故宫博物院院刊》2022年第11期，第85页，图五、六及例一、二','gl','故宫五扇白檀心座屏有三格玻璃画。体和殿旧陈设围屏原十二扇，曾用十一扇，每扇四格中第三格为容镜。两物分列。','论文及图注')
ext('C06',xref,cn,'故宫刊物图版《紫檀边座白檀心玻璃油画围屏》','图题及正面全图，所引PDF第1页','glasspic','图示五扇，单扇纵向三格。与C05例一对照，未取得登记号。','图版比对')
ext('C07',new,cn,'硬木镶缂丝绢绘六十寿屏风','佳士得 lot 5955917，拍品专文首二段','shou','十扇，图录定康熙至雍正。背面上段分上下两个开光，绢绘折枝花卉与扇形缂丝湖石花卉纵向并置。','拍品专文，断代暂依图录')
ext('C08',new,cn,'紫檀木嵌银丝边嵌染牙广西府州图围屏','故宫博物院 故00210692，藏品说明','gx','十二扇按府分配。每扇中间为一府风景，下面另嵌地名与地理沿革说明，眉板和裙板另饰。')
ext('C09',new,cn,'彩漆边座嵌点翠万花献瑞图屏风','故宫博物院 故00210732，藏品说明','wan','十二扇均有透明玻璃护面，点翠花卉构成主体。玻璃护面与玻璃画须分开。')
ext('C10',review,cn,'芮谦、黄剑、宋永吉《故宫博物院藏明清家具撷英》','《紫禁城》2014年第11期，第98–102页，贤后、花卉、沉香、螺钿及插屏各条','furn','贤后图围屏中部十扇上赞下图，两端各配字条。所附1737年记录结尾说紫檀边，与实物著录有别。邻页另录花卉屏、沉香围屏、黑漆螺钿与两件双面插屏。','刊物逐条核读，原档待核')
ext('C11',new,cn,'孟晖《红楼的方式》','故宫刊物节页，雍正九年本年库贮段','mg','作者转引雍正朝资料，库贮玻璃围屏两架，合计二十四扇，祖秉主进。未说明是镜、透明玻璃还是玻璃画。','二次转引')
ext('C12',review,cn,'郎世宁年表','故宫所刊年表，乾隆六年二月初五日','lh','清晖阁玻璃集锦围屏记六十八块，命郎世宁画油画。无逐扇位置。','刊本年表')
ext('C13',review,cn,'静怡轩集锦用字画交贴记录','《故宫学刊》2010年，第194页，乾隆十一年九月初二至初四','jy','初二交付清单按明列张数合计十一，初四记贴讫十二。保留差额，载体未明。','核论文转录，原档待查')
ext('C14',review,cn,'杨丹霞《兩幅失群的乾隆御題圍屏畫》','苏富比，创作缘起、组画顺序、注1、2、8及改裱断年段','yy','据作者列目分记十图。其以著录与印记推测1799至1816年期间揭裱，不等于当年施工记录。','核研究文，不采信流散原因猜测')
for j,t,id,w,desc in [(15,'唐人宫乐图','故畫000357N000000000','ta','馆方以短窄画幅推测曾作小屏。'),(16,'传关仝秋山晚翠','故畫000016N000000000','guan','构图两侧局促，馆方提出或经裁切。作者归属与原装均存疑。'),(17,'吴琚书七言绝句','故書000002N000000000','wu','馆方提出可能出自书法屏风。')]:
 s=f'C{j}';ext(s,new,cn,t+'轴','台北故宫 '+id+'，内容简介或网页展示说明',w,desc+'当前是挂轴。')
 obj(s,cn,t,id,['中晚唐风格','旧题五代，馆方另提北宋中期','南宋'][j-15],'疑似改装',None,s,'原装仅为推测。')
 event(s,1,'未定','可能改装','屏画？','现存挂轴','馆方推测',s)
for i,t,web,loc,desc in [
(1,'等春《花鸟人物图》','jp1','文化厅国指定文化财 201/2604，解说','两隻逐扇贴画，上贴景徐周麟七绝赞。图缺一，诗集载十二首，赞约作于1512至1513年。'),
(2,'源氏物语色纸贴交屏风','jp2','栃木县 文资000627，佐野市立吉泽纪念美术馆，概要','一双每扇三图，共三十六。色纸或为江户初画帖用，屏风或制于江户中期以后；场次仍属暂拟。'),
(3,'书画贴交屏风','jp3','大分县立历史博物馆 ID 182，公开解说','金地六曲一双，每扇十五枚同规格纸，共一百八十。纸上有魯堂蔵印，初装不详。'),
(4,'祇园南海诗书贴交屏风','jp4','和歌山县立博物馆 ID 161，解说','六纸诗书裱入六曲一隻。末扇题记涉及1722年，不能径作整屏制作年。'),
(5,'伊藤兰嵎、野吕介石诗书山水图贴交屏风','jp5','文化遗产在线 22844，概要及解说','六首唐诗与六幅依诗意所绘山水配组，六曲一双。未据总数推断每扇同时有诗有画。'),
(6,'俵屋宗达散扇屏','jp6','史密森尼国立亚洲艺术博物馆 F1900.24，展览说明','四十二纸扇形图贴屏，三十全开、四半开、八合拢。扇骨为画出，馆方认为没有预定实用。'),
(7,'池大雅《苏铁》','jp7','大都会艺术博物馆 2015.300.168，作品说明','作品曾与含扇面、册页的书画一起贴于一双屏，后来拆裱为挂轴。'),
(8,'长泽芦雪等书画杂贴屏','jp8','大都会艺术博物馆 1975.268.72、.73','墨画和书法另纸附于一双六曲屏。左屏书迹有1785年款。汉诗来源与装屏地点分开。'),
(9,'散扇流水屏','jp9','佳士得 lot 6525480，细节及文献','六曲屏装十五幅绢本扇画。图录将扇画定在16世纪，纸屏定在17世纪。')]:
 ext('J%02d'%i,new,jp,t,loc,web,desc,'核图录' if i==9 else '核公开编目或馆方解说')
for n,t,u,body in [('R01','百纳图十扇屏','kr','套件总目。正反两面分别建有子号，合并为一件。'),('R02','百纳图正面','kr1','十扇正面附册页。花鸟、山水与人物各具笔法，多种形状可见。'),('R03','百纳图背面','kr2','背面另书汉诗，与正面合用屏架。')]:
 ext(n,new if n=='R01' else sub,kr,t,'克利夫兰艺术博物馆 '+url[u].split('/')[-1],u,body)
obj('JIN',cn,'金廷标《御製用庾信詠畫屏風體》','故畫003579N000000000','清乾隆','围屏画与现存册',None,'C03','二十四幅不能直接换为原屏二十四扇。所绘屏风另记。')
event('JIN',1,'清乾隆','按御诗作图','庾信诗体与清高宗御诗','围屏画二十四幅','馆方说明','C03')
event('JIN',2,'现藏','编目','原中间装式未明','一册十二开二十四幅','馆方现状','C03')
for i,t,u,num,g,label in research['jin']:
 s=f'N{i:02}';ext(s,sub,cn,'金廷标《'+t+'》','台北故宫，第%d开第%d幅，%s'%((i+1)//2,i,num),u,label+'。器用分类有时仅列桌凳，不按分类直接判定实物。')
 unit('JIN',i,'第%d开'%((i+1)//2),t,'金廷标',num,g,s,label+'。'+('课件第2页局部对应本幅，见C04。' if i==16 else ''))
obj('JIN16',cn,'《跨水作虹橋》亭中所绘屏风','故畫00357900016（宿主画）','清乾隆','画内陈设',None,'N16','馆方并未为画中屏单独定名。')
lay('JIN16','第八开左幅亭内人物后方','画中屏',None,'图区','多格书画并列，人物遮挡。','图像比对，未计每扇','C04')
rev('K4','N16','课件只标册名，合开页易混。','左幅上方诗题、桥与亭中人物指向第16幅。第15幅为同开的另一件。')
obj('FAN10',cn,'慎郡王等《范成大腊月村田乐府图》','延春阁藏十轴','1747年','围屏画组',None,154,'档称十张，著录十轴，转换时间依研究推测。')
for i,(name,person,code) in enumerate(zip('冬舂行 燈市行 祭竈詞 口數粥行 爆竹行 燒火盆行 照田蠶行 分歲詞 賣癡獃詞 打灰堆詞'.split(),'允禧 沈源 周鯤 李世倬 丁觀鵬 張鎬 陳士俊 董邦達 曹夔音 張若澄'.split(),[0,0,2932,0,2927,2930,2929,2923,2931,2933]),1):
 sid='C14';num=None;qual='据杨丹霞文章，所列已佚，现状待核。' if i==1 else '据杨丹霞文章辨认，现藏地待核。'
 if code:
  sid=f'F{i:02}';num='故畫%06dN000000000'%code;qual='台北故宫轴装，组内次序据C14。'
  ext(sid,sub,cn,person+'绘《'+name+'》轴','台北故宫 '+num,'fa'+str(i),qual+('本幅御题说明十首分绘、诗书于图上，署乾隆丁卯首夏。' if i==10 else ''))
 unit('FAN10',i,'文献顺序，非复原扇位',name,person,num,'','C14' if not code else sid,qual)
for i,d,act,b,a,conf,s in [(1,'1747年首夏','分绘题写','范成大十诗','诸臣分绘，高宗书诗于画上','第十轴题记','F10'),(2,'乾隆十二年四月二十九','交裱作','围屏画十张','奉旨托纸','转引档案',154),(3,'同年五月初二','托毕交出','待托画幅','托好取去','转引档案',154),(4,'1799–1816年间？','可能揭裱','围屏画','轴装','杨丹霞推断','C14'),(5,'本次查目','核七轴','十图旧录','七个馆号，余三分记','逐件见units','C14')]:event('FAN10',i,d,act,b,a,conf,s)
rev(154,'F10','裱作十张与现存图如何相连','第十幅题记可核分绘与御书，同组七件另有编目。1799至1816年仍为杨丹霞推测。')
for row in [
('WANG','王尔烈百寿屏','辽阳博物馆','1796祝寿，部分1797署年','书画贴屏',9,217,'年龄与题字不能作为现装年。'),
('WOOD','红木镶三十二扇面四联屏','Waddington’s 242','画作19世纪及以前，框20世纪初','扇画镶屏',4,270,'画心未逐件鉴定。图录清代归属与框年代分别记录。'),
('GL5','紫檀木边座白檀心玻璃油画屏风','故宫博物院 图五','清','玻璃座屏',5,'C05','与1758年贡屏不能确定同一。'),
('GL12','体和殿紫檀木边玻璃油画围屏','故宫博物院 图六','清','玻璃围屏',12,'C05','实际陈设十一扇，第三格为镜。'),
('GLT','粤海关所进紫檀画玻璃五屏风','','1758年十二月十三','贡屏',5,'C05','贡物与GL5不并号。'),
('GL24','雍正九年库贮玻璃围屏两架','','1731年库贮','库存组',None,'C11','两架合计二十四扇，各架分配不明。'),
('SI','硬木镶缂丝绢绘六十寿屏风','佳士得5955917','康熙至雍正，目录断代','异材寿屏',10,'C07','扇形缂丝不等于实扇。'),
('GX','广西府州图围屏','故00210692','清','雕嵌图文屏',12,'C08','一扇多部位，非多幅纸绢。'),
('WH','万花献瑞图屏风','故00210732','清','点翠屏',12,'C09','玻璃为护面。'),
('XH','黄花梨木边架历代贤后图围屏','故宫博物院，刊物第98页','清','图赞围屏',12,'C10','图、赞未必分纸。'),
('XH2','档中照王振鹏手卷配做贤后图炕屏','','1737','炕屏',None,479,'十幅画与十二扇现物不能直接对号。'),
('H12','紫檀木边框楠木心花卉围屏','刊物第99页','清','雕刻图诗屏',12,'C10','阴刻填青，与贴纸分列。'),
('CX','黄花梨木雕沉香围屏','刊物第100页','清','分景对照',12,'C10','每扇主题独立。'),
('LD','黑漆嵌螺钿围屏','刊物第101页','清','分景对照',12,'C10','边饰不另计。'),
('SONG','紫檀木边座乾隆御笔诗画合璧插屏','刊物松图条','画署1753','双面插屏',1,'C10','两面各一不能合为同面两幅。'),
('MEI','紫檀木玉璧座乾隆御笔书画合璧屏','刊物梅图条','清乾隆','双面插屏',1,'C10','两面分别著录。')]:obj(row[0],cn,*row[1:])
for o,sc,mat,n,u,t,m,s in [
('WANG','中间七扇各扇','纸本书画',18,'书画','每扇两列，同规格泥金方纸，合计126幅。','采访明列','C01'),
('WOOD','全图所见各联画面','扇画',(2,None),'书画','各联都有上下相隔的多幅扇画。整架三十二幅。','正面照片可见下限，不按均值','C02'),
('GL5','五扇各扇','玻璃画',3,'画格','仙山楼阁、花卉、山水楼阁，中扇有海屋添筹。','论文与图版','C05'),
('GL12','各扇','玻璃画',3,'画格','四格中三画一镜。仙道、罗浮山、容镜、进宝。','逐格排除容镜','C05'),
('SI','背面上段','绢画与缂丝',2,'图区','壶门式绢画在上，扇形缂丝在下。','拍品说明','C07'),
('GX','每扇','象牙雕嵌',None,'图文','四个结构区，图与地理文字分层。','馆方说明','C08'),
('XH','中十扇','绢本图赞',1,'画心','每扇一画，上方另有赞文。','刊物说明','C10'),
('H12','每扇','木雕',1,'诗','每扇刻诗一首，花卉与裙板人物另分。','刊物说明','C10'),
('LD','每扇屏心','螺钿',1,'景','每扇各一山水景。','刊物说明','C10')]:lay(o,sc,mat,n,u,t,m,s)
for o,x,y in [('SONG','松图','咏黄山松树子'),('MEI','墨梅','御笔诗')]:
 for n,t in enumerate([x,y]):lay(o,'画面' if not n else '书面','藏经纸',1,'书画',t,'两面有别','C10')
for i,(n,t) in enumerate([(26,'无款楷书寿字，御笔归属有争议'),(76,'梅花灵芝图，汪承霈'),(100,'乌头寿字，署待生金翁孙'),(125,'篆书寿字，报道录嘉庆丁巳年款')]):
 unit('WANG',n,'报道编号，未换算扇位',t,'','','','C01','据报刊，须回查图录原件。')
for i,t in enumerate('桂林 平乐 浔州 南宁 思恩 镇安 柳洲 庆远 太平 泗城 郁林 梧州'.split(),1):unit('GX',i,'从左至右',t+'府','','','','C08','依馆页次序。第七项保留馆页用字，待核屏上铭文。')
for i,t in enumerate(['仙道人物','罗浮山全图','容镜','西洋人物进宝'],1):unit('GL12',i,'单扇通式第%d格'%i,t,'','','','C05','位置类型，仅记一次。')
rev(217,'C01','总编称书法全寿字、御笔已定','另有五幅诗词，第26号无款作者存争议，第125号报道署1797。保留旧录供核。')
rev(270,'C02','仅有总数','正面全图可辨一联多幅。框年与旧扇画年代拆开。')
rev(479,'C10','图样与实物认同','制档末称紫檀，现藏黄花梨。分设XH与XH2。')
rev(482,'C13','清单与完工数','本次按转录明列数相加为11，末报12。核底册是否漏记，不补造第十二件。')
rev(139,'C12','玻璃集锦围屏','年表核名及总量，未据此连接到五扇或十二扇实物。')
for i,(t,id,d,n,lim) in enumerate([
('等春花鸟人物图屏风','国指定201/2604','室町，赞约1512–1513',12,'一图缺，题赞推年另记。'),
('源氏物语色纸贴交屏风','佐野市立吉泽纪念美术馆 文资000627','色纸约江户初，屏约江户中期以后',12,'各段题材暂拟，画帖用途未定。'),
('魯堂蔵印书画贴交屏风','大分 ID182','书画幕末，装屏不详',12,'统一纸式并不保证原先就是一套屏。'),
('祇园南海诗书贴交屏风','和歌山 ID161','18世纪',6,'末款所述诗事与装屏时间分开。'),
('诗书山水图贴交屏风','文化遗产在线 22844','1780，馆定',12,'六诗六画不推出同扇诗画。'),
('俵屋宗达散扇屏','Freer F1900.24','17世纪初',6,'扇形画纸为贴入，扇骨为描画。'),
('池大雅苏铁及其原属屏组','Met 2015.300.168','江户',None,'馆号属挂轴，不是原屏号。'),
('长泽芦雪等书画杂贴屏','Met 1975.268.72, .73','1785年书款',12,'汉诗文本不证明实物由中国传入。'),
('散扇流水屏','佳士得6525480','16世纪扇画，17世纪屏',6,'年代依图录。')],1):
 s=f'J{i:02}';obj(s,jp,t,id,d,'比较材料',n,s,lim)
obj('R01',kr,'百纳图屏','Cleveland 1998.286','19世纪晚期','双面折屏',10,'R01','正背面子号共享一架，题名不代表一百枚。')
for i,(face,t) in enumerate([('a','正面册页画'),('b','背面书法')],1):unit('R01',i,'分面',t,'','1998.286.'+face,'1998.286','R0'+str(i+1),'分面馆号，非两件屏。')
for i,half in enumerate(research['gen']):
 for j,panel in enumerate(half,1):
  for z,name in enumerate(panel,1):
   unit('J02',i*18+(j-1)*3+z,('松島隻','三保松原隻')[i]+f' 第{j}组 组内{z}',name,'','','','J02','依地方说明的分组次序，场面暂拟，不设左右方向。')
for o,n,t in [('J01',2,'每一存图上另贴诗赞，一图佚。'),('J02',3,'每扇三图，共三十六。'),('J03',15,'每扇十五枚同规格纸，共一百八十。')]:lay(o,'有画各扇','纸本书画',n,'书画',t,'公开编目',o)
for i,t in enumerate(['全开三十','半开四','闭合八'],1):unit('J06',i,'全屏分类',t,'','','','J06','图形状态，非扇骨实物。')
event('J07',1,'原装时间未定','贴屏','书画单幅','一双屏','馆方追述','J07')
event('J07',2,'后期','拆裱','原屏画','现存挂轴','馆方追述','J07')
event('GL12',1,'体和殿陈设','减扇','十二扇','十一扇陈设，一扇另存','论文记载','C05')
event('J02',1,'江户中期以后？','疑似改配','拟供画帖的色纸','贴交屏','机构推测','J02')
oldobjs="""7|宗楚客二王书迹屏|12|书迹装屏|卷数有异文，不能复原逐扇。
14|谢表别启倭画屏风一双||贡礼|扇与屏分列。
18|宋用臣所述李成画屏||拆换|传述，画作真伪另论。
62|李开先所见日本金屏||输入|无扇内布局。
74|凝霞阁斗方屏||聚藏|百叶为一架总数。
74|凝霞阁团扇屏||聚藏|不是一百扇，原团扇使用史未知。
92|墨花阁董书屏||聚藏|十幅、数十幅有异。
117|孔尚任所述琼花屏幛||合装|大小分配与同扇布局分开。
121|高凤翰甘谷图通景屏||通景对照|十二幅不等于十二幅独立画。
122|西洋画腰圆吊屏二件||改作|扇形未必为旧扇。
132|深居图屏画组|12|拆屏|现装时间不明。
135|羊皮西洋景扇面插屏||改作|扇股配制未成。
139|清晖阁玻璃集锦围屏||命作|六十八块是全架数。
140|乾隆八年花卉围屏||重组指令|勿与冷枚屏合并。
142|冷枚字画围屏|12|改绘指令|通景属拟换画。
164|名画荟珍册||多来源选画|十二帧不能全归入集古屏风。
171|戴熙书画合璧团扇面集锦屏||条屏待查|展文与藏品号关系待定。
220|琉球国王所送寿屏||赠礼|十二幅序文与团扇分列。
224|京都所藏清代书画扇面屏风||扇面屏|十二枚未定位。
237|道光十七年合制寿屏||寿屏|参与者人数不是画面数。
246|张熊等花卉便面斗方屏||异形待查|同名并举未证同扇。
254|屠仲芬为澹泉所书合锦屏一方||部分|四方之一不等于四扇。
257|黄忠端书画集锦屏二轴||轴装|防止误识为立屏。
263|陈煦等扇面合锦屏||馆名|不据馆名定古称。
264|吴伯滔等扇面合装三挖屏||馆名|三挖布局待图。
269|叶氏文敏公手书扇||改装|仅存三十二字。
274|张照唐诗寿屏||改装|六条屏非已证折屏。
279|梁济家藏祖扇屏||改装|失去两条与八扇的关系待核。
283|金农隶书册页屏||改装|条屏非围屏。
305|宫中潇湘八景御屏风||制作|逐扇配置未明。
311|拟上屏的源氏绘扇面||备料|无完工证据。
316|光圆寺京洛月次风俗扇面流屏|6|扇面屏|二十四枚总量。
317|九州国立博物馆潇湘八景屏|8|诗画配装|朝鲜作品，1584为赞年。
322|十二月花鸟与书迹贴屏|12|异形配装|1553年为诗笺署年。
337|蒙特利尔女房三十六歌仙屏|12|修复|原装与修复工序区分。
353|昌德宫源氏物语团扇屏|2|扇画贴屏|入朝途径待考。
355|高山别院扇面散图屏|6|扇面屏|例外扇位置待核。
358|古画写贴交屏风|12|多形贴屏|形状仅按全组记录。
359|伊贺上野文人贴屏||拆移|原贴总数非单扇数。
378|慈照院朝鲜书画小屏||改装|正文图注矛盾。
383|法隆寺献纳佛画写经屏||拆移|部分改轴。
387|京都扇面贴交屏||后集|与制作编对应关系见补证。
401|1456年日本赠朝鲜杂画屏||礼单|杂画不指向工序。
404|1474年装金屏风||礼单|张与双分开。
419|高丽大学百衲八幅屏|8|百衲|三格不自动判实贴。
426|刘淑名下百衲图八曲屏|8|百衲|不与安健荣名下屏共用数据。
427|波士顿百衲图|10|分区|五十二单元含三空白。
436|汉堡百扇图||分区|一幅多扇形，实贴待查。
450|蔡龙臣百衲屏残片||散佚|旧十二幅与残存九件分列。
462|尹用求山水花鸟六幅屏|6|册页配屏|不以平均数复原。
481|静怡轩夹堂插屏||贴画|静怡轩同地未必同物。
483|御制穿杨说围屏|12|分扇|同一篇文字跨扇。
487|乐寿堂七屏||试移|贴回为命令。
490|文竹小插屏二件||贴装|不按七张一屏分配。
493|1401年对明礼单屏三双||礼单|扇百柄分列。
495|1541年对明进献金屏||订制|未证抵达。
500|京都国立博物馆扇面贴交屏风|12|馆图|馆号A甲781，原装年不明。"""
for row in oldobjs.splitlines():
 i,name,n,kind,lim=row.split('|');i=int(i);r=base['records'][i-1];o='B%03d'%i+('b' if i==74 and '团扇' in name else '')
 obj(o,kr if i==317 else r['region'],name,{317:'九州 A30',322:'Met 62.98.2、.3',337:'1978.Ee.1–2',353:'창덕6569',500:'A甲781'}.get(i),r['heading'] if i<=475 and i!=74 else ('晚明，1627年后改册' if i==74 else '见原编'),kind,int(n) if n else None,i,lim)
for i,t,d,note,n in [(1,'斗方尺度令','乾隆八年四月十五','泛令，未记某架数量。',None),(2,'长春仙馆集锦围屏','乾隆十五年五月初七、初八','课件末条省略，勿补作全换完。',None),(3,'秘殿珠林起下斗方之屏','乾隆十八年十二月二十六、二十八','交接数不能转成可见布局。',12)]:
 s='K'+str(i);obj(s,cn,t,None,d,'课件指称',n,s,note)
event('K2',1,'乾隆十五年五月初八','命换','允禧宣纸画十张','拟换屏画','课件转录·指令','K2')
event('K3',1,'乾隆十八年十二月二十六','交屏','十二扇一架','奉旨起下','课件转录·指令','K3')
event('K3',2,'同月二十八','交进','起下字画斗方','八十八张留下','课件转录·回报','K3')
for i,d,act,b,a,conf,s in [
(7,'唐中宗时','装屏','书迹成卷','十二扇屏','古籍转录',7),
(18,'北宋','购贴','所购李成名下画作','屏画','转述',18),(18,'其后','换补','鉴为真迹四帧','拆呈后另购补入','转述',18),
(92,'晚明','装屏','董氏绫书','墨花阁陈设二十余年','追记',92),
(122,'雍正五年二月','改形','扇面形画','腰圆玻璃吊屏二件','呈进转录',122),
(132,'1731至1732','拆屏','屏画','拆下十二扇美人画','档案转引',132),(132,'同组','配杆','已拆屏画','奉旨配杆','指令',132),(132,'现藏','编录','屏组一件','现为轴','馆藏线索',478),
(135,'1738','改用','不宜配股的扇面','玻璃插屏','档案转引',135),
(139,'1741','命画','六十八块玻璃','奉旨画油画','命令', 'C12'),
(140,'1743三月初九','另集锦','花卉围屏','令起画，另糊框','命令',140),(142,'1743三月初九','改画','冷枚字画','命改通景山水','命令',142),
(164,'1764御识','选入册','未录旧画与集古屏风间画','名画荟珍','御识转录',164),
(269,'未详','揭裱','破旧手书扇','裱于屏','族谱转录',269),(269,'后','损坏','屏敝','残字三十二入箧','族谱转录',269),
(274,'未详','剪改','绢本大轴','册页每开四字','著录',274),(274,'后','再装','册页','屏条六幅','著录者自记',274),
(279,'1912年记','裱屏','家传扇','屏','旧录',279),(279,'1912年记','失散','祖扇屏','失去两条','旧录',279),
(283,'时间待考','改装','金农隶书册页','条屏','馆方说明',283),
(305,'1503年五月十七','议尺寸','画图及色纸','议定尺寸','日记',305),(305,'翌日','贴毕','画图及色纸','贴屏','日记',306),
(311,'1526','备贴','源氏绘扇面','拟贴屏','意图',311),
(337,'2021至2024修复','分托','贴装扇画与台纸','分开处理','修复摘要',497),(337,'修复后段','贴回','背景先装','扇面周缘逐一贴回','修复摘要',497),
(359,'未详','取下','五十九件','取下三件','馆方说明',359),
(378,'1985','改装','寺中襖障子','小屏','论文转述',378),
(383,'后','部分解体','佛画贴屏','十二幅挂轴','馆藏说明',383),
(436,'修理时','换序','原排列未定','调整次序','研究转述',436),
(450,'未详','散佚','十二幅屏原有六十画','残件九件','研究转述',450),
(462,'约1920年代及以后','重组','同尺寸册页','六扇','论文摘要',462),
(487,'1775','起下','乐寿堂屏心','拟换安','指令',487),(487,'1778','试配','拟移淳化轩','尺寸不合，令贴回','试配与命令',487),
(490,'1782十月初六','交贴','书二画十二','交贴文竹插屏','转引命令',490),(490,'同月初十','呈览','插屏贴字画','二件呈览','转引回报',490),
(500,'装屏年未明','后集','跨期扇画','一双屏','馆方说明',500)]:
 o='B%03d'%i;seq=c.execute('select count(*)+1 from events where oid=?',(o,)).fetchone()[0];event(o,seq,d,act,b,a,conf,s)
for o,t in [('B074','斗方'),('B074b','团扇')]:
 event(o,1,'晚明','陈设',t+'百叶','凝霞阁屏','汪氏追述',74)
 event(o,2,'1627年闻丧归里以后','改装','霉脱屏画','改装成册，未逐叶配册','汪氏追述',74)
for i,n,mat,t in [(317,2,'书画','画上另贴赞诗'),(322,2,'纸本书画','一幅扇形画与一张裁方诗笺'),(337,6,'扇画','三人各歌与画像两枚'),(353,6,'扇画','每扇各贴六枚团扇'),(355,(2,3),'扇画','一扇二枚，其余三枚'),(358,3,'纸本书画','一扇三图，异形分配另考'),(419,3,'分格','每扇三格'),(426,(5,6),'视觉分区','八曲四十四幅'),(427,(4,6),'视觉分区','空白另计，不作实贴'),(436,(5,None),'扇形图案','五种以上扇形，按种类'),(500,(2,None),'扇画','图示有同扇数幅，未逐扇计数')]:
 lay('B%03d'%i,'一幅' if i==436 else ('图示局部' if i==500 else '扇内'),mat,n,'种' if i==436 else ('书画' if i not in (419,426,427) else '区格'),t,'据长编摘录，含按语',i)
for term,referent,ct,s in [('屏山余曲','册名','汪氏改册题名。',74),('软屏','结构','牵涉折叠构造的来源说。',57),('合锦','装裱法','容纳零星小幅，兼及卷轴。',106),('冰裂碎纹','构图方法','可先编号再分作。',111),('玻璃集锦围屏','物名','六十八块。','C12'),('另集锦','动词','重排命令，完成待查。',140),('集锦用','备料','去向未必是屏。',153),('集锦围屏','物名','斗方用小。','K1'),('集锦围屏','物名','换画。','K2'),('集锦围屏','物名','起下斗方。','K3'),('集古屏风','御识','入册来源之一。',164),('合锦屏','旧称','仅记四方之一。',254),('集锦屏','著录','二轴。',257),('合锦屏','现代馆名','扇面。',263),('合装三挖屏','现代馆名','需图证。',264),('合錦之法','引书','《和漢茶志》引书，证明文本接受。',350),('貼交屏風','馆名','六纸与六曲，不限定一扇多幅。','J04'),('百納圖','馆名','两面合一件。','R02'),('雜畫屛','礼单','未说明装贴。',401)]:put('vocabulary',None,term,referent,ct,k(s))
claim('Q01','存在判断','中国有同一扇上贴多幅独立书画的实例。','不同于证明晚明出现或清代普及。','调王尔烈寿屏图录及修复记录，查原配。',[('C01','支持','中七扇各十八幅纸。'),('C02','形式比较','四联各有多扇画，材料为镶嵌，框晚。'),(74,'证据不足','两架各百叶，不知一扇布局。'),('K3','条件推断','若无重叠散件且均贴该架正背，至少一面有四张。')])
claim('Q02','反例检验','看见扇骨就可以认定旧实用扇被揭下装屏。','全称命题有反例，不能否定其他实用扇来源。','检背纸、夹柄痕或旧扇递藏记录。',[('J06','反例','扇形贴纸上的骨条是画出的。'),(269,'限定','有具体旧扇破损后转屏个案。'),(81,'方法','夹柄痕有鉴别意义，亦有后裁可能。')])
claim('Q03','反例检验','清代异形搭配已完全取代同形小幅。','一件反例能否定完全取代，不能给出比例。','按寿礼、家藏、宫廷再分组。',[('C01','反例','嘉庆寿屏仍采用统一方纸。'),(106,'限定','可配大小不一的画幅不等于必用异形。'),(246,'待证','题名同时列便面斗方，位置不明。')])
claim('Q04','竞争解释','汪氏凝霞阁模仿了输入中国的日式扇画屏。','不同地点的类似作品不能直接连为谱系。','查写明扇画配置的到货记录和汪家接触记录。',[(62,'背景','明廷有日本金屏。'),(495,'限定','金屏与画扇分列。'),(74,'待证','未记仿制来源。'),('J01','类型对照','室町屏存在图赞分贴，不是汪家接触证明。'),(18,'替代解释','中国早有购画贴屏的记述，仍非直接祖型。')])
claim('Q05','状态变迁','既有画屏可以成为后装册页或挂轴的来源。','要证明转装时点，须另找同物连续记录。','核题印、装裱层及早期清单。',[(74,'支持','汪氏自述改册。'),('J07','比较支持','池大雅书画从屏转为轴。'),('C03','状态对照','馆介述围屏画，现状为册。'),('C14','推测','嘉庆改裱年代为推断。'),('C15','待证','幅面短窄不能单独落实原屏。')])
claim('Q06','名物辨析','凡称集锦屏就必是纸绢折立屏。','历史用名跨材料和展示形式。','逐例保留量词及原用字。',[(257,'反例','书画集锦屏二轴。'),('C12','限定','玻璃集锦围屏明确标材质。'),(254,'待证','合锦屏为相近词，不能合并。')])
claim('Q07','计量检验','一扇分为几格就应计作几幅书画。','区格、镜面和绘画须区分。','逐格登记材料与图像。',[('C05','反例','体和殿一扇四格，第三格为镜。'),('C08','反例','题名文字、裙板、画景功能各异。'),(427,'限定','五十二个画面中有三空白。')])
claim('Q08','同物判断','现藏历代贤后图围屏即1737年照样所作炕屏。','保留为候选，未合并。','核边材、尺寸、后续重配和地点。',[('C10','冲突','现物黄花梨，转录成件为紫檀。'),(479,'相容','相似主题与十幅只是匹配条件。')])
claim('Q09','制作组织','一组屏画可按统一计划分交不同作者完成。','不推出每扇多幅，也不推出原始扇位。','对照十图原始排序、题记和裱作。',[('F10','支持','末幅御题有十首分绘说明。'),(154,'支持','十张一起托纸。'),('C14','核对','列作者及组内先后。'),(111,'比较','李渔另述编号分作流程，未指向此组。')])
claim('Q10','材料传播','江户时期已有对李渔装裱文字的接受。','书籍与术语的传播不等同器物或工艺首传。','核《和漢茶志》卷三版叶及所引本。',[(350,'支持','合锦之法指向寓寄。'),(351,'同源互补','装式名与日本俗称并列。'),(106,'文本对照','李渔原文。')])
for s,t,reason in [('C04','N16','画内屏定位'),('C04','K4','课件图对读'),('N16','N15','同开不同幅'),('C14',154,'十轴与裱作'),('C10',479,'配图与转引'),('C02',270,'回查图片'),('C01',217,'修订旧条'),('R02','R03','同物异面'),('C06','C05','白檀心玻璃画屏对照'),('C12',139,'同源复核'),('C13',482,'同源复核'),('J06',81,'实用扇鉴别比较')]:
 put('links',k(s),k(t),reason)
for n,x in enumerate(base['records'],1):
 if x['notes']:put('passages',None,k(n),'v0.1初筛按语',x['notes'])
c.executescript("""
CREATE VIEW v_discovery AS WITH tok AS (SELECT '集锦' t UNION SELECT '集錦' UNION SELECT '合锦' UNION SELECT '合錦' UNION SELECT '起下' UNION SELECT '貼交' UNION SELECT '貼付' UNION SELECT '改装' UNION SELECT '改裝' UNION SELECT '裱屏' UNION SELECT '拆下' UNION SELECT '册页' UNION SELECT '冊頁')
SELECT DISTINCT p.sid AS 待查编号,t AS 命中词,section AS 文本层,substr(passage, max(1,instr(passage,t)-32),105) AS 语境 FROM passages p JOIN tok ON instr(passage,t)>0 WHERE section NOT IN ('按','参见','今译','v0.1初筛按语','出处') AND NOT EXISTS(SELECT 1 FROM objects WHERE basis=p.sid) AND NOT EXISTS(SELECT 1 FROM evidence WHERE sid=p.sid);
CREATE VIEW v_terms AS SELECT term AS 原词,referent AS 性质,context AS 用法,v.sid AS 来源,s.locator AS 定位,s.url AS 链接 FROM vocabulary v JOIN sources s ON v.sid=s.sid;
CREATE VIEW v_projection AS SELECT region,provenance,sid,title,locator,url,status,body FROM sources WHERE provenance NOT IN ('总编','制作编');
""")
c.commit()
def fetch(sql):return c.execute(sql).fetchall()
for sid,body in fetch('select sid,body from sources where url is null'):
 match=re.search(r'\]\((https?://[^)]+)\)',body)
 if match:c.execute("update sources set url=? where sid=?",(match[1],sid))
c.execute("DELETE FROM objects WHERE oid='B387'")
c.execute("UPDATE objects SET caution='总编出处所链ColBase含A甲781，与制作编同馆号。两条合用一个对象。' WHERE oid='B500'")
c.execute("UPDATE events SET sid=? WHERE oid='B500'",(k(387),))
rev(387,500,'两编异号，原以同题待核处理','总编出处链接中A%E7%94%B2781解码为A甲781，和制作编馆号一致。合为B500，原条分别保留。')
c.execute("UPDATE links SET reason='同馆号A甲781，两条同一件' WHERE reason='同馆同题，核藏号'")
c.execute("UPDATE sources SET url=? WHERE sid='C04'",(url['p2'],))
c.execute("UPDATE sources SET body=body WHERE 0")
c.execute("CREATE TABLE source_urls(sid TEXT REFERENCES sources, address TEXT, purpose TEXT,PRIMARY KEY(sid,address))")
for sid,u,body in fetch('SELECT sid,url,body FROM sources'):
 if u: put('source_urls',sid,u,'首选入口')
 for addr in re.findall(r'\]\((https?://[^\s]+?)\)(?=\s|$|；|。|，)',body):
  c.execute("INSERT OR IGNORE INTO source_urls VALUES(?,?,?)",(sid,addr,'原编附链'))
put('source_urls','C02',url['p1'],'画面全图')
put('source_urls','C04',url['p2'].replace('591300&randomCode=16465538493','591301&randomCode=46523500857'),'合开分图，临时图链失效时用N16')
c.executescript("""
CREATE VIEW v_dossier AS
SELECT oid,basis AS sid,'主据' AS role FROM objects
UNION SELECT oid,sid,'位置或分件' FROM units
UNION SELECT oid,sid,'装式或事件' FROM events
UNION SELECT oid,sid,'扇面描述' FROM layouts
UNION SELECT o.oid,r.check_sid,'修订' FROM objects o JOIN revisions r ON o.basis=r.old_sid;
CREATE TABLE research_queue(qid TEXT PRIMARY KEY, priority INTEGER,topic TEXT, sid TEXT REFERENCES sources, task TEXT, success_test TEXT);
""")
for i,(s,t,task,goal) in enumerate([
('K3','清宫原档','按乾隆十八年十二月二十六、二十八日及萨木哈、秘殿珠林、天圆地方检《总汇》同日各作。','记册页与作别，核八十八张是否全在同一架和同层；找纸样或画面分配。'),
('C13','静怡轩差额','核初二交件原影，逐张复算，再查初三至初四有无添交。','能说明差额或明确留存疑问。'),
('N16','画内屏','放大第八开左幅御题并核对跨水桥、亭与背屏。向原画核扇界。','记录每个不受遮挡区的画幅数与不确定区域。'),
('C01','寿屏题款','核1993年图录和修复档，第26、125号及五首诗词。','给出原件号、题款图和原装或补入判断。'),
(246,'便面斗方屏','申请青岛市博物馆全图和背面，识别轴、条、折立。','先确认载体，再核同扇异形。'),
(264,'三挖屏','查湖州市博物馆同名展图及装裱尺寸。','确认三挖指单条、单扇还是整组。'),
('F10','围屏改轴','核1799至1816年延春阁清单、裱作及嘉庆藏印。','找到同组被揭下或配杆的连续记录。'),
(74,'凝霞阁流转','查汪氏册后题跋、携参与易册记载。','未逐叶对应时只登记屏组到册组。'),
('C10','贤后图同物','对读乾隆二年九月初九、十一与闰九月二十九原档。','核实边材更换、制作尺寸与现藏登记号。'),
(495,'对明进献','沿1541年订制和使团礼单反查中方接收文书。','必须出现贴扇或逐扇描述才进入同型输入证据。')],1):
 put('research_queue','T%02d'%i,1 if i<=4 else 2,t,k(s),task,goal)
c.execute('pragma user_version=2')
c.commit()
assert fetch('pragma integrity_check')==[('ok',)] and not fetch('pragma foreign_key_check')
assert fetch('select count(*) from objects')[0][0]==91
assert fetch("select count(distinct group_id),count(distinct catalog_id) from units where oid='JIN'")==[(12,24)]
assert fetch("select count(catalog_id),count(*) from units where oid='FAN10'")==[(7,10)]
assert fetch("select count(*) from units where oid='J02'")==[(36,)]
assert fetch("select count(*) from sources where provenance in ('总编','制作编')")==[(500,)]
assert all(c.execute('select body from sources where sid=?',(r['key'],)).fetchone()[0]==r['source'] for r in base['records'])
assert fetch("select count(*) from sources where url is null and body like '%](http%'")==[(0,)]
print('FINAL',fetch("select region,count(*) from objects group by 1"),fetch('select count(*) from source_urls'),fetch('select count(*) from v_dossier'),fetch("select count(distinct 待查编号) from v_discovery"))
for name in ['v_layouts','v_changes','v_terms','v_cases','v_units','v_sources','v_review','v_matches','v_evidence','v_discovery','v_dossier','v_projection']:fetch('select * from '+name+' limit 3')
c.close()

# 4. 原 v0.2 维护工具，另存为文件供增补测试。
maintenance=r'''"""Python 3.9+ 标准库即可。只做增量插入，绝不覆盖已有数据。"""
from pathlib import Path
import sqlite3,csv,sys,argparse,datetime
root=Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('mode',choices=['导出','检查','试填','追加'])
ap.add_argument('--db',type=Path,default=root/'集锦屏风研究库_v0.2.sqlite')
ap.add_argument('--input',type=Path,default=root/'增补空表')
ap.add_argument('--out',type=Path,default=root/'查阅')
args=ap.parse_args()
if not args.db.is_file():sys.exit('找不到数据库')
cx=sqlite3.connect(args.db);cx.execute('pragma foreign_keys=on')
tables='sources passages source_urls objects units events layouts claims evidence vocabulary revisions links research_queue'.split()
views={'01_新增与补证':'v_projection','02_对象':'v_cases','03_分件与位置':'v_units','04_布局':'v_layouts','05_事件':'v_changes','06_命题与证据':'v_evidence','07_修订':'v_review','08_用语':'v_terms','09_优先待查':'research_queue','10_同材质候选':'v_matches','11_待筛词例':'v_discovery','12_全部来源':'v_sources','13_对象与来源':'v_dossier','14_全部链接':'source_urls'}
def check():
 if cx.execute('pragma integrity_check').fetchone()[0]!='ok' or cx.execute('pragma foreign_key_check').fetchall():raise ValueError('完整性检查失败')
 for x in tables:
  print(x,cx.execute('select count(*) from '+x).fetchone()[0])
def cols(t):return [v[1] for v in cx.execute('pragma table_info('+t+')')]
def write(p,head,rows):
 p.parent.mkdir(exist_ok=True,parents=True)
 with p.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.writer(f);w.writerow(head)
  for row in rows:w.writerow([("'"+v if isinstance(v,str) and v.lstrip().startswith(('=','+','-','@')) else v) for v in row])
if args.mode=='导出':
 for t in tables:
  p=root/'增补空表'/(t+'.csv')
  if not p.exists():write(p,cols(t),[])
 for name,v in views.items():
  rows=cx.execute('select * from '+v)
  write(args.out/(name+'.csv'),[col[0] for col in rows.description],rows)
elif args.mode=='检查':check()
else:
 if not args.input.is_dir():sys.exit('输入目录无效')
 count=0
 if args.mode=='追加':
  target=args.db.with_name(args.db.stem+datetime.datetime.now().strftime('_%Y%m%d_%H%M%S_%f.bak'))
  backup=sqlite3.connect(target);cx.backup(backup);backup.close();print('备份',target)
 try:
  cx.execute('BEGIN IMMEDIATE')
  for name in tables:
   p=args.input/(name+'.csv')
   if not p.exists():continue
   with p.open(encoding='utf-8-sig',newline='') as f:
    rr=csv.reader(f);header=next(rr)
    if header!=cols(name):raise ValueError(str(p)+' 表头不符')
    for n,r in enumerate(rr,2):
     if not any(r):continue
     if len(r)!=len(header):raise ValueError(f'{name} 第{n}行列数有误')
     if name in ('sources','objects','units','claims','research_queue') and not r[0].strip():raise ValueError('缺少主键')
     if name=='sources' and (not r[0].startswith('增/') or r[1] in ['总编','制作编'] or not all(i.strip() for i in [r[1],r[3],r[6],r[7]])):raise ValueError('新增来源要以增/开头，填来源层、题名、核验范围与正文')
     cx.execute('insert into '+name+' values('+','.join('?' for _ in r)+')',[v or None for v in r]);count+=1
     if name=='sources':
      cx.execute("insert into passages(sid,section,passage) values(?,'增补正文',?)",(r[0],r[7]))
      if r[5]:cx.execute("insert into source_urls values(?,?,'首选入口')",(r[0],r[5]))
  check()
  if args.mode=='试填':cx.rollback();print('试填通过，未写入',count)
  else:cx.commit();print('已追加',count)
 except Exception:
  cx.rollback();raise
cx.close()
'''
queries=r'''-- 以 UTF-8 打开。所有查询均只读。
SELECT provenance AS 来源层,COUNT(*) AS 条数 FROM sources GROUP BY provenance;
SELECT * FROM v_layouts WHERE 归属='CN' ORDER BY 对象号;
SELECT * FROM v_changes WHERE 对象号 IN ('FAN10','B074','B074b','B269','B274','B337');
SELECT * FROM v_units WHERE 对象号='JIN' AND 位置='第8开';
SELECT * FROM v_units WHERE 对象号='FAN10' ORDER BY 次序;
SELECT * FROM v_evidence WHERE 关系 IN ('反例','冲突','证据不足');
SELECT * FROM v_review;
SELECT * FROM v_terms WHERE 原词 LIKE '%锦%' OR 原词 LIKE '%錦%';
SELECT * FROM v_matches WHERE 对象甲='WANG' OR 对象乙='WANG';
SELECT * FROM v_discovery WHERE 命中词 IN ('合锦','合錦','改装','改裝');
SELECT * FROM research_queue ORDER BY priority,qid;
-- 查询同一件的所有关联出处
SELECT d.oid,d.role,s.sid,s.title,s.locator,s.url FROM v_dossier d JOIN sources s USING(sid) WHERE d.oid='B500';
-- 搜索正文时分别列出原文、按语等不同层次
SELECT sid,section,passage FROM passages WHERE passage LIKE '%凝霞%' OR passage LIKE '%斗方%';
'''

# 5. 在新目录导出，核对外键和审计口径。所有写入测试均限临时副本。
tool=out/'维护.py'
tool.write_text(maintenance,encoding='utf-8')
audit_sql="""
SELECT count(*) AS 屏例,sum(sid in (select sid from v_dossier)) AS 已关联,
 sum(sid in (select sid from evidence)) AS 已引据 FROM screening WHERE label='屏例';
SELECT count(*),count(distinct sid) FROM evidence;
SELECT count(distinct sid) FROM v_dossier;
SELECT oid,count(*) FROM units GROUP BY oid;
SELECT count(distinct oid),count(distinct case when oid in (select oid from events) then oid end) FROM layouts;
SELECT count(distinct oid) FROM events;
SELECT count(*),count(distinct 待查编号) FROM v_discovery;
SELECT section,count(*) FROM passages GROUP BY section ORDER BY count(*) DESC;
SELECT * FROM evidence WHERE cid='Q08';
SELECT * FROM v_matches WHERE 对象甲='WANG' OR 对象乙='WANG';
"""
(out/'复核.sql').write_text(audit_sql+queries,encoding='utf-8')
cx=sqlite3.connect(db)
cx.row_factory=sqlite3.Row
cx.executescript(audit_sql+queries)
tables=[x[0] for x in cx.execute("select name from sqlite_master where type='table'")]
snapshot={t:[dict(row) for row in cx.execute('select * from '+t)] for t in tables}
(out/'全库.json').write_text(json.dumps(snapshot,ensure_ascii=False,indent=2),encoding='utf-8')
(out/'schema.sql').write_text('PRAGMA foreign_keys=ON;\n'+';\n'.join(x[0] for x in cx.execute('select sql from sqlite_master where sql is not null'))+';\n',encoding='utf-8')
print("Final tables:",{name:len(rows) for name,rows in snapshot.items()})
cx.close()
def run(mode,dbfile,folder):
 return subprocess.run([sys.executable,'-X','utf8',str(tool),mode,'--db',str(dbfile),'--input',str(folder)],capture_output=True,encoding='utf-8')
run('导出',db,out).check_returncode()
with tempfile.TemporaryDirectory() as td:
 tmp=Path(td)
 sample=tmp/'sample.sqlite'
 sample.write_bytes(db.read_bytes())
 def sample_csv(name,record):
  p=tmp/(name+'.csv')
  p.write_bytes((out/'增补空表'/p.name).read_bytes())
  with p.open('a',encoding='utf-8',newline='') as f:csv.writer(f).writerow(record)
 sample_csv('sources',['增/TEST','校验','CN','测试','','','试填','样本'])
 for m,n,ok in [('试填',564,True),('追加',565,True),('追加',565,False)]:
  result=run(m,sample,tmp)
  assert (result.returncode==0)==ok,result.stderr
  check=sqlite3.connect(sample)
  assert check.execute('select count(*) from sources').fetchone()[0]==n
  check.close()
 (tmp/'sources.csv').unlink()
 sample_csv('layouts',['','WANG','测试','纸本书画',-2,-1,'书画','测试','测试','C01'])
 r=run('试填',sample,tmp)
 print('Negative count accepted by v0.2 dry run (known defect):',r.returncode==0)
 if r.returncode: print(r.stderr)
print('Verified clean snapshot in',out)
