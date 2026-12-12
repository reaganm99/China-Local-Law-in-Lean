import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文
第十三条　在乡村申请住宅建设用地的，有下列情形之一的，不予审批：
（一）出租、出卖、赠与他人或者以其他形式非法转让宅基地及其地上建筑物，或者将住房改作他用，再申请宅基地建房的；
（二）以现有家庭成员不具备分户条件的；
（三）不符合乡镇国土空间规划和村庄规划的；
（四）现有宅基地面积能够满足分户需要，要求新增建房用地的；
（五）申请人属于政府集中供养的孤寡老人、五保户的；
（六）申请建房户有违法用地、违法建筑未处理结案的；
（七）申请建房用地存在权属争议的；
（八）申请建房用地已列入规划改造、征迁范围的；
（九）其他不符合申请建房条件的。
任一情形 · 「在乡村申请住宅建设用地的，有下列情形之一的，不予审批：」
-/
def check_60a7b5b6846c_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_60a7b5b6846c_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_60a7b5b6846c_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_60a7b5b6846c_13, and_assoc]
example : (check_60a7b5b6846c_13 false false false false false false false false false, check_60a7b5b6846c_13 false false false false false false false false true, check_60a7b5b6846c_13 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文
第二十四条　违反本条例规定，有下列情形之一的，对主要责任人和直接责任人给予处分，构成犯罪的，依法追究刑事责任：
（一）未依法组织编制乡镇、村庄规划的，或者未按法定程序编制、审批、修改乡镇、村庄规划，影响乡村建房审批的；
（二）未依法办理农用地转用审批，及时调整土地承包经营权，导致规划难以实施，影响乡村建房审批的；
（三）对符合法定条件的申请人未在法定期限内核发乡村建设规划许可证的；
（四）未履行规划实施监督职责，造成违规建设的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，有下列情形之一的，对主要责任人和直接责任人给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_60a7b5b6846c_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60a7b5b6846c_24 (x1 x2 x3 x4 x5 : Bool) :
    check_60a7b5b6846c_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60a7b5b6846c_24, and_assoc]
example : (check_60a7b5b6846c_24 false false false false false, check_60a7b5b6846c_24 false false false false true, check_60a7b5b6846c_24 true false false false false) =
    (false, true, true) := by decide

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文
第二十九条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_60a7b5b6846c_29 := reached 20200301
theorem rule_60a7b5b6846c_29 (d : Nat) (h : check_60a7b5b6846c_29 d) (later : Nat) (le : d ≤ later) :
    check_60a7b5b6846c_29 later := reached_later h le
example : ¬ check_60a7b5b6846c_29 20200229 ∧ check_60a7b5b6846c_29 20200301 := by
  unfold check_60a7b5b6846c_29 reached
  decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文
第四十一条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由常务委员会发布公告予以公布，并在永州人大网和永州日报上刊载公告和法规全文。公告中应当注明制定、批准该地方性法规的机关和时间。
地方性法规公布后，应当在市人民代表大会常务委员会公报上全文刊登。在公报上刊登的地方性法规文本为标准文本。
日数余量 · 「三十日内」
-/
def check_bb2df585d2b3_41 := remaining .day 30
theorem rule_bb2df585d2b3_41 (used : Nat) :
    (∃ r : Int, check_bb2df585d2b3_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bb2df585d2b3_41 .day 29, check_bb2df585d2b3_41 .day 30, check_bb2df585d2b3_41 .day 31, check_bb2df585d2b3_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文
第七条　禁止下列行为：
（一）擅自以网捕、诱捕、投毒、强光、仿声、捣毁巢穴、掏蛋、火攻、烟熏以及使用猎套、猎夹、地枪、排铳、弹弓等方式猎捕候鸟；
（二）擅自出售、购买、利用、运输、携带、寄递候鸟及其制品；
（三）生产、经营使用候鸟及其制品制作的食品；
（四）食用候鸟及其制品；
（五）为违法出售、购买、利用候鸟及其制品或者禁止使用的猎捕工具发布广告、提供交易平台和交易服务；
（六）恶意驱赶候鸟或者其他严重干扰候鸟正常迁飞、栖息的行为；
（七）破坏候鸟栖息地以及盗窃、毁损、擅自占用、移动候鸟保护设备设施；
（八）法律法规规定的其他破坏候鸟资源的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_916ea3522b27_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_916ea3522b27_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_916ea3522b27_7 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_916ea3522b27_7, and_assoc]
example : (check_916ea3522b27_7 false false false false false false false false, check_916ea3522b27_7 false false false false false false false true, check_916ea3522b27_7 true false false false false false false false) =
    (false, true, true) := by decide

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文
第十一条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_916ea3522b27_11 := reached 20250101
theorem rule_916ea3522b27_11 (d : Nat) (h : check_916ea3522b27_11 d) (later : Nat) (le : d ≤ later) :
    check_916ea3522b27_11 later := reached_later h le
