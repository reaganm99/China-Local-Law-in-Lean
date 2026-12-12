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

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文
第二十七条　市、县（市）、区人民政府和相关部门及其工作人员在乡村民宿工作中有下列情形之一的，依法依规追究直接负责的主管人员和其他直接责任人员的责任：
（一）发现民宿存在违法经营行为不予查处或者予以包庇的；
（二）对民宿进行没有合法依据的检查、收费或者处罚的；
（三）无法律法规依据，擅自增设开办民宿限制性条件的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、县（市）、区人民政府和相关部门及其工作人员在乡村民宿工作中有下列情形之一的，依法依规追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_f379102c28b8_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f379102c28b8_27 (x1 x2 x3 x4 : Bool) :
    check_f379102c28b8_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f379102c28b8_27, and_assoc]
example : (check_f379102c28b8_27 false false false false, check_f379102c28b8_27 false false false true, check_f379102c28b8_27 true false false false) =
    (false, true, true) := by decide

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文
第二十八条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_f379102c28b8_28 := reached 20240501
theorem rule_f379102c28b8_28 (d : Nat) (h : check_f379102c28b8_28 d) (later : Nat) (le : d ≤ later) :
    check_f379102c28b8_28 later := reached_later h le
example : ¬ check_f379102c28b8_28 20240430 ∧ check_f379102c28b8_28 20240501 := by
  unfold check_f379102c28b8_28 reached
  decide

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文
第十三条　在传统村落保护范围内，禁止进行下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的行为；
（二）破坏古桥、古井、古民居、古牌坊等重要历史文化标志性建筑；
（三）擅自改造村口及建设广场、游乐场等大型设施；
（四）砍伐、擅自移栽古树名木或破坏其生长环境；
（五）擅自拆解和异地迁建传统建筑；
（六）违规撤并传统村落；
（七）以保护利用为名迁出居民；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内，禁止进行下列行为：」
-/
def check_1e79e6de61e2_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1e79e6de61e2_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1e79e6de61e2_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1e79e6de61e2_13, and_assoc]
example : (check_1e79e6de61e2_13 false false false false false false false false, check_1e79e6de61e2_13 false false false false false false false true, check_1e79e6de61e2_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文
第二十九条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_1e79e6de61e2_29 := reached 20250501
theorem rule_1e79e6de61e2_29 (d : Nat) (h : check_1e79e6de61e2_29 d) (later : Nat) (le : d ≤ later) :
    check_1e79e6de61e2_29 later := reached_later h le
example : ¬ check_1e79e6de61e2_29 20250430 ∧ check_1e79e6de61e2_29 20250501 := by
  unfold check_1e79e6de61e2_29 reached
  decide

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文
第十八条　县（市）、区物业管理行政主管部门、乡镇人民政府、街道办事处指导和监督新建物业开展物业交付承接查验。业主代表可以参与，并对承接查验结果签字确认。承接查验不合格的，县（市）、区物业管理行政主管部门应当责令建设单位限期整改。
前期物业服务企业自签订物业承接协议起三日内，应当将承接查验情况和承接协议予以公示，公示期不少于三十日。前期物业服务企业应当自承接物业后三十日内将有关资料抄送物业所在地县（市）、区物业管理行政主管部门。
物业服务企业应当将承接查验有关的文件、资料和记录建立档案，并妥善保管。
日数余量 · 「三十日内」
-/
def check_469875f9e9c1_18 := remaining .day 30
theorem rule_469875f9e9c1_18 (used : Nat) :
    (∃ r : Int, check_469875f9e9c1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_469875f9e9c1_18 .day 29, check_469875f9e9c1_18 .day 30, check_469875f9e9c1_18 .day 31, check_469875f9e9c1_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文
第三十五条　违反本条例第三十二条第一款第八项规定的，由消防救援机构责令改正，并依照《中华人民共和国消防法》的相关规定处罚。
违反本条例第三十二条第一款第十一项规定的，由物业管理行政主管部门责令限期改正、恢复原状，对装修人处以五百元以上一千元以下的罚款，对装修企业处以一千元以上一万元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_469875f9e9c1_35 := inBand 50000 100000
theorem rule_469875f9e9c1_35 (fen : Nat) :
    check_469875f9e9c1_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_469875f9e9c1_35 49999, check_469875f9e9c1_35 50000, check_469875f9e9c1_35 100000, check_469875f9e9c1_35 100001) =
    (false, true, true, false) := by decide

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文
第三十七条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_469875f9e9c1_37 := reached 20240501
theorem rule_469875f9e9c1_37 (d : Nat) (h : check_469875f9e9c1_37 d) (later : Nat) (le : d ≤ later) :
    check_469875f9e9c1_37 later := reached_later h le
example : ¬ check_469875f9e9c1_37 20240430 ∧ check_469875f9e9c1_37 20240501 := by
  unfold check_469875f9e9c1_37 reached
  decide

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文
第二十二条　有下列情形之一的，由城市管理部门予以处罚:
（一）违反本条例第十三条第（七）项规定，占用楼顶、楼道、电梯间等建筑物共有部分饲养犬只的，责令限期改正，给予警告；逾期未改正的，对个人处一百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
（二）违反本条例第十四条第（一）、（二）项规定，携带外出的犬只未配戴犬牌或者携带犬只外出未系犬绳的，责令改正，可以处五十元以上二百元以下罚款。
（三）违反本条例第十四条第（五）项规定，携带犬只外出，不即时清除犬只粪便，影响环境卫生的，责令改正，可以处五十元以上二百元以下罚款。
（四）违反本条例第十五条规定，携带犬只进入设有禁止犬只进入标识场所的，责令改正，可以处五十元以上一百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_0c9fa7fb8606_22 := inBand 10000 50000
theorem rule_0c9fa7fb8606_22 (fen : Nat) :
    check_0c9fa7fb8606_22 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0c9fa7fb8606_22 9999, check_0c9fa7fb8606_22 10000, check_0c9fa7fb8606_22 50000, check_0c9fa7fb8606_22 50001) =
    (false, true, true, false) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文
