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

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文
第四十八条　地方性法规经自治区人民代表大会常务委员会批准之日起七日内，由市人民代表大会常务委员会发布公告予以公布，并在《巴彦淖尔市人民代表大会常务委员会公报》和《巴彦淖尔日报》以及巴彦淖尔人大网上以规范汉字、蒙古文两种文字公布。
在《巴彦淖尔市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
日数余量 · 「自治区人民代表大会常务委员会批准之日起七日内」
-/
def check_d40e41838301_48 := remaining .day 7
theorem rule_d40e41838301_48 (used : Nat) :
    (∃ r : Int, check_d40e41838301_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d40e41838301_48 .day 6, check_d40e41838301_48 .day 7, check_d40e41838301_48 .day 8, check_d40e41838301_48 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文
第三十六条　违反本条例第八条规定，农药经营者未建立农药采购、销售和包装废弃物回收可追溯电子台账的，由市、旗县区人民政府农牧主管部门责令改正；拒不改正或者情节严重的，处2000元以上2万元以下罚款，并由发证机关吊销农药经营许可证。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_96e963d41a3b_36 := inBand 200000 2000000
theorem rule_96e963d41a3b_36 (fen : Nat) :
    check_96e963d41a3b_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_96e963d41a3b_36 199999, check_96e963d41a3b_36 200000, check_96e963d41a3b_36 2000000, check_96e963d41a3b_36 2000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文
第三十七条　违反本条例第十条规定，农药经营者有下列行为之一的，由市、旗县区人民政府农牧主管部门责令改正，没收违法所得和违法经营的农药，并处5000元以上5万元以下罚款；拒不改正或者情节严重的，由发证机关吊销农药经营许可证：
（一）向未取得农药生产许可证的农药企业或者未取得农药经营许可证的其他农药经营者采购农药；
（二）向未取得农药经营许可证的其他农药经营者分销农药。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_96e963d41a3b_37 := inBand 500000 5000000
theorem rule_96e963d41a3b_37 (fen : Nat) :
    check_96e963d41a3b_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_96e963d41a3b_37 499999, check_96e963d41a3b_37 500000, check_96e963d41a3b_37 5000000, check_96e963d41a3b_37 5000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文
第三十八条　违反本条例第十六条第四项规定，专业化病虫害防治服务组织不执行农药使用记录制度的，由市、旗县区人民政府农牧主管部门责令改正；拒不改正或者情节严重的，处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_96e963d41a3b_38 := inBand 200000 2000000
theorem rule_96e963d41a3b_38 (fen : Nat) :
    check_96e963d41a3b_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_96e963d41a3b_38 199999, check_96e963d41a3b_38 200000, check_96e963d41a3b_38 2000000, check_96e963d41a3b_38 2000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文
第三十九条　违反本条例第十七条规定，开展农作物病虫害预防控制航空作业未按照国家有关规定进行公告的，由市、旗县区人民政府农牧主管部门处5000元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_96e963d41a3b_39 := inBand 500000 5000000
theorem rule_96e963d41a3b_39 (fen : Nat) :
    check_96e963d41a3b_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_96e963d41a3b_39 499999, check_96e963d41a3b_39 500000, check_96e963d41a3b_39 5000000, check_96e963d41a3b_39 5000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文
第四十条　违反本条例第二十一条、第二十二条规定，农药生产者、经营者、使用者未及时回收农药包装废弃物或者未将农药包装废弃物交由专门的机构或者组织进行无害化处理的，由市、旗县区人民政府农牧主管部门责令改正，处1万元以上10万元以下的罚款；使用者为个人的，可以处200元以上2000元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_96e963d41a3b_40 := inBand 1000000 10000000
theorem rule_96e963d41a3b_40 (fen : Nat) :
    check_96e963d41a3b_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_96e963d41a3b_40 999999, check_96e963d41a3b_40 1000000, check_96e963d41a3b_40 10000000, check_96e963d41a3b_40 10000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文
第九条　养犬实行登记和强制免疫管理制度，未经登记、免疫，任何单位和个人不得饲养犬只。
犬只出生满三个月或者免疫间隔期满的，养犬人应当按照规定为犬只接种狂犬病疫苗，领取免疫证明。
养犬人取得免疫证明后三十日内，持居民身份证明与居住证明，携犬只到所在地旗县区人民政府公安机关指定的养犬登记服务机构办理信息登记。
公安机关收到养犬登记申请材料后应当受理并审核，对符合条件的，予以登记并发放养犬登记证和犬牌；对不符合条件的，不予登记并说明理由。
养犬登记证实行一犬一证，每年年检一次。养犬人应当在登记证有效期届满三十日前进行年检，年检时须出示有效的养犬登记证和免疫证明。
日数余量 · 「三十日内」
-/
def check_dd0c30e2b8cb_9 := remaining .day 30
theorem rule_dd0c30e2b8cb_9 (used : Nat) :
    (∃ r : Int, check_dd0c30e2b8cb_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dd0c30e2b8cb_9 .day 29, check_dd0c30e2b8cb_9 .day 30, check_dd0c30e2b8cb_9 .day 31, check_dd0c30e2b8cb_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文
第十一条　任何单位和个人不得饲养禁养犬，禁养犬名录由市农牧部门会同公安机关根据国家有关规定和实际情况确定，并向社会公布。
本条例实施前已经饲养的禁养犬，养犬人应当在禁养犬目录公布后三十日内合理处置。
日数余量 · 「三十日内」
-/
def check_dd0c30e2b8cb_11 := remaining .day 30
theorem rule_dd0c30e2b8cb_11 (used : Nat) :
    (∃ r : Int, check_dd0c30e2b8cb_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dd0c30e2b8cb_11 .day 29, check_dd0c30e2b8cb_11 .day 30, check_dd0c30e2b8cb_11 .day 31, check_dd0c30e2b8cb_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文
第二十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_dd0c30e2b8cb_25 := reached 20230101
theorem rule_dd0c30e2b8cb_25 (d : Nat) (h : check_dd0c30e2b8cb_25 d) (later : Nat) (le : d ≤ later) :
    check_dd0c30e2b8cb_25 later := reached_later h le
example : ¬ check_dd0c30e2b8cb_25 20221231 ∧ check_dd0c30e2b8cb_25 20230101 := by
  unfold check_dd0c30e2b8cb_25 reached
  decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第九条　申请城市公共汽电车线路运营权，应当符合下列条件：
（一）具有企业法人营业执照；
（二）有合理、可行的运营方案；
（三）有与经营规模相适应并符合标准的运营车辆；
（四）有相应的经营管理人员、调度员、驾驶员和其他从业人员；
（五）有与运营方案相配套的客运服务、安全管理等方面的管理制度；
（六）法律、法规规定的其他条件。
全部条件 · 「申请城市公共汽电车线路运营权，应当符合下列条件：」
-/
def check_b15b544c0e05_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b15b544c0e05_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b15b544c0e05_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b15b544c0e05_9, and_assoc]
example : (check_b15b544c0e05_9 true true true true true true, check_b15b544c0e05_9 true true true true true false, check_b15b544c0e05_9 false true true true true true) =
    (true, false, false) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第二十三条　巡游出租汽车车辆应当符合下列条件：
（一）七座及以下乘用车，车辆使用性质登记为巡游出租客运；
（二）车辆所有人取得相应的车辆经营权证明；
（三）车辆具体标准和营运要求符合交通运输主管部门的规定；
（四）安装符合规定的专用装置、车载智能终端和运营标志；
（五）按照国家有关标准配备消防安全设备；
（六）法律、法规规定的其他条件。
全部条件 · 「巡游出租汽车车辆应当符合下列条件：」
-/
def check_b15b544c0e05_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b15b544c0e05_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b15b544c0e05_23 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b15b544c0e05_23, and_assoc]
example : (check_b15b544c0e05_23 true true true true true true, check_b15b544c0e05_23 true true true true true false, check_b15b544c0e05_23 false true true true true true) =
    (true, false, false) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第二十五条　申请网约出租汽车经营，应当符合下列条件：
（一）具有企业法人资格；
（二）具备线上线下服务能力；
（三）使用电子支付的，应当与银行或者非银行支付机构签订提供支付结算服务的协议；
（四）有健全的经营管理、安全生产和服务质量保障等制度；
（五）在本市行政区域内设有具备安全生产管理能力等相应能力的服务机构；
（六）法律、法规规定的其他条件。
全部条件 · 「申请网约出租汽车经营，应当符合下列条件：」
-/
def check_b15b544c0e05_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b15b544c0e05_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b15b544c0e05_25 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b15b544c0e05_25, and_assoc]
example : (check_b15b544c0e05_25 true true true true true true, check_b15b544c0e05_25 true true true true true false, check_b15b544c0e05_25 false true true true true true) =
    (true, false, false) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第二十七条　申请参加出租汽车驾驶员从业资格考试的，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内无记满12分记录；