example : ¬ check_916ea3522b27_11 20241231 ∧ check_916ea3522b27_11 20250101 := by
  unfold check_916ea3522b27_11 reached
  decide

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第十八条　在公园和广场内禁止下列行为：
（一）在建（构）筑物、自然景物及各类设施上攀爬、钉拴、刻划、涂写、吊挂、晾晒，擅自张贴、悬挂、散发各类宣传品，擅自设置户外商业性广告设施等破坏景观或者影响环境的行为；
（二）翻越围墙、栏杆、绿篱，随地吐痰、便溺等不文明行为；
（三）燃放烟花爆竹、燃放孔明灯、焚烧冥纸冥币等行为；
（四）在非指定区域内垂钓、游泳、轮滑、踢球、烧烤等行为；
（五）损毁草坪、花卉、树木等植被，恐吓、捕捉和伤害动物，移动、毁坏公园和广场内各类设施、设备等损坏财物的行为；
（六）其他违反法律、法规和社会公序良俗的行为。
禁止行为 · 「在公园和广场内禁止下列行为：」
-/
def check_d0707bcd21d7_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d0707bcd21d7_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d0707bcd21d7_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d0707bcd21d7_18, and_assoc]
example : (check_d0707bcd21d7_18 false false false false false false, check_d0707bcd21d7_18 false false false false false true, check_d0707bcd21d7_18 true false false false false false) =
    (false, true, true) := by decide

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第二十条　违反本条例第十一条第一款、第二款规定的，由城市管理主管部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_d0707bcd21d7_20 := inBand 20000 100000
theorem rule_d0707bcd21d7_20 (fen : Nat) :
    check_d0707bcd21d7_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d0707bcd21d7_20 19999, check_d0707bcd21d7_20 20000, check_d0707bcd21d7_20 100000, check_d0707bcd21d7_20 100001) =
    (false, true, true, false) := by decide

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第二十一条　违反本条例第十二条规定的，由城市管理主管部门责令限期改正，并处二千元以上一万元以下罚款；造成损坏、不能恢复原状的，依法承担赔偿责任。未经公安机关安全许可或者擅自变更许可内容的大型群众性活动，由公安机关依照有关法律法规处罚。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d0707bcd21d7_21 := inBand 200000 1000000
theorem rule_d0707bcd21d7_21 (fen : Nat) :
    check_d0707bcd21d7_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d0707bcd21d7_21 199999, check_d0707bcd21d7_21 200000, check_d0707bcd21d7_21 1000000, check_d0707bcd21d7_21 1000001) =
    (false, true, true, false) := by decide

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第二十二条　违反本条例第十三条规定的，超出经营范围或指定地点经营，不遵守公园和广场管理规定的，由城市管理主管部门给予警告，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d0707bcd21d7_22 := inBand 20000 100000
theorem rule_d0707bcd21d7_22 (fen : Nat) :
    check_d0707bcd21d7_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d0707bcd21d7_22 19999, check_d0707bcd21d7_22 20000, check_d0707bcd21d7_22 100000, check_d0707bcd21d7_22 100001) =
    (false, true, true, false) := by decide

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第二十五条　违反本条例第十八条规定的，由城市管理主管部门给予警告，责令改正；拒不改正的，可以并处五十元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d0707bcd21d7_25 := inBand 5000 20000
theorem rule_d0707bcd21d7_25 (fen : Nat) :
    check_d0707bcd21d7_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d0707bcd21d7_25 4999, check_d0707bcd21d7_25 5000, check_d0707bcd21d7_25 20000, check_d0707bcd21d7_25 20001) =
    (false, true, true, false) := by decide

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第二十七条　公园和广场管理机构未履行本条例规定的职责，有下列行为之一的，由园林行政主管部门责令改正，并对直接负责的主管人员和其他直接责任人员依法追究相关责任：
（一）违反规定在公园和广场范围内进行建设的；
（二）违反规定在公园和广场范围内开设商业服务项目的；
（三）公园和广场管理达不到相关标准和要求的；
（四）擅自改变公园和广场的功能，擅自进行经营性开发的；
（五）将公园和广场的亭、台、楼、阁等园林建筑以租赁、承包、买断等形式转交营利性组织、个人经营，或者利用“园中园”等形式开展变相经营活动的；
（六）其他违法、失职行为。
任一情形 · 「公园和广场管理机构未履行本条例规定的职责，有下列行为之一的，由园林行政主管部门责令改正，并对直接负责的主管人员和其他直接责任人员依法追究相关责任：」
-/
def check_d0707bcd21d7_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d0707bcd21d7_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d0707bcd21d7_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d0707bcd21d7_27, and_assoc]
example : (check_d0707bcd21d7_27 false false false false false false, check_d0707bcd21d7_27 false false false false false true, check_d0707bcd21d7_27 true false false false false false) =
    (false, true, true) := by decide

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文
第三十六条　本条例自2019年4月1日起施行。
施行日 · 「本条例自2019年4月1日起施行。」
-/
def check_a45f5beba1f6_36 := reached 20190401
theorem rule_a45f5beba1f6_36 (d : Nat) (h : check_a45f5beba1f6_36 d) (later : Nat) (le : d ≤ later) :
    check_a45f5beba1f6_36 later := reached_later h le