第四十五条　违反本条例第二十二条规定，生产、进口单位未申请对其依法生产、进口的危险特性尚未确定的化学品进行物理危险性鉴定或者分类的，由应急管理部门责令限期改正，可以处一万元以下罚款；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e048c72abd64_45 := inBand 1000000 3000000
theorem rule_e048c72abd64_45 (fen : Nat) :
    check_e048c72abd64_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e048c72abd64_45 999999, check_e048c72abd64_45 1000000, check_e048c72abd64_45 3000000, check_e048c72abd64_45 3000001) =
    (false, true, true, false) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文
第四十六条　违反本条例第二十四条第一款规定，使用危险化学品的单位有下列情形之一的，由负有危险化学品安全监管职责的部门责令改正，处五万元以上十万元以下罚款；逾期不改正的，依法处罚：
（一）未将危险化学品储存在专用储存场所内的；
（二）危险化学品的储存方式、方法或者储存数量不符合国家标准或者国家有关规定的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e048c72abd64_46 := inBand 5000000 10000000
theorem rule_e048c72abd64_46 (fen : Nat) :
    check_e048c72abd64_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e048c72abd64_46 4999999, check_e048c72abd64_46 5000000, check_e048c72abd64_46 10000000, check_e048c72abd64_46 10000001) =
    (false, true, true, false) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文
第四十七条　违反本条例第二十八条成品油零售经营企业未经批准提供现场成品油加油服务的，由商务部门责令限期改正，并可给予警告、通报批评或处十万元以下罚款。
违反本条例第二十八条第一款第一项规定，提供现场加油服务的企业用于现场加油的车辆不符合安全技术条件的，由公安机关责令改正，处十万元以上二十万元以下罚款。
违反本条例第二十八条第一款第一项规定，未按规定悬挂或者喷涂符合国家标准要求的警示标志的，或者违反本条例第二十八条第一款第三项规定，未配备押运安全员的，由公安机关责令改正，处五万元以上十万元以下罚款。
违反本条例第二十八条第一款第二项规定，提供现场加油服务的企业未对其从业人员进行安全生产教育培训的，由应急管理部门责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_e048c72abd64_47 := inBand 10000000 20000000
theorem rule_e048c72abd64_47 (fen : Nat) :
    check_e048c72abd64_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e048c72abd64_47 9999999, check_e048c72abd64_47 10000000, check_e048c72abd64_47 20000000, check_e048c72abd64_47 20000001) =
    (false, true, true, false) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文