（二）无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录；
（三）法律、法规规定的其他条件。
全部条件 · 「申请参加出租汽车驾驶员从业资格考试的，应当符合下列条件：」
-/
def check_b15b544c0e05_27 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_b15b544c0e05_27 (x1 x2 x3 : Bool) :
    check_b15b544c0e05_27 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_b15b544c0e05_27, and_assoc]
example : (check_b15b544c0e05_27 true true true, check_b15b544c0e05_27 true true false, check_b15b544c0e05_27 false true true) =
    (true, false, false) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第二十八条　交通运输主管部门应当会同公安机关依法对第二十七条规定的条件进行审查，符合申请条件的，通知其参加考试。考试合格的，于考试结果公布之日起十日内发放出租汽车驾驶员从业资格证。
取得从业资格证的出租汽车驾驶员，应当按照相关规定注册后上岗，参加继续教育、接受服务质量信誉考核。
日数余量 · 「十日内」
-/
def check_b15b544c0e05_28 := remaining .day 10
theorem rule_b15b544c0e05_28 (used : Nat) :
    (∃ r : Int, check_b15b544c0e05_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b15b544c0e05_28 .day 9, check_b15b544c0e05_28 .day 10, check_b15b544c0e05_28 .day 11, check_b15b544c0e05_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第三十五条　乘客有下列情形之一，拒绝改正的，从事出租汽车经营的驾驶员有权拒绝或者终止服务：
（一）携带易燃、易爆、有毒或者其他危害公共安全的物品乘车的；
（二）损坏、污损车辆或者车辆设施设备的；
（三）向驾驶员提出违反道路交通安全规定的要求的；
（四）在禁止停车路段召车的；
（五）无陪同人员或者监护人员随行，醉酒者或者精神病患者单独乘车的。
任一情形 · 「乘客有下列情形之一，拒绝改正的，从事出租汽车经营的驾驶员有权拒绝或者终止服务：」
-/
def check_b15b544c0e05_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b15b544c0e05_35 (x1 x2 x3 x4 x5 : Bool) :
    check_b15b544c0e05_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b15b544c0e05_35, and_assoc]