example : ¬ check_a45f5beba1f6_36 20190331 ∧ check_a45f5beba1f6_36 20190401 := by
  unfold check_a45f5beba1f6_36 reached
  decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第八条　古树名木实行养护责任制。古树名木行政主管部门应当按属地原则确定古树名木的养护责任单位或者个人（以下统称养护责任人）：
1.  机关、团体、学校、企事业单位、宗教活动场所等用地范围内的古树名木，由所在单位负责养护；
2.  机场、铁路、公路、江河堤坝、水库湖渠、自然保护地等用地范围内的古树名木，由管理机构负责养护；
（三）城市公园、广场、道路、街巷、公共绿地等用地范围内的古树名木，有管理机构的，由管理机构负责养护，没有管理机构的，由园林绿化行政主管部门负责养护；
（四）城镇居民私人庭院内个人所有的古树名木和城镇居住区内的古树名木，由所有权人负责养护；
（五）乡镇街道、绿地、广场以及其他公共设施用地范围内的古树名木，由乡镇人民政府负责养护；
（六）农村承包地、宅基地上的古树名木，由承包人或者宅基地使用权人负责养护；农村居民房前屋后个人所有的古树名木，由所有权人负责养护；其他农村集体所有土地范围内的古树名木，由村民委员会负责养护；
（七）被认养的古树名木，认养期间由认养单位或者认养人负责养护；
（八）建设项目范围内的古树名木，建设期间由建设单位负责养护。
前款规定范围以外的古树名木，养护责任人由古树名木行政主管部门查明具体情况，报县级以上人民政府确定。
有关单位和个人对确定的养护责任人有异议的，可以向古树名木行政主管部门申请复核。古树名木行政主管部门自收到申请之日起十个工作日内作出决定。
工作日数余量 · 「自收到申请之日起十个工作日内」
-/
def check_73df2149e8f0_8 := remaining .workday 10
theorem rule_73df2149e8f0_8 (used : Nat) :
    (∃ r : Int, check_73df2149e8f0_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_73df2149e8f0_8 .workday 9, check_73df2149e8f0_8 .workday 10, check_73df2149e8f0_8 .workday 11, check_73df2149e8f0_8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第十条　古树名木行政主管部门应当根据古树名木的保护需要，制定养护技术规范和养护方案，无偿向养护责任人提供必要的养护知识培训和养护技术指导。
养护责任人应当按照有关技术规范和方案做好松土、浇水、施肥等日常养护工作，防止人为损害古树名木。发现古树名木发生病虫害或者遭受损害，出现明显衰弱、濒危或者死亡等异常状况的，应当及时报告古树名木行政主管部门。
负有管辖职责的古树名木行政主管部门在接到报告之后十个工作日内，应当组织专家和技术人员开展现场勘验、调查，查明原因和责任，对受损的古树名木积极采取抢救、治理、复壮等措施。
工作日数余量 · 「十个工作日内」
-/
def check_73df2149e8f0_10 := remaining .workday 10
theorem rule_73df2149e8f0_10 (used : Nat) :
    (∃ r : Int, check_73df2149e8f0_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_73df2149e8f0_10 .workday 9, check_73df2149e8f0_10 .workday 10, check_73df2149e8f0_10 .workday 11, check_73df2149e8f0_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第十八条　违反本条例第十二条第三款规定，擅自移动或者损毁古树名木保护牌、保护设施的，由古树名木行政主管部门或者其他有关部门责令停止违法行为、限期恢复原状；拒不恢复原状的，可以处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_73df2149e8f0_18 := inBand 20000 100000
theorem rule_73df2149e8f0_18 (fen : Nat) :
    check_73df2149e8f0_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_73df2149e8f0_18 19999, check_73df2149e8f0_18 20000, check_73df2149e8f0_18 100000, check_73df2149e8f0_18 100001) =
    (false, true, true, false) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第二十一条　违反本条例第十七条第二项至第七项规定的，由古树名木行政主管部门或者其他有关部门责令停止侵害、恢复原状或者采取补救措施，拒不改正的处五百元以上三千元以下罚款；造成古树名木损伤的，处古树名木损失额一倍以上三倍以下的罚款；造成古树名木死亡的，处古树名木价值三倍以上五倍以下的罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_73df2149e8f0_21 := inBand 50000 300000
theorem rule_73df2149e8f0_21 (fen : Nat) :
    check_73df2149e8f0_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_73df2149e8f0_21 49999, check_73df2149e8f0_21 50000, check_73df2149e8f0_21 300000, check_73df2149e8f0_21 300001) =
    (false, true, true, false) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第二十五条　古树名木行政主管部门及其他有关部门工作人员，违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定认定古树名木的；