第四十八条　违反本条例第三十九条规定，危险化学品生产、储存以及使用危险化学品从事生产的单位未配备安全生产管理人员、未制定安全作业方案和事故应急预案或者未组织定期演练的，由应急管理部门责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_e048c72abd64_48 := inBand 10000000 20000000
theorem rule_e048c72abd64_48 (fen : Nat) :
    check_e048c72abd64_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e048c72abd64_48 9999999, check_e048c72abd64_48 10000000, check_e048c72abd64_48 20000000, check_e048c72abd64_48 20000001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第三十六条　城市管理应当建立城市管理投诉举报制度。对公民、法人和其他组织的投诉、举报，接到投诉举报的部门应当及时查处或者移送有关部门处理。受理投诉举报后十五个工作日内将处理情况回复投诉人、举报人。
工作日数余量 · 「十五个工作日内」
-/
def check_574d7433afa3_36 := remaining .workday 15
theorem rule_574d7433afa3_36 (used : Nat) :
    (∃ r : Int, check_574d7433afa3_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_574d7433afa3_36 .workday 14, check_574d7433afa3_36 .workday 15, check_574d7433afa3_36 .workday 16, check_574d7433afa3_36 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第三十七条　城市管理执法过程中，城市管理主管部门、城市管理有关部门和相关单位应当遵守下列规定：
（一）对违法案件作出重大行政处罚决定前，需要有关城市管理部门和相关单位出具意见的，有关城市管理部门和相关单位应当在三个工作日内反馈书面意见；
（二）作出行政处罚决定前，对行为人依法符合补办有关手续条件的，应当征求有关城市管理部门意见，有关城市管理部门应当在十个工作日内提出意见；
（三）需要进行认定或者鉴定的，应当提请有关部门、单位或者法定专业鉴定机构进行认定或者鉴定，有关城市管理部门或者法定专业鉴定机构应当在七个工作日内或者法定的期限内进行认定、鉴定，并书面告知；
（四）城市管理主管部门查处违法行为需要向有关部门和单位查询、复印相关资料的，有关部门和单位应当提供。
工作日数余量 · 「三个工作日内」
-/
def check_574d7433afa3_37 := remaining .workday 3
theorem rule_574d7433afa3_37 (used : Nat) :
    (∃ r : Int, check_574d7433afa3_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_574d7433afa3_37 .workday 2, check_574d7433afa3_37 .workday 3, check_574d7433afa3_37 .workday 4, check_574d7433afa3_37 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第四十三条　城市管理部门有下列情形之一的，由同级人民政府责令限期纠正，并视情节轻重，追究直接负责的主管人员和其他直接责任人员的责任：
（一）应当移送有关部门处理的案件而不及时移送或者拒不移送的；
（二）继续行使依法已经由城市管理主管部门集中行使的行政处罚权的；
（三）拒绝提供或者不按规定提供解释或者专业意见的；
（四）不履行或者不正确履行本条例规定的其他职责的。
任一情形 · 「城市管理部门有下列情形之一的，由同级人民政府责令限期纠正，并视情节轻重，追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_574d7433afa3_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_574d7433afa3_43 (x1 x2 x3 x4 : Bool) :
    check_574d7433afa3_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_574d7433afa3_43, and_assoc]
example : (check_574d7433afa3_43 false false false false, check_574d7433afa3_43 false false false true, check_574d7433afa3_43 true false false false) =
    (false, true, true) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第四十六条　违反本条例第十三条第二、三、四项规定的，由城市管理主管部门责令改正，可以处一千元以上五千元以下罚款；情节严重的，可以处五千元以上两万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_574d7433afa3_46 := inBand 100000 500000
theorem rule_574d7433afa3_46 (fen : Nat) :
    check_574d7433afa3_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_574d7433afa3_46 99999, check_574d7433afa3_46 100000, check_574d7433afa3_46 500000, check_574d7433afa3_46 500001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第四十七条　违反本条例第十四条第一、二、三项和第二十五条规定的，由城市管理主管部门依照《安徽省大气污染防治条例》的规定处理。
违反本条例第十四条第四项规定，影响市容环境卫生的，由城市管理主管部门责令纠正违法行为，采取补救措施，可以并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_574d7433afa3_47 := inBand 50000 100000
theorem rule_574d7433afa3_47 (fen : Nat) :
    check_574d7433afa3_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_574d7433afa3_47 49999, check_574d7433afa3_47 50000, check_574d7433afa3_47 100000, check_574d7433afa3_47 100001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第五十一条　违反本条例第二十条第二款规定，将批准建成或者投入使用的停车场停止使用或者改作他用的，由城市管理主管部门责令改正；拒不改正的，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_574d7433afa3_51 := inBand 2000000 10000000
theorem rule_574d7433afa3_51 (fen : Nat) :
    check_574d7433afa3_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_574d7433afa3_51 1999999, check_574d7433afa3_51 2000000, check_574d7433afa3_51 10000000, check_574d7433afa3_51 10000001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第五十二条　违反本条例第二十一条第一款规定，擅自占用城市绿化用地的，由城市管理主管部门责令限期退还、恢复原状，可以并处所占绿地面积每平方米五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十一条第二款规定，擅自砍伐、移植城市绿化树木的，由城市管理主管部门责令停止违法行为，按照规定补植树木或者采取其他补救措施，可以并处每棵一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_574d7433afa3_52 := inBand 50000 100000
theorem rule_574d7433afa3_52 (fen : Nat) :
    check_574d7433afa3_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_574d7433afa3_52 49999, check_574d7433afa3_52 50000, check_574d7433afa3_52 100000, check_574d7433afa3_52 100001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第五十三条　违反本条例第二十二条第一款规定，不履行卫生责任区清扫保洁义务的，由城市管理主管部门责令纠正违法行为，采取补救措施，可以并处两百元以上一千元以下罚款。
罚款区间 · 「两百元以上一千元以下罚款」
-/
def check_574d7433afa3_53 := inBand 20000 100000
theorem rule_574d7433afa3_53 (fen : Nat) :
    check_574d7433afa3_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_574d7433afa3_53 19999, check_574d7433afa3_53 20000, check_574d7433afa3_53 100000, check_574d7433afa3_53 100001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第五十四条　违反本条例第二十三条第二款规定情形之一的，由城市管理主管部门责令改正；拒不改正的，可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_574d7433afa3_54 := inBand 10000 50000
theorem rule_574d7433afa3_54 (fen : Nat) :
    check_574d7433afa3_54 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_574d7433afa3_54 9999, check_574d7433afa3_54 10000, check_574d7433afa3_54 50000, check_574d7433afa3_54 50001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第五十五条　违反本条例第二十四条第一款第一、二、四项规定的，由城市管理主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业；违反本条例第二十四条第一款第三、五、七项规定的，由城市管理主管部门说服教育，责令改正，拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款；违反本条例第二十四条第一款第六项规定的，由城市管理主管部门责令改正，可以并处二百元以上五百元以下的罚款；违反本条例第二十四条第一款第八项规定的，由城市管理主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工。
违反本条例第二十四条第二款规定，中考、高考期间以及市、县（市）人民政府规定的其他特殊时段在噪声敏感建筑物集中区域内从事产生噪声的施工作业的，由城市管理主管部门责令改正，并处一万元以上三万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_574d7433afa3_55 := inBand 500000 5000000
theorem rule_574d7433afa3_55 (fen : Nat) :
    check_574d7433afa3_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_574d7433afa3_55 499999, check_574d7433afa3_55 500000, check_574d7433afa3_55 5000000, check_574d7433afa3_55 5000001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第五十六条　违反本条例第二十六条规定燃放烟花爆竹的，由城市管理主管部门责令停止燃放，可以并处一百元以上五百元以下罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_574d7433afa3_56 := inBand 10000 50000
theorem rule_574d7433afa3_56 (fen : Nat) :
    check_574d7433afa3_56 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_574d7433afa3_56 9999, check_574d7433afa3_56 10000, check_574d7433afa3_56 50000, check_574d7433afa3_56 50001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第五十七条　违反本条例第二十七条第二款第二项规定，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理；情节严重构成犯罪的，依法追究刑事责任。
违反本条例第二十七条第二款第三项规定，影响环境卫生的，由城市管理主管部门责令清除，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_574d7433afa3_57 := inBand 5000 20000
theorem rule_574d7433afa3_57 (fen : Nat) :
    check_574d7433afa3_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_574d7433afa3_57 4999, check_574d7433afa3_57 5000, check_574d7433afa3_57 20000, check_574d7433afa3_57 20001) =
    (false, true, true, false) := by decide

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文
第二十一条　风景名胜区内禁止下列行为：
（一）损毁园林建筑、雕塑以及标界、标牌、座椅、垃圾箱等公共设施；
（二）攀折林木，损坏绿地，擅自采摘采挖野生花果、药材等；
（三）在景物、设施上刻划、涂污；
（四）乱扔瓜果皮核、食品包装物和其他杂物；
（五）在非指定区域吸烟、烧香燃烛；
（六）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（七）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（八）擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧垃圾以及其他固体废物；
（九）向水体排放未经处理或者处理后未达标的污水；排放有毒有害气体或者倾倒其他污染物；
（十）捕猎野生动物，破坏水生植物；
（十一）其他破坏风景名胜资源、公共设施和违反风景名胜区管理秩序的行为。
禁止行为 · 「风景名胜区内禁止下列行为：」
-/
def check_1477b432ceba_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1477b432ceba_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1477b432ceba_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1477b432ceba_21, and_assoc]
example : (check_1477b432ceba_21 false false false false false false false false false false false, check_1477b432ceba_21 false false false false false false false false false false true, check_1477b432ceba_21 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文
第三十八条　违反本条例第二十一条规定的，由管理机构责令停止违法行为，恢复原状或者采取其他补救措施，并处罚款；造成损失的，应当依法予以赔偿：
（一）违反第一项规定，损毁园林建筑、雕塑以及标界、标牌、座椅、垃圾箱等公共设施的，处一百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款；
（二）违反第二项规定，攀折林木，损坏绿地，擅自采摘采挖野生花果、药材等的，处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款；
（三）违反第四项规定，乱扔瓜果皮核、食品包装物和其他杂物的，处五十元罚款；
（四）违反第五项规定，在非指定区域吸烟、烧香燃烛的，处五十元以上五百元以下罚款；
（五）违反第八项规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的，处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1477b432ceba_38 := inBand 10000 50000
theorem rule_1477b432ceba_38 (fen : Nat) :
    check_1477b432ceba_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1477b432ceba_38 9999, check_1477b432ceba_38 10000, check_1477b432ceba_38 50000, check_1477b432ceba_38 50001) =
    (false, true, true, false) := by decide

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文
第四十一条　违反本条例第三十二条第一款规定的，由管理机构责令改正；拒不改正的，给予警告或者一千元以上三千元以下罚款。因擅自进入未开发开放区域进行游览活动或者擅自进行探险、攀岩、游泳等活动需要救援的，救援费用由活动组织者或者被救援人承担。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_1477b432ceba_41 := inBand 100000 300000
theorem rule_1477b432ceba_41 (fen : Nat) :
    check_1477b432ceba_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_1477b432ceba_41 99999, check_1477b432ceba_41 100000, check_1477b432ceba_41 300000, check_1477b432ceba_41 300001) =
    (false, true, true, false) := by decide

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文
第四十二条　违反本条例的规定，管理机构有下列行为之一的，由设置该管理机构的人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）超过允许容量接纳旅游者或者在没有安全保障的区域开展游览活动的；
（二）未规范设置风景名胜区标志和路标、安全警示等标牌的；
（三）从事以营利为目的的经营活动的；
（四）将规划、管理和监督等行政管理职能委托给企业或者个人行使的；
（五）允许风景名胜区管理机构的工作人员在风景名胜区内的企业兼职的；
（六）审核同意在风景名胜区内进行不符合风景名胜区规划的建设活动的；
（七）发现违法行为不予查处的。
任一情形 · 「违反本条例的规定，管理机构有下列行为之一的，由设置该管理机构的人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1477b432ceba_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1477b432ceba_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1477b432ceba_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1477b432ceba_42, and_assoc]
example : (check_1477b432ceba_42 false false false false false false false, check_1477b432ceba_42 false false false false false false true, check_1477b432ceba_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文
第四十条　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由有关机关依法予以处分：
（一）对有关设施、场所怠于规划、建设、管理，致使供给严重不足、设施严重残缺或者丧失功能；
（二）怠于履行监督管理职责，或者违反文明执法有关规定；
（三）未依法及时处理投诉、举报；
（四）其他滥用职权、徇私舞弊、玩忽职守的行为。
任一情形 · 「国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由有关机关依法予以处分：」
-/
def check_85609d084b91_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_85609d084b91_40 (x1 x2 x3 x4 : Bool) :
    check_85609d084b91_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_85609d084b91_40, and_assoc]