example : (check_b15b544c0e05_35 false false false false false, check_b15b544c0e05_35 false false false false true, check_b15b544c0e05_35 true false false false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第三十六条　有下列情形之一的，乘客有权拒绝支付车费：
（一）不使用计价器，或者计价器不能正常使用的；
（二）不按照平台公司公布的标准和方式收取车费的；
（三）拒不提供符合税务部门规定的相应车费发票的；
（四）在起步里程内，因车辆故障或者交通事故不能将乘客送至目的地的；
（五）驾驶员在载客途中无正当理由终止服务，未经乘客同意擅自更换运输车辆或者拼载其他乘客的；
（六）巡游出租汽车驾驶员与车辆智能终端显示驾驶员不一致，或者网约出租汽车实际提供服务的车辆、驾驶员与线上预约的车辆、驾驶员不一致的。
任一情形 · 「有下列情形之一的，乘客有权拒绝支付车费：」
-/
def check_b15b544c0e05_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b15b544c0e05_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b15b544c0e05_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b15b544c0e05_36, and_assoc]
example : (check_b15b544c0e05_36 false false false false false false, check_b15b544c0e05_36 false false false false false true, check_b15b544c0e05_36 true false false false false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第四十条　城市客运交通经营者和交通运输主管部门应当分别建立举报和投诉制度，公开举报和投诉电话、通讯地址和电子邮件信箱等。
交通运输主管部门根据举报和投诉事实的性质，应当及时予以处理，不能即时处理的应当在五个工作日内作出相应的处理决定，并通知相关当事人；情况复杂的，可以延长至三十个工作日内作出处理决定。
调查举报或者投诉时，举报人、投诉人、经营者、驾驶员应当予以配合。
工作日数余量 · 「五个工作日内」
-/
def check_b15b544c0e05_40 := remaining .workday 5
theorem rule_b15b544c0e05_40 (used : Nat) :
    (∃ r : Int, check_b15b544c0e05_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b15b544c0e05_40 .workday 4, check_b15b544c0e05_40 .workday 5, check_b15b544c0e05_40 .workday 6, check_b15b544c0e05_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第四十三条　获得特许经营权的城市公共交通企业在特许经营有效期限内有下列行为之一的，由交通运输主管部门依法收回其特许经营权，并可以实施临时接管：
（一）擅自出租、转让或者变相出租、转让线路运营权的；
（二）擅自停业、歇业，严重影响社会公共利益的；
（三）发生突发公共事件不服从应急指挥和调度的；
（四）法律、法规规定的其他违法行为。
任一情形 · 「获得特许经营权的城市公共交通企业在特许经营有效期限内有下列行为之一的，由交通运输主管部门依法收回其特许经营权，并可以实施临时接管：」
-/
def check_b15b544c0e05_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b15b544c0e05_43 (x1 x2 x3 x4 : Bool) :
    check_b15b544c0e05_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b15b544c0e05_43, and_assoc]
example : (check_b15b544c0e05_43 false false false false, check_b15b544c0e05_43 false false false true, check_b15b544c0e05_43 true false false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第四十七条　违反本条例第三十二条第二项至第四项规定，由交通运输主管部门责令改正，处5000元以上1万元以下罚款；情节严重的，处1万元以上3万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_b15b544c0e05_47 := inBand 500000 1000000
theorem rule_b15b544c0e05_47 (fen : Nat) :
    check_b15b544c0e05_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b15b544c0e05_47 499999, check_b15b544c0e05_47 500000, check_b15b544c0e05_47 1000000, check_b15b544c0e05_47 1000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第四十八条　有下列情形之一的，由交通运输主管部门吊销道路运输证：
（一）未按照规定办理机动车交通事故责任强制保险，被责令限期投保拒不投保的；
（二）发生重大安全生产责任事故且负同等以上责任的；
（三）组织、参与非法集聚，无正当理由停运罢运，经警告仍不改正的；
（四）车辆服务质量考核不合格且逾期不改正的。
任一情形 · 「有下列情形之一的，由交通运输主管部门吊销道路运输证：」
-/
def check_b15b544c0e05_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b15b544c0e05_48 (x1 x2 x3 x4 : Bool) :
    check_b15b544c0e05_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b15b544c0e05_48, and_assoc]
example : (check_b15b544c0e05_48 false false false false, check_b15b544c0e05_48 false false false true, check_b15b544c0e05_48 true false false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第二十一条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺，乱扔瓜果皮核、烟头、纸屑、口香糖、塑料袋、玻璃瓶等废弃物；
（二）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其它物品；
（三）从建筑物或者车窗向外抛弃物品；
（四）在垃圾收集容器内倾倒污水及带明火的垃圾；
（五）在殡仪馆和墓园外焚烧冥纸、冥币等丧葬物品；
（六）法律、法规规定的其它损害环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_08783636acd4_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_08783636acd4_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_08783636acd4_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_08783636acd4_21, and_assoc]
example : (check_08783636acd4_21 false false false false false false, check_08783636acd4_21 false false false false false true, check_08783636acd4_21 true false false false false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第三十五条　违反本条例第十条第一项至第三项规定，市容和环境卫生责任人未履行规定义务的，责令限期改正；逾期不改正或者拒不改正的，对单位处100元以上1000元以下罚款，对个人处50元以上200元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_08783636acd4_35 := inBand 10000 100000
theorem rule_08783636acd4_35 (fen : Nat) :
    check_08783636acd4_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_08783636acd4_35 9999, check_08783636acd4_35 10000, check_08783636acd4_35 100000, check_08783636acd4_35 100001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第三十六条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正或者拒不改正的，处1000元以上5000元以下罚款：
（一）临街的经营者超出门、窗进行店外经营、展示商品或者加工作业，不符合本条例第十一条第一款规定的；
（二）不符合本条例第十二条第一款规定，擅自在临街建筑物、构筑物迎街外墙上增设门、窗或者拆改门、窗，不涉及承重结构和共用部分的；
（三）因特殊需要在道路两侧和公共场地设置的专用设施，不符合本条例第十三条第三款规定的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_08783636acd4_36 := inBand 100000 500000
theorem rule_08783636acd4_36 (fen : Nat) :
    check_08783636acd4_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_08783636acd4_36 99999, check_08783636acd4_36 100000, check_08783636acd4_36 500000, check_08783636acd4_36 500001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第三十七条　违反本条例第十一条第二款和第十三条第二款第一项规定，堆放的物品和搭建的建筑物、构筑物或者其他设施影响市容的，责令改正；拒不改正或者逾期不改正的，对单位处500元以上1000元以下罚款，对个人处100元以上300元以下罚款。
违反本条例第十一条第三款和第十二条规定，吊挂的物品或者乱张贴、涂写、刻画留有联系电话的，通讯运营单位应当协助城市市容和环境卫生行政主管部门进行查处。
违反本条例第十二条第二款、第三款规定，在临街建筑物、构筑物外立面和道路两侧设施、树木上拉绳索、线缆、吊挂物品，在室外升挂的旗帜和公益性条幅污损、褪色影响市容没有及时更换的，责令改正；拒不改正的，对单位处500元以上1000元以下罚款，对个人处50元以上200元以下罚款。
罚款区间 · 「100元以上300元以下罚款」
-/
def check_08783636acd4_37 := inBand 10000 30000
theorem rule_08783636acd4_37 (fen : Nat) :
    check_08783636acd4_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_08783636acd4_37 9999, check_08783636acd4_37 10000, check_08783636acd4_37 30000, check_08783636acd4_37 30001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第三十八条　违反本条例第十四条规定，在道沿石两侧未施划停车泊位的区域停车，或者未按照标线要求停车的，责令改正，并处50元以上200元以下罚款。
违反本条例第十五条规定，擅自在道沿石两侧开放空间施划、撤除、圈占停车泊位，或者采取设置地锁、隔离桩墩等方式妨碍停车泊位正常使用的，责令限期改正；逾期不改正或者拒不改正的，对单位处1000元以上5000元以下罚款，对个人处200元以上1000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_08783636acd4_38 := inBand 5000 20000
theorem rule_08783636acd4_38 (fen : Nat) :
    check_08783636acd4_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_08783636acd4_38 4999, check_08783636acd4_38 5000, check_08783636acd4_38 20000, check_08783636acd4_38 20001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第三十九条　违反本条例第十八条规定，未按照规定设置施工围挡，影响市容和环境卫生的，责令限期改正；逾期不改正或者拒不改正的，给予警告，可并处1000元以上5000元以下罚款。
违反本条例第十八条规定，占用道路和绿地的，责令限期改正；逾期不改正或者拒不改正的，处5000元以上1万元以下罚款。堆放物料超过围挡高度的，责令限期改正；逾期不改正或者拒不改正的，处1000元以上5000元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_08783636acd4_39 := inBand 500000 1000000
theorem rule_08783636acd4_39 (fen : Nat) :
    check_08783636acd4_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_08783636acd4_39 499999, check_08783636acd4_39 500000, check_08783636acd4_39 1000000, check_08783636acd4_39 1000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第四十条　违反本条例第二十一条、第二十四条和第二十五条规定，有下列行为之一的，责令改正并采取补救措施，并可按以下规定给予处罚：
（一）随地吐痰、便溺，乱扔瓜果皮核、烟头、纸屑、口香糖、塑料袋、玻璃瓶等废弃物，处50元以下罚款；
（二）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其它物品，处50元以上200元以下罚款；
（三）从建筑物或者车窗向外抛弃物品，处20元以上50元以下罚款；
（四）在垃圾收集容器内倾倒污水及带明火的垃圾，处20元以上100元以下罚款；
（五）在殡仪馆和墓园外焚烧冥纸、冥币等丧葬物品，处50元以下罚款；
（六）非因特殊需要饲养家畜家禽，处50元以下罚款；
（七）携带宠物出户时未将宠物放入宠物笼或者未束牵引带，未及时清理宠物排泄的粪便，处50元以上200元以下罚款；
（八）携带宠物进入国家机关办公场所、医疗机构诊疗场所、教育机构办学场所、图书馆、体育馆、餐饮店等封闭的公共场所，处50元以上200元以下罚款。
任一情形 · 「违反本条例第二十一条、第二十四条和第二十五条规定，有下列行为之一的，责令改正并采取补救措施，并可按以下规定给予处罚：」
-/
def check_08783636acd4_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_08783636acd4_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_08783636acd4_40 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_08783636acd4_40, and_assoc]
example : (check_08783636acd4_40 false false false false false false false false, check_08783636acd4_40 false false false false false false false true, check_08783636acd4_40 true false false false false false false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第四十一条　违反本条例第二十二条、第二十三条和第二十四条规定，有下列行为之一的，责令改正；拒不改正的，处50元以上200元以下罚款：
（一）车辆清洗和维修的废油、废液等污染路面，影响周围环境的;
（二）将垃圾、污水混倒入污水收水口的；
（三）在居民住宅楼顶部、阳台外和窗外或者其他公共场所搭建鸽舍、宠物禽类棚笼等设施的；
（四）将废弃物、污废水、油污倒入绿地、树坑、雨水箅或者路面的。
有前款第一项、第四项行为，造成路面损坏、污染或者树木、花草死亡的，承担赔偿责任。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_08783636acd4_41 := inBand 5000 20000
theorem rule_08783636acd4_41 (fen : Nat) :
    check_08783636acd4_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_08783636acd4_41 4999, check_08783636acd4_41 5000, check_08783636acd4_41 20000, check_08783636acd4_41 20001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第四十二条　违反本条例规定，有下列行为之一的，责令改正，并可按以下规定给予处罚：
（一）设置临时摊点或者举办文化商贸会展等活动，未按照本条例第二十六条规定及时清除废弃物的，处500元以上3000元以下罚款；
（二）违反本条例第二十七条规定，工业、医疗、屠宰、生物制品等产生的垃圾混入生活垃圾排放的，对单位处1000元以上3000元以下罚款，对个人处50元以上200元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，责令改正，并可按以下规定给予处罚：」
-/
def check_08783636acd4_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_08783636acd4_42 (x1 x2 : Bool) :
    check_08783636acd4_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_08783636acd4_42]
example : (check_08783636acd4_42 false false, check_08783636acd4_42 false true, check_08783636acd4_42 true false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第四十三条　违反本条例第二十八条规定，未单独收集、存放餐厨垃圾的，责令停止违法行为，限期改正，对单位并处500元以上1000元以下罚款，对个人并处200元以下罚款。
违反本条例第二十八条规定，未按规定将餐厨垃圾交环境卫生专业单位运送、无害化处理，随意倾倒、抛洒、堆放的，责令改正，对单位并处1000元以上3000元以下罚款，对个人并处500元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_08783636acd4_43 := inBand 50000 100000
theorem rule_08783636acd4_43 (fen : Nat) :
    check_08783636acd4_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_08783636acd4_43 49999, check_08783636acd4_43 50000, check_08783636acd4_43 100000, check_08783636acd4_43 100001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第四十四条　违反本条例第三十一条规定，擅自改变公共厕所、生活垃圾转运站等环境卫生设施用途的，责令限期改正，恢复原状；逾期不改正或者拒不改正的，处5000元以上1万元以下罚款。
违反本条例第三十一条规定，擅自拆除公共厕所、生活垃圾转运站等环境卫生设施的，责令限期改正，恢复原状；逾期不改正或者拒不改正，属于经营行为的，处5000元以上1万元以下罚款；属于非经营行为的，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_08783636acd4_44 := inBand 50000 100000
theorem rule_08783636acd4_44 (fen : Nat) :
    check_08783636acd4_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_08783636acd4_44 49999, check_08783636acd4_44 50000, check_08783636acd4_44 100000, check_08783636acd4_44 100001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文
第二十三条　在灌区水利工程管理范围和保护范围内，禁止任何单位和个人实施下列行为：
（一）危害水利工程安全的爆破、打井、筑坟、采石、取土等活动；
（二）影响水利工程正常运行的游泳、潜水、捕鱼、倾倒垃圾、排放污水、弃置动物尸体等行为；
（三）其他影响水利工程安全与正常运行的行为。
禁止行为 · 「在灌区水利工程管理范围和保护范围内，禁止任何单位和个人实施下列行为：」
-/
def check_846b11b91c01_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_846b11b91c01_23 (x1 x2 x3 : Bool) :
    check_846b11b91c01_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_846b11b91c01_23, and_assoc]
example : (check_846b11b91c01_23 false false false, check_846b11b91c01_23 false false true, check_846b11b91c01_23 true false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文
第三十条　违反本条例第二十三条规定，在水利工程管理范围内游泳、潜水、捕鱼的，由旗县级以上人民政府水行政主管部门责令停止违法行为，处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_846b11b91c01_30 := inBand 20000 100000
theorem rule_846b11b91c01_30 (fen : Nat) :
    check_846b11b91c01_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_846b11b91c01_30 19999, check_846b11b91c01_30 20000, check_846b11b91c01_30 100000, check_846b11b91c01_30 100001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文
第十条　阴山岩画是不可再生文化遗存，在本体上禁止实施下列行为：
（一）触摸、践踏、刻划、涂污画面；
（二）用颜料补绘、添绘岩画；
（三）凿刻新的图画、符号及文字；
（四）擅自搭架临摹岩画；
（五）擅自对岩画进行翻模复制、拓印；
（六）法律法规禁止的其他行为。
禁止行为 · 「阴山岩画是不可再生文化遗存，在本体上禁止实施下列行为：」
-/
def check_fdd9be111385_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fdd9be111385_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fdd9be111385_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fdd9be111385_10, and_assoc]
example : (check_fdd9be111385_10 false false false false false false, check_fdd9be111385_10 false false false false false true, check_fdd9be111385_10 true false false false false false) =
    (false, true, true) := by decide

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文
第三十四条　违反本条例规定，在饮用水水源一级保护区内有下列行为之一的，按下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）种植非防护林的，由市、旗县区林业草原主管部门责令停止违法行为，限期恢复原状，并处3000元以上1万元以下的罚款；
（二）从事网箱养殖、坑塘养殖或者组织进行旅游、游泳、垂钓、放生、露营、野炊、集训以及其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，并处2万元以上10万元以下的罚款。个人放生、露营、野炊、集训或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，并处500元以下的罚款。
罚款区间 · 「3000元以上1万元以下的罚款」
-/
def check_53f7e8d3f7b3_34 := inBand 300000 1000000
theorem rule_53f7e8d3f7b3_34 (fen : Nat) :
    check_53f7e8d3f7b3_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_53f7e8d3f7b3_34 299999, check_53f7e8d3f7b3_34 300000, check_53f7e8d3f7b3_34 1000000, check_53f7e8d3f7b3_34 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