（二）未依法履行古树名木保护与监督管理职责的；
（三）违法批准移植古树名木的；
（四）其他滥用职权、徇私舞弊、玩忽职守行为。
任一情形 · 「古树名木行政主管部门及其他有关部门工作人员，违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_73df2149e8f0_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_73df2149e8f0_25 (x1 x2 x3 x4 : Bool) :
    check_73df2149e8f0_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_73df2149e8f0_25, and_assoc]
example : (check_73df2149e8f0_25 false false false false, check_73df2149e8f0_25 false false false true, check_73df2149e8f0_25 true false false false) =
    (false, true, true) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第二十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_73df2149e8f0_28 := reached 20210101
theorem rule_73df2149e8f0_28 (d : Nat) (h : check_73df2149e8f0_28 d) (later : Nat) (le : d ≤ later) :
    check_73df2149e8f0_28 later := reached_later h le
example : ¬ check_73df2149e8f0_28 20201231 ∧ check_73df2149e8f0_28 20210101 := by
  unfold check_73df2149e8f0_28 reached
  decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文
第十条　开办农贸市场，应当具备下列条件：
（一）符合国土空间规划、农贸市场专项规划和农贸市场建设标准；
（二）具有与农贸市场规模相适应的固定场地、设施、管理机构、专职管理人员和卫生保洁人员；
（三）设立农产品检测室，配备检测设备和具有相应资质的检测人员；
（四）法律、法规规定的其他条件。
全部条件 · 「开办农贸市场，应当具备下列条件：」
-/
def check_24c5a6cae68f_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_24c5a6cae68f_10 (x1 x2 x3 x4 : Bool) :
    check_24c5a6cae68f_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_24c5a6cae68f_10, and_assoc]