example : (check_85609d084b91_40 false false false false, check_85609d084b91_40 false false false true, check_85609d084b91_40 true false false false) =
    (false, true, true) := by decide

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文
第四十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_85609d084b91_42 := reached 20230101
theorem rule_85609d084b91_42 (d : Nat) (h : check_85609d084b91_42 d) (later : Nat) (le : d ≤ later) :
    check_85609d084b91_42 later := reached_later h le
example : ¬ check_85609d084b91_42 20221231 ∧ check_85609d084b91_42 20230101 := by
  unfold check_85609d084b91_42 reached
  decide

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文
第三十六条　本条例自2025年3月30日起施行。
施行日 · 「本条例自2025年3月30日起施行。」
-/
def check_2460bbe74fb5_36 := reached 20250330
theorem rule_2460bbe74fb5_36 (d : Nat) (h : check_2460bbe74fb5_36 d) (later : Nat) (le : d ≤ later) :
    check_2460bbe74fb5_36 later := reached_later h le
example : ¬ check_2460bbe74fb5_36 20250329 ∧ check_2460bbe74fb5_36 20250330 := by
  unfold check_2460bbe74fb5_36 reached
  decide

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文
第二十四条　违反本条例第十四条规定的，由生态环境部门责令停止违法行为，限期改正；逾期不改正的，予以罚款。
（一）未向生态环境部门实时上传真实准确的排放检验数据、视频监控数据及其他相关管理数据和资料的，处一万元以上二万元以下罚款；
（二）未按要求建立机动车排放检验档案并保存纸质档案、电子档案和检验视频的，处五千元以上一万元以下罚款；
（三）在机动车排放检验过程中，擅自终止检验活动的，处一万元以上二万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_610e69c3c7a6_24 := inBand 500000 1000000
theorem rule_610e69c3c7a6_24 (fen : Nat) :
    check_610e69c3c7a6_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_610e69c3c7a6_24 499999, check_610e69c3c7a6_24 500000, check_610e69c3c7a6_24 1000000, check_610e69c3c7a6_24 1000001) =
    (false, true, true, false) := by decide

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文
第二十五条　违反本条例第十五条规定，机动车排放性能维护（维修）机构未与交通运输部门联网，或者未按规定报送机动车排放维修治理信息的，由交通运输部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_610e69c3c7a6_25 := inBand 500000 3000000
theorem rule_610e69c3c7a6_25 (fen : Nat) :
    check_610e69c3c7a6_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_610e69c3c7a6_25 499999, check_610e69c3c7a6_25 500000, check_610e69c3c7a6_25 3000000, check_610e69c3c7a6_25 3000001) =
    (false, true, true, false) := by decide

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文
第二十七条　在本市使用的非道路移动机械有下列行为之一的，由生态环境部门责令改正，拒不改正的，处每台非道路移动机械二百元以上一千元以下的罚款。
（一）非道路移动机械未经编码登记或未如实登记信息的；
（二）非道路移动机械未悬挂环保号牌。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_610e69c3c7a6_27 := inBand 20000 100000
theorem rule_610e69c3c7a6_27 (fen : Nat) :
    check_610e69c3c7a6_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_610e69c3c7a6_27 19999, check_610e69c3c7a6_27 20000, check_610e69c3c7a6_27 100000, check_610e69c3c7a6_27 100001) =
    (false, true, true, false) := by decide

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文
第十四条　违反本条例规定，在禁止区域燃放烟花爆竹的，由城市管理部门责令停止燃放，处一百元以上五百元以下罚款；焚烧香纸冥币的，由城市管理部门责令改正，处五百元以上二千元以下的罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_07686a825c98_14 := inBand 10000 50000
theorem rule_07686a825c98_14 (fen : Nat) :
    check_07686a825c98_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_07686a825c98_14 9999, check_07686a825c98_14 10000, check_07686a825c98_14 50000, check_07686a825c98_14 50001) =
    (false, true, true, false) := by decide

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文
第十六条　批发企业违反本条例第十一条第一款规定的，由应急管理部门责令其限期改正，处五千元以上三万元以下罚款。
零售经营者违反本条例第十一条第一款、第二款规定的，由应急管理部门责令其限期改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_07686a825c98_16 := inBand 100000 500000
theorem rule_07686a825c98_16 (fen : Nat) :
    check_07686a825c98_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_07686a825c98_16 99999, check_07686a825c98_16 100000, check_07686a825c98_16 500000, check_07686a825c98_16 500001) =
    (false, true, true, false) := by decide

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文
第十七条　违反本条例第十二条第一款规定，不提前告知、不劝阻或者劝阻无效不举报的，城市管理部门可以对提供庆典、婚庆、殡仪等服务的经营者及物业服务企业处一千元以上两千元以下罚款。
罚款区间 · 「一千元以上两千元以下罚款」
-/
def check_07686a825c98_17 := inBand 100000 200000
theorem rule_07686a825c98_17 (fen : Nat) :
    check_07686a825c98_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_07686a825c98_17 99999, check_07686a825c98_17 100000, check_07686a825c98_17 200000, check_07686a825c98_17 200001) =
    (false, true, true, false) := by decide

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文
第三十三条　依法有偿取得从事风景区内整体或者单个项目投资、经营权利的经营者不得有下列行为：
（一）擅自处分或者变更经营权和经营内容；
（二）擅自停业、歇业等影响公共利益和公共安全；
（三）依照合同取得经营权之日起无正当理由两年内未按照合同约定实施投资、经营。
禁止行为 · 「依法有偿取得从事风景区内整体或者单个项目投资、经营权利的经营者不得有下列行为：」
-/
def check_d08131d3167d_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d08131d3167d_33 (x1 x2 x3 : Bool) :
    check_d08131d3167d_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d08131d3167d_33, and_assoc]
example : (check_d08131d3167d_33 false false false, check_d08131d3167d_33 false false true, check_d08131d3167d_33 true false false) =
    (false, true, true) := by decide

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文
第三十六条　违反本条例第二十条规定的，由风景区管理机构责令停止违法行为，恢复原状或者采取其他补救措施，没收违法所得，并处罚款；造成损失的，应当依法予以赔偿：
（一）违反第一项规定，在风景区内开荒、烧砖瓦、烧石灰、修坟立碑或者损毁园林建筑、雕塑等破坏景观、植被和地形地貌的，处一千元以上一万元以下罚款；
（二）违反第四项规定，在风景区内擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的，处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，处一百元以上一千元以下的罚款；
（三）违反第五项规定，在风景区道路、水上运输易飘洒散装货物未采取密闭或者其他措施防止物料遗撒，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶；
（四）违反第六项规定，在风景区内景物上刻划、涂污的，处五十元罚款；刻划、涂污或者以其他方式故意损坏文物、名胜古迹，构成违反治安管理行为的，按照治安管理处罚法的有关规定予以处罚；构成犯罪的，依法追究刑事责任；
（五）违反第八项规定，损毁标界、标牌、座椅、垃圾箱等公共设施的，处一百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款；
（六）违反第九项规定，攀折林木，损坏绿地，擅自采摘采挖野生花果、药材等的，处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款；
（七）违反第十项规定，在非指定区域吸烟、烧香燃烛的，处五十元以上五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d08131d3167d_36 := inBand 100000 1000000
theorem rule_d08131d3167d_36 (fen : Nat) :
    check_d08131d3167d_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d08131d3167d_36 99999, check_d08131d3167d_36 100000, check_d08131d3167d_36 1000000, check_d08131d3167d_36 1000001) =
    (false, true, true, false) := by decide

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文
第三十八条　违反本条例第二十七条第二款规定，进入风景区的车辆、船舶等交通工具，不按照规定的地点停泊的，由风景区管理机构责令改正；不听劝阻、拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_d08131d3167d_38 := inBand 10000 50000
theorem rule_d08131d3167d_38 (fen : Nat) :
    check_d08131d3167d_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d08131d3167d_38 9999, check_d08131d3167d_38 10000, check_d08131d3167d_38 50000, check_d08131d3167d_38 50001) =
    (false, true, true, false) := by decide

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文
第三十九条　违反本条例第三十二条规定，帮助游客逃票，以强行拦车、尾随拉客等方式强制游客消费的，由公安部门依法处罚；以虚假宣传等方式误导游客消费的，由市场监督管理部门或者经其授权的风景区管理机构依法处罚；擅自在核心景区、半边街、码头周边、景区道路两侧等处堆放货物、摆摊设点、出店经营和流动经营的，由风景区管理机构责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_d08131d3167d_39 := inBand 10000 50000
theorem rule_d08131d3167d_39 (fen : Nat) :
    check_d08131d3167d_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d08131d3167d_39 9999, check_d08131d3167d_39 10000, check_d08131d3167d_39 50000, check_d08131d3167d_39 50001) =
    (false, true, true, false) := by decide

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文
第四十一条　依照本条例的规定，责令限期拆除在风景区内违法建设的建（构）筑物或者其他设施的，有关单位或者个人应当立即停止建设活动，自行拆除；对继续进行建设的，作出责令限期拆除决定的机关有权制止。有关单位或者个人对责令限期拆除决定不服的，可以在接到责令限期拆除决定之日起十五日内，向人民法院提起诉讼；期满不起诉又不自行拆除的，由作出责令限期拆除决定的机关依法申请人民法院强制执行。
日数余量 · 「十五日内」
-/
def check_d08131d3167d_41 := remaining .day 15
theorem rule_d08131d3167d_41 (used : Nat) :
    (∃ r : Int, check_d08131d3167d_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d08131d3167d_41 .day 14, check_d08131d3167d_41 .day 15, check_d08131d3167d_41 .day 16, check_d08131d3167d_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文
第十二条　风景区内禁止下列行为：
（一）擅自占用、围圈、填埋、遮掩、堵截水体或者水面，挖砂取土，倾倒、堆放、丢弃、抛撒、遗撒垃圾以及其他固体废物，改变风景区建成区地形地貌、水体形状；
（二）擅自捕捞水生动植物，捕杀、伤害或者驱赶风景区内的有益动物；
（三）在景物或者设施、设备上刻划、涂污、粘贴宣传品；
（四）攀折、刻划、钉拴树木，采摘花果，破坏绿地；
（五）焚烧香纸冥币、垃圾；
（六）在禁钓区垂钓；在风景区水体洗涤、游泳；在风景区随地便溺；在风景区投放破坏景区生态环境的生物；
（七）投放饵料的水产养殖；
（八）建设危害公共安全、污染环境、破坏景观、妨碍游览的项目和设施；
（九）其他破坏风景资源、破坏景观、妨碍游览的行为。
禁止行为 · 「风景区内禁止下列行为：」
-/
def check_fd76dc0af5b4_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_fd76dc0af5b4_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_fd76dc0af5b4_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_fd76dc0af5b4_12, and_assoc]
example : (check_fd76dc0af5b4_12 false false false false false false false false false, check_fd76dc0af5b4_12 false false false false false false false false true, check_fd76dc0af5b4_12 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文
第二十八条　违反本条例第十三条第二款规定，侵占、损坏风景区环境卫生设施、设备的，由城市管理行政执法部门责令恢复原状，可以并处五百元罚款。
违反本条例第十三条第二款规定，擅自拆除、迁移风景区环境卫生设施、设备的，由城市管理行政执法部门责令停止违法行为，限期清理或者采取其他补救措施，可以并处一千元以上五千元以下罚款；盗窃、损坏各类环境卫生设施，违反治安管理处罚规定的，依照《中华人民共和国治安管理处罚法》给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fd76dc0af5b4_28 := inBand 100000 500000
theorem rule_fd76dc0af5b4_28 (fen : Nat) :
    check_fd76dc0af5b4_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fd76dc0af5b4_28 99999, check_fd76dc0af5b4_28 100000, check_fd76dc0af5b4_28 500000, check_fd76dc0af5b4_28 500001) =
    (false, true, true, false) := by decide

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文
第二十一条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚：
（一）阻碍国家机关工作人员依法执行职务的；
（二）偷窃、哄抢或者故意损坏长江江豚等野生动物保护仪器设备或者设施的；
（三）其他构成违反治安管理行为的。
任一情形 · 「违反本条例规定，有下列行为之一，尚不构成犯罪的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚：」
-/
def check_e3b24f71ce2e_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e3b24f71ce2e_21 (x1 x2 x3 : Bool) :
    check_e3b24f71ce2e_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e3b24f71ce2e_21, and_assoc]
example : (check_e3b24f71ce2e_21 false false false, check_e3b24f71ce2e_21 false false true, check_e3b24f71ce2e_21 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