example : (check_24c5a6cae68f_10 true true true true, check_24c5a6cae68f_10 true true true false, check_24c5a6cae68f_10 false true true true) =
    (true, false, false) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文
第二十六条　农贸市场开办者违反本条例第十三条其他规定，依照下列规定处理：
（一）未为销售直接入口食品、熟食制品的经营者配备防尘、防蝇、防鼠、防虫设施设备的，由市场监督管理部门责令限期改正，逾期不改正的，处五百元以上二千元以下罚款；
（二）未设置符合要求的电子公平秤的，由市场监督管理部门责令限期改正，并处一千元以下罚款；
（三）未落实市容环境卫生责任人有关规定的，由城市管理部门责令限期改正；逾期不改正的，给予警告，可以处五百元以上二千元以下罚款；
（四）未设置符合标准的垃圾分类收集容器的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上三千元以下罚款；
（五）未配备安全、有效的预防控制蚊、蝇、蟑螂、鼠和其他病媒生物的设施设备的，由卫生健康部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_24c5a6cae68f_26 := inBand 50000 300000
theorem rule_24c5a6cae68f_26 (fen : Nat) :
    check_24c5a6cae68f_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_24c5a6cae68f_26 49999, check_24c5a6cae68f_26 50000, check_24c5a6cae68f_26 300000, check_24c5a6cae68f_26 300001) =
    (false, true, true, false) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文
第二十七条　场内经营者违反本条例第十四条规定，经农贸市场管理人员劝阻无效的，由相关管理部门责令限期改正；逾期不改正的，依照下列规定处理：
（一）不在指定的地点或者区域从事经营活动的，由市场监督管理部门处一百元以上三百元以下罚款；
（二）乱泼污水、乱倒垃圾的，由城市管理部门处警告或者五十元以上二百元以下罚款；
（三）使用未经检定合格的计量器具或者故意违规使用计量器具，造成消费者损失的，由市场监督管理部门责令赔偿损失，没收计量器具和违法所得，处五百元以上二千元以下罚款；
（四）在市场内违规占道、扩摊、搭建或者擅自流动经营的，由市场监督管理部门处一千元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_24c5a6cae68f_27 := inBand 10000 30000
theorem rule_24c5a6cae68f_27 (fen : Nat) :
    check_24c5a6cae68f_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_24c5a6cae68f_27 9999, check_24c5a6cae68f_27 10000, check_24c5a6cae68f_27 30000, check_24c5a6cae68f_27 30001) =
    (false, true, true, false) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第二十四条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、槟榔渣、口香糖、包装袋、饮料罐等废弃物；
（三）乱倒垃圾、污水、粪便，乱扔动物尸体；
（四）向建（构）筑物外或者车窗外抛掷杂物、废弃物；
（五）抛撒、焚烧冥纸；
（六）焚烧树叶、木柴、垃圾等；
（七）向城市河流、湖泊、水塘等公共水域内倾倒废弃物和垃圾等污染物；
（八）其他影响公共场所环境卫生的行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_4d364b380e72_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4d364b380e72_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4d364b380e72_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4d364b380e72_24, and_assoc]
example : (check_4d364b380e72_24 false false false false false false false false, check_4d364b380e72_24 false false false false false false false true, check_4d364b380e72_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第三十五条　有下列情形之一的，由城市管理部门责令改正，并按以下规定处罚：
（一）违反本条例第十一条第一款规定，责任人不履行保洁责任，拒不改正的，给予警告，对个人可以处五十元以上二百元以下罚款，对单位可以处五百元以上二千元以下罚款；
（二）违反本条例第十七条第二款规定，拒不改正的，处一百元以上五百元以下罚款；
（三）违反本条例第十八条第一款的规定，占用小区出入通道停放车辆影响城市市容的，可以处警告或者一百元罚款；
（四）违反本条例第二十七条第四款规定，未按照规定的运输路线、时间、地点运输建筑垃圾的，处二千元以上一万元以下罚款。
任一情形 · 「有下列情形之一的，由城市管理部门责令改正，并按以下规定处罚：」
-/
def check_4d364b380e72_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4d364b380e72_35 (x1 x2 x3 x4 : Bool) :
    check_4d364b380e72_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4d364b380e72_35, and_assoc]
example : (check_4d364b380e72_35 false false false false, check_4d364b380e72_35 false false false true, check_4d364b380e72_35 true false false false) =
    (false, true, true) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第三十六条　有下列情形之一的，由城市管理部门责令限期改正；逾期拒不改正的，按以下规定处罚：
（一）违反本条例第十二条第二款规定，设置不符合城市容貌标准的设施，可以处二百元以上一千元以下罚款；
（二）违反本条例第十二条第三款规定的，可以处警告或者五十元以上二百元以下罚款；
（三）违反本条例第十三条第二款规定的，可以处警告或者一千元以上五千元以下罚款；
（四）违反本条例第十五条第一款规定，维护管理单位未按照规定更换、补缺、正位的，可以处二千元以上一万元以下罚款；造成损失的，应当依法承担赔偿责任；
（五）违反本条例第十九条第二款规定，对污浊、腐蚀、陈旧、破损等户外广告未及时刷新、维修、更换或者拆除的，处二百元以上一千元以下罚款；
（六）违反本条例第二十条第一款规定，设置架空管线不符合城乡规划要求和城市容貌标准，擅自新建架空管线设施，处二千元以上一万元以下罚款；
（七）违反本条例第三十三条第一款规定的，可以处二百元以上一千元以下罚款；
（八）违反本条例第三十三条第二款规定的，可以处五千元以上二万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4d364b380e72_36 := inBand 5000 20000
theorem rule_4d364b380e72_36 (fen : Nat) :
    check_4d364b380e72_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4d364b380e72_36 4999, check_4d364b380e72_36 5000, check_4d364b380e72_36 20000, check_4d364b380e72_36 20001) =
    (false, true, true, false) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第三十八条　违反本条例第二十一条第二款、第三款规定的，除责令纠正其违法行为、采取补救措施外，可以并处警告或者二百元以上一千元以下罚款；造成损坏、不能恢复原状的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_4d364b380e72_38 := inBand 20000 100000
theorem rule_4d364b380e72_38 (fen : Nat) :
    check_4d364b380e72_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4d364b380e72_38 19999, check_4d364b380e72_38 20000, check_4d364b380e72_38 100000, check_4d364b380e72_38 100001) =
    (false, true, true, false) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第三十九条　违反本条例第二十四条第一项、第五项规定及第三十二条第二款规定的，除责令纠正其违法行为、采取补救措施外，可以并处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4d364b380e72_39 := inBand 5000 20000
theorem rule_4d364b380e72_39 (fen : Nat) :
    check_4d364b380e72_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4d364b380e72_39 4999, check_4d364b380e72_39 5000, check_4d364b380e72_39 20000, check_4d364b380e72_39 20001) =
    (false, true, true, false) := by decide

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文
第七条　除遵守法律法规相关规定外，摩崖石刻保护范围内禁止下列行为：
（一）损毁、移动、破坏视频监控、管线、保护标志等摩崖石刻保护设备、设施；
（二）倾倒、堆放、焚烧垃圾；
（三）燃放烟花爆竹、焚烧香烛纸钱；
（四）从事烧烤、野炊、露营等活动；
（五）乱拉、乱搭电线电缆；
（六）其他危害摩崖石刻安全或者环境的行为。
禁止行为 · 「除遵守法律法规相关规定外，摩崖石刻保护范围内禁止下列行为：」
-/
def check_3ba2dc92127c_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3ba2dc92127c_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3ba2dc92127c_7 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3ba2dc92127c_7, and_assoc]
example : (check_3ba2dc92127c_7 false false false false false false, check_3ba2dc92127c_7 false false false false false true, check_3ba2dc92127c_7 true false false false false false) =
    (false, true, true) := by decide

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文
第十一条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_3ba2dc92127c_11 := reached 20240701
theorem rule_3ba2dc92127c_11 (d : Nat) (h : check_3ba2dc92127c_11 d) (later : Nat) (le : d ≤ later) :
    check_3ba2dc92127c_11 later := reached_later h le
example : ¬ check_3ba2dc92127c_11 20240630 ∧ check_3ba2dc92127c_11 20240701 := by
  unfold check_3ba2dc92127c_11 reached
  decide

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文
第三十六条　违反本条例第二十二条第九项的规定，在禁止吸烟场所（区域）吸烟（含电子烟）的，由市、县(市、区)人民政府确定的行政执法主管部门责令改正;拒不改正的，处五十元罚款；情节严重的或者再次违反规定的，处一百元以上二百元以下罚款。
违反本条例第三十二条第四款的规定，禁止吸烟场所（区域）的经营者、管理者未设置明显的禁止吸烟标识、标牌，未对吸烟者予以劝阻的，由市、县(市、区)人民政府确定的行政执法主管部门责令改正;拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_3ac8cd2d41a5_36 := inBand 10000 20000
theorem rule_3ac8cd2d41a5_36 (fen : Nat) :
    check_3ac8cd2d41a5_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3ac8cd2d41a5_36 9999, check_3ac8cd2d41a5_36 10000, check_3ac8cd2d41a5_36 20000, check_3ac8cd2d41a5_36 20001) =
    (false, true, true, false) := by decide

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文
第三十七条　违反本条例第二十二条第十项的规定，携带犬只出户时，未按规定佩戴犬牌并采取系犬绳、戴嘴套等安全措施的，由公安机关责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第二十二条第十项的规定，不即时清理犬只在公共区域排泄的粪便的，由城市管理行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3ac8cd2d41a5_37 := inBand 20000 50000
theorem rule_3ac8cd2d41a5_37 (fen : Nat) :
    check_3ac8cd2d41a5_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3ac8cd2d41a5_37 19999, check_3ac8cd2d41a5_37 20000, check_3ac8cd2d41a5_37 50000, check_3ac8cd2d41a5_37 50001) =
    (false, true, true, false) := by decide

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文
第四十二条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_3ac8cd2d41a5_42 := reached 20221201
theorem rule_3ac8cd2d41a5_42 (d : Nat) (h : check_3ac8cd2d41a5_42 d) (later : Nat) (le : d ≤ later) :
    check_3ac8cd2d41a5_42 later := reached_later h le
example : ¬ check_3ac8cd2d41a5_42 20221130 ∧ check_3ac8cd2d41a5_42 20221201 := by
  unfold check_3ac8cd2d41a5_42 reached
  decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第二十八条　单位和个人违反本条例第十六条第一款规定，不按照规定分类投放生活垃圾的，由城市管理和综合执法部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_e5618af11904_28 := inBand 5000000 50000000
theorem rule_e5618af11904_28 (fen : Nat) :
    check_e5618af11904_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e5618af11904_28 4999999, check_e5618af11904_28 5000000, check_e5618af11904_28 50000000, check_e5618af11904_28 50000001) =
    (false, true, true, false) := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第二十九条　生活垃圾收集、运输单位有下列行为之一的，由城市管理和综合执法部门责令改正，处五千元以上二万元以下罚款：
（一）违反本条例第十七条规定，未按照规定时间收集、运输生活垃圾的；
（二）违反本条例第十八条第一项、第三项、第四项规定，未使用生活垃圾分类运输专用车辆，或者未实行密闭运输、未实施车载在线监管的。
任一情形 · 「生活垃圾收集、运输单位有下列行为之一的，由城市管理和综合执法部门责令改正，处五千元以上二万元以下罚款：」
-/
def check_e5618af11904_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e5618af11904_29 (x1 x2 : Bool) :
    check_e5618af11904_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e5618af11904_29]
example : (check_e5618af11904_29 false false, check_e5618af11904_29 false true, check_e5618af11904_29 true false) =
    (false, true, true) := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第三十条　违反本条例第二十一条第二项规定，生活垃圾处理单位不执行有关规定、行业规范和技术标准，未及时处理生活垃圾的，由城市管理和综合执法部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e5618af11904_30 := inBand 500000 2000000
theorem rule_e5618af11904_30 (fen : Nat) :
    check_e5618af11904_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e5618af11904_30 499999, check_e5618af11904_30 500000, check_e5618af11904_30 2000000, check_e5618af11904_30 2000001) =
    (false, true, true, false) := by decide

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文
第十四条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_eac6d953b157_14 := reached 20251201
theorem rule_eac6d953b157_14 (d : Nat) (h : check_eac6d953b157_14 d) (later : Nat) (le : d ≤ later) :
    check_eac6d953b157_14 later := reached_later h le
example : ¬ check_eac6d953b157_14 20251130 ∧ check_eac6d953b157_14 20251201 := by
  unfold check_eac6d953b157_14 reached
  decide

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文
第八条　网格员负责网格内网格化服务管理事项有关基础数据、动态信息的采集上报，办理其职责权限范围内的网格化服务管理事项。
网格员不得有下列行为：
（一）泄露国家秘密、工作秘密、商业秘密、个人隐私、个人信息；
（二）利用工作之便为自己或者他人谋取不正当利益；
（三）在工作中弄虚作假、推诿塞责；
（四）其他违反法律法规及有关网格化服务管理规定的行为。
禁止行为 · 「网格员不得有下列行为：」
-/
def check_1fbc785466e6_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1fbc785466e6_8 (x1 x2 x3 x4 : Bool) :
    check_1fbc785466e6_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1fbc785466e6_8, and_assoc]
example : (check_1fbc785466e6_8 false false false false, check_1fbc785466e6_8 false false false true, check_1fbc785466e6_8 true false false false) =
    (false, true, true) := by decide

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文
第十四条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_1fbc785466e6_14 := reached 20240301
theorem rule_1fbc785466e6_14 (d : Nat) (h : check_1fbc785466e6_14 d) (later : Nat) (le : d ≤ later) :
    check_1fbc785466e6_14 later := reached_later h le
example : ¬ check_1fbc785466e6_14 20240229 ∧ check_1fbc785466e6_14 20240301 := by
  unfold check_1fbc785466e6_14 reached
  decide

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文
第九条　在保护区域内，除执行法律法规有关规定外，禁止下列行为：
（一）擅自挖山、采石、采矿、取土、开垦林地；
（二）擅自采砂、填埋水体；
（三）擅自筑坝围堤；
（四）投肥养鱼；
（五）直接排放、倾倒未经无害化处理的畜禽养殖粪污；
（六）其他破坏水环境生态平衡的活动以及破坏水源涵养林、护岸林等与水源保护相关植被的活动。
禁止行为 · 「在保护区域内，除执行法律法规有关规定外，禁止下列行为：」
-/
def check_0c2142efe1a9_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0c2142efe1a9_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0c2142efe1a9_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0c2142efe1a9_9, and_assoc]
example : (check_0c2142efe1a9_9 false false false false false false, check_0c2142efe1a9_9 false false false false false true, check_0c2142efe1a9_9 true false false false false false) =
    (false, true, true) := by decide

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文
第十二条　违反本规定第九条第四项规定，在饮用水水源涵养区和乡镇、村饮用水水源保护范围内投肥养鱼的，责令改正，对单位处二万元以上五万元以下的罚款，对个人处一千元以上五千元以下的罚款。
违反本规定第九条第五项规定，在饮用水水源涵养区内直接排放、倾倒未经无害化处理的畜禽养殖粪污的，责令停止违法行为，限期采取治理措施，消除污染，处二千元以上一万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_0c2142efe1a9_12 := inBand 2000000 5000000
theorem rule_0c2142efe1a9_12 (fen : Nat) :
    check_0c2142efe1a9_12 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0c2142efe1a9_12 1999999, check_0c2142efe1a9_12 2000000, check_0c2142efe1a9_12 5000000, check_0c2142efe1a9_12 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
