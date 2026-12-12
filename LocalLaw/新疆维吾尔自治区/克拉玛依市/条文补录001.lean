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

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文
第十三条　本市实行养犬登记制度。养犬人应当自取得犬只狂犬病免疫证明之日起十五日内，携带犬只及免疫证明到区城市管理部门确定的登记点办理养犬登记手续。
区城市管理部门应当对养犬条件进行审核，对符合本条例第十条、第十一条规定条件的，予以登记，核发养犬登记证和犬牌；对不符合条件的，不予登记，并书面说明理由。养犬登记证、犬牌载明的信息应当与电子身份标识内容一致。
区城市管理部门可以将农业农村部门依法确定的狂犬病免疫接种点作为养犬登记场所，为犬只免疫和养犬登记提供“一站式”便民服务。
日数余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def check_04aa9fbc68e8_13 := remaining .day 15
theorem rule_04aa9fbc68e8_13 (used : Nat) :
    (∃ r : Int, check_04aa9fbc68e8_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_04aa9fbc68e8_13 .day 14, check_04aa9fbc68e8_13 .day 15, check_04aa9fbc68e8_13 .day 16, check_04aa9fbc68e8_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文
第十九条　养犬人是养犬的责任主体，应当依法文明养犬，不得有下列行为：
（一）放任犬只自行出户；
（二）放任犬只打闹、狂吠等干扰他人正常生产生活；
（三）放任、驱使犬只恐吓、伤害他人；
（四）在集体宿舍饲养犬只；
（五）在住宅小区的楼道、房顶等公用区域及住宅楼地下室饲养犬只；
（六）放任犬只随地便溺污染环境卫生；
（七）随意抛弃犬只尸体污染环境卫生；
（八）遗弃、虐待犬只；
（九）组织、参与利用犬只进行赌博活动；
（十）伪造、变造养犬管理相关证件；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「养犬人是养犬的责任主体，应当依法文明养犬，不得有下列行为：」
-/
def check_04aa9fbc68e8_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_04aa9fbc68e8_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_04aa9fbc68e8_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_04aa9fbc68e8_19, and_assoc]
example : (check_04aa9fbc68e8_19 false false false false false false false false false false false, check_04aa9fbc68e8_19 false false false false false false false false false false true, check_04aa9fbc68e8_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文
第二十七条　养犬人或养犬关系人、犬只销售者未按规定为犬只进行狂犬病免疫接种的，由区农业农村部门责令限期改正，可以处二百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由区农业农村部门依法委托动物诊疗机构代为处理犬只，所需费用由违法行为人承担。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_04aa9fbc68e8_27 := inBand 20000 100000
theorem rule_04aa9fbc68e8_27 (fen : Nat) :
    check_04aa9fbc68e8_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_04aa9fbc68e8_27 19999, check_04aa9fbc68e8_27 20000, check_04aa9fbc68e8_27 100000, check_04aa9fbc68e8_27 100001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文
第二十八条　养犬人及养犬关系人、犬只经营者或者收容机构违反本条例规定，有下列行为之一的，由区城市管理部门予以处罚：
（一）不进行养犬登记或变更登记的，给予警告，责令限期改正；逾期不改正的，按每只犬处一千元罚款，并没收犬只。
（二）养犬登记证、犬牌、犬只电子身份标识毁损或者灭失，未申请补发或者重新植入的，以及未办理犬只信息变更、注销手续的，责令限期改正；逾期不改正的，按每只犬处二百元罚款。
（三）在集体宿舍或者住宅小区的楼道、房顶等公用区域，以及住宅楼地下室饲养犬只的，给予警告，责令限期改正；逾期不改正的，按每只犬处二百元以上五百元以下罚款，可以并处没收犬只。
（四）虐待犬只的，责令改正，按每只犬处二百元以上五百元以下罚款；拒不改正的，没收犬只。
（五）遗弃犬只的，责令改正；拒不改正的，按每只犬处二千元罚款，并没收犬只。
（六）携带犬只外出，有未用犬绳（链）牵领犬只、未及时清理犬粪或呕吐物等情形的，责令改正；拒不改正的，按每只犬处五十元以上五百元以下罚款。
（七）携带犬只进入犬只禁入区域的，责令改正；拒不改正的，按每只犬处二百元以上五百元以下罚款。
（八）饲养犬只超过限养数量的，责令限期改正；逾期不改正的，没收超养犬只，并对个人每超养一只处一千元罚款，对单位每超养一只处二千元罚款。
（九）从事犬只销售、寄养、托管、训练、美容、诊疗等活动的经营者，未采取有效措施预防和制止犬只破坏公共场所环境卫生的，以及犬只寄养、托管、美容的经营场所未设立独立出入口的，责令改正，给予警告；拒不改正的，处五百元以上一千元以下罚款。
（十）犬只经营者在住宅小区、商住楼内或占用道路、桥梁等公共场所从事犬只销售、养殖、训练、展览、表演等活动的，责令改正，给予警告；拒不改正的，处二千元罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_04aa9fbc68e8_28 := inBand 5000 50000
theorem rule_04aa9fbc68e8_28 (fen : Nat) :
    check_04aa9fbc68e8_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_04aa9fbc68e8_28 4999, check_04aa9fbc68e8_28 5000, check_04aa9fbc68e8_28 50000, check_04aa9fbc68e8_28 50001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文
第二十二条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_a2056ca709d1_22 := reached 20250901
theorem rule_a2056ca709d1_22 (d : Nat) (h : check_a2056ca709d1_22 d) (later : Nat) (le : d ≤ later) :
    check_a2056ca709d1_22 later := reached_later h le
example : ¬ check_a2056ca709d1_22 20250831 ∧ check_a2056ca709d1_22 20250901 := by
  unfold check_a2056ca709d1_22 reached
  decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文
第四十七条　市人民代表大会及其常务委员会制定、修改的地方性法规，在审议表决前应当征求自治区人民代表大会常务委员会法制工作委员会意见，并在通过之日起十五日内报请自治区人民代表大会常务委员会审批。法规报经批准后，由常务委员会发布公告予以公布。修改的法规应当公布新的法规文本。
法规的解释、废止，按照前款规定的程序报请批准和公布。
日数余量 · 「十五日内」
-/
def check_cfaec50ad22c_47 := remaining .day 15
theorem rule_cfaec50ad22c_47 (used : Nat) :
    (∃ r : Int, check_cfaec50ad22c_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cfaec50ad22c_47 .day 14, check_cfaec50ad22c_47 .day 15, check_cfaec50ad22c_47 .day 16, check_cfaec50ad22c_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文
第二十条　组织编制机关编制和修改城乡规划，应当在上报审批前将规划草案进行公示，并在接到批准文件之日起三十日内予以公布。公示内容包括规划编制或修改依据、规划草案文本的主要内容及图纸等；公布内容包括规划批准文件、规划文本的主要内容及图纸等。公示的时间不得少于三十日。
日数余量 · 「三十日内」
-/
def check_19c1c03c1a7a_20 := remaining .day 30
theorem rule_19c1c03c1a7a_20 (used : Nat) :
    (∃ r : Int, check_19c1c03c1a7a_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_19c1c03c1a7a_20 .day 29, check_19c1c03c1a7a_20 .day 30, check_19c1c03c1a7a_20 .day 31, check_19c1c03c1a7a_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文
第二十八条　建设工程竣工后，建设单位或者个人应当及时向市自然资源主管部门提出规划条件核实申请；市自然资源主管部门受理核实申请后，应当在二十个工作日内，按照国家和自治区有关规定对建设工程是否符合规划的条件进行核实。符合条件的，向申请人出具建设工程规划竣工认可文件；对不符合条件的，责令其限期改正，重新予以核实。
工作日数余量 · 「二十个工作日内」
-/
def check_19c1c03c1a7a_28 := remaining .workday 20
theorem rule_19c1c03c1a7a_28 (used : Nat) :
    (∃ r : Int, check_19c1c03c1a7a_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_19c1c03c1a7a_28 .workday 19, check_19c1c03c1a7a_28 .workday 20, check_19c1c03c1a7a_28 .workday 21, check_19c1c03c1a7a_28 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市城区蚊虫治理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40
原文
第七条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_b112665c6913_7 := reached 20260101
theorem rule_b112665c6913_7 (d : Nat) (h : check_b112665c6913_7 d) (later : Nat) (le : d ≤ later) :
    check_b112665c6913_7 later := reached_later h le
example : ¬ check_b112665c6913_7 20251231 ∧ check_b112665c6913_7 20260101 := by
  unfold check_b112665c6913_7 reached
  decide

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文
第二十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_1ef173631a3d_20 := reached 20250101
theorem rule_1ef173631a3d_20 (d : Nat) (h : check_1ef173631a3d_20 d) (later : Nat) (le : d ≤ later) :
    check_1ef173631a3d_20 later := reached_later h le
example : ¬ check_1ef173631a3d_20 20241231 ∧ check_1ef173631a3d_20 20250101 := by
  unfold check_1ef173631a3d_20 reached
  decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文
第十四条　自然资源主管部门审批建设工程项目附属绿化工程设计方案时，应当征求同级城市绿化主管部门的意见，城市绿化主管部门应当在三个工作日内予以反馈。
建设单位应当按照批准的附属绿地设计方案进行建设。
工作日数余量 · 「三个工作日内」
-/
def check_bf6d1108ee5d_14 := remaining .workday 3
theorem rule_bf6d1108ee5d_14 (used : Nat) :
    (∃ r : Int, check_bf6d1108ee5d_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bf6d1108ee5d_14 .workday 2, check_bf6d1108ee5d_14 .workday 3, check_bf6d1108ee5d_14 .workday 4, check_bf6d1108ee5d_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文
第二十三条　有下列情形之一确需砍伐树木的，应当经城市绿化主管部门批准：
（一）城市建设需要；
（二）严重影响居民居住安全，且无移植价值；
（三）影响人身财产安全、交通安全或者其他公共设施安全，且无移植价值；
（四）发生病虫害，确实无法挽救；
（五）树木已经死亡；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一确需砍伐树木的，应当经城市绿化主管部门批准：」
-/
def check_bf6d1108ee5d_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bf6d1108ee5d_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bf6d1108ee5d_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bf6d1108ee5d_23, and_assoc]
example : (check_bf6d1108ee5d_23 false false false false false false, check_bf6d1108ee5d_23 false false false false false true, check_bf6d1108ee5d_23 true false false false false false) =
    (false, true, true) := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文
第二十六条　禁止下列损坏树木花草和绿化设施的行为：
（一）掐花、摘果、攀折树枝、剥刮树皮、刨挖树根、损坏草坪；
（二）在树木上刻字、打钉、搭棚、拴系牲畜、拉绳晒物、架设电线；
（三）在绿地内擅自摆摊设点、设置广告牌和标语牌；
（四）在绿地内挖沙取土、堆放物料、燃放烟花爆竹、焚烧物品；
（五）在绿地内烧烤、放牧、养殖、开垦种植；
（六）在绿地内停放车辆、辗压绿地；
（七）在绿地内倾倒废弃物、有害物质；
（八）损毁绿化设施；
（九）其他损坏树木花草和绿化设施的行为。
禁止行为 · 「禁止下列损坏树木花草和绿化设施的行为：」
-/
def check_bf6d1108ee5d_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bf6d1108ee5d_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bf6d1108ee5d_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bf6d1108ee5d_26, and_assoc]
example : (check_bf6d1108ee5d_26 false false false false false false false false false, check_bf6d1108ee5d_26 false false false false false false false false true, check_bf6d1108ee5d_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文
第三十三条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_bf6d1108ee5d_33 := reached 20230601
theorem rule_bf6d1108ee5d_33 (d : Nat) (h : check_bf6d1108ee5d_33 d) (later : Nat) (le : d ≤ later) :
    check_bf6d1108ee5d_33 later := reached_later h le
example : ¬ check_bf6d1108ee5d_33 20230531 ∧ check_bf6d1108ee5d_33 20230601 := by
  unfold check_bf6d1108ee5d_33 reached
  decide

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文
第二十八条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_d722b24661b9_28 := reached 20241001
theorem rule_d722b24661b9_28 (d : Nat) (h : check_d722b24661b9_28 d) (later : Nat) (le : d ≤ later) :
    check_d722b24661b9_28 later := reached_later h le
example : ¬ check_d722b24661b9_28 20240930 ∧ check_d722b24661b9_28 20241001 := by
  unfold check_d722b24661b9_28 reached
  decide

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文
第二十七条　违反本条例第十八条、第二十条规定的，由生态环境部门责令改正，处二万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d3d6930a6fa9_27 := inBand 2000000 10000000
theorem rule_d3d6930a6fa9_27 (fen : Nat) :
    check_d3d6930a6fa9_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d3d6930a6fa9_27 1999999, check_d3d6930a6fa9_27 2000000, check_d3d6930a6fa9_27 10000000, check_d3d6930a6fa9_27 10000001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文
第三十条　违反本条例第二十五条第二款规定的，由城市管理行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def check_d3d6930a6fa9_30 := inBand 50000 1000000
theorem rule_d3d6930a6fa9_30 (fen : Nat) :
    check_d3d6930a6fa9_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_d3d6930a6fa9_30 49999, check_d3d6930a6fa9_30 50000, check_d3d6930a6fa9_30 1000000, check_d3d6930a6fa9_30 1000001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文
第三十三条　本条例自2021年4月1日起施行。
施行日 · 「本条例自2021年4月1日起施行。」
-/
def check_d3d6930a6fa9_33 := reached 20210401
theorem rule_d3d6930a6fa9_33 (d : Nat) (h : check_d3d6930a6fa9_33 d) (later : Nat) (le : d ≤ later) :
    check_d3d6930a6fa9_33 later := reached_later h le
example : ¬ check_d3d6930a6fa9_33 20210331 ∧ check_d3d6930a6fa9_33 20210401 := by
  unfold check_d3d6930a6fa9_33 reached
  decide

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文
第二十八条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_f4bd6b296c9f_28 := reached 20231201
theorem rule_f4bd6b296c9f_28 (d : Nat) (h : check_f4bd6b296c9f_28 d) (later : Nat) (le : d ≤ later) :
    check_f4bd6b296c9f_28 later := reached_later h le
example : ¬ check_f4bd6b296c9f_28 20231130 ∧ check_f4bd6b296c9f_28 20231201 := by
  unfold check_f4bd6b296c9f_28 reached
  decide

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文
第三十二条　石油工业遗产保护责任人违反本条例规定，有下列情形之一的，由工业和信息化主管部门责令限期改正：
（一）不履行日常安全防卫、防护加固、维护修缮等义务的；
（二）石油工业遗产档案不健全的；
（三）修缮石油工业遗产不符合保护要求的；
（四）石油工业遗产转让、抵押或者管理人发生变化，未按规定报备的；
（五）未履行其他保护职责的。
任一情形 · 「石油工业遗产保护责任人违反本条例规定，有下列情形之一的，由工业和信息化主管部门责令限期改正：」
-/
def check_14f25fe57614_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_14f25fe57614_32 (x1 x2 x3 x4 x5 : Bool) :
    check_14f25fe57614_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_14f25fe57614_32, and_assoc]
example : (check_14f25fe57614_32 false false false false false, check_14f25fe57614_32 false false false false true, check_14f25fe57614_32 true false false false false) =
    (false, true, true) := by decide

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文
第三十三条　违反本条例第二十三条第一款规定的，由工业和信息化主管部门责令限期改正；拒不改正或者造成严重后果的，对单位处五千元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
违反本条例第二十三条第二款规定的，由工业和信息化主管部门责令停止施工或者作业，对单位处五千元以上五万元以下罚款，对个人处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_14f25fe57614_33 := inBand 100000 1000000
theorem rule_14f25fe57614_33 (fen : Nat) :
    check_14f25fe57614_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_14f25fe57614_33 99999, check_14f25fe57614_33 100000, check_14f25fe57614_33 1000000, check_14f25fe57614_33 1000001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文
第三十四条　违反本条例第二十四条规定的，由工业和信息化主管部门责令改正或者采取其他补救措施，并按照下列规定予以处罚：
（一）有第一项行为的，责令停止违法行为，处五十元以上五百元以下罚款；
（二）有第二项行为的，对单位处五百元以上五千元以下罚款，对个人处二百元以上一千元以下罚款；
（三）有第三项行为的，对单位处一千元以上一万元以下罚款，对个人处二百元以上二千元以下罚款；
（四）有第四项行为的，对单位处二千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款；
（五）有第五项行为的，对单位处三千元以上三万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_14f25fe57614_34 := inBand 5000 50000
theorem rule_14f25fe57614_34 (fen : Nat) :
    check_14f25fe57614_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_14f25fe57614_34 4999, check_14f25fe57614_34 5000, check_14f25fe57614_34 50000, check_14f25fe57614_34 50001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文
第三十六条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_14f25fe57614_36 := reached 20200601
theorem rule_14f25fe57614_36 (d : Nat) (h : check_14f25fe57614_36 d) (later : Nat) (le : d ≤ later) :
    check_14f25fe57614_36 later := reached_later h le
example : ¬ check_14f25fe57614_36 20200531 ∧ check_14f25fe57614_36 20200601 := by
  unfold check_14f25fe57614_36 reached
  decide

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文
第三十一条　国家机关、法律法规授权具有管理公共事务职能的组织、人民团体及其工作人员，处理公共信用信息不得有下列行为：
（一）未按规定提供、采集、归集、披露、共享、查询和使用信用信息的；
（二）虚构、篡改、隐匿、窃取、违规删除信用信息的；
（三）未按规定免费向社会披露信用信息的；
（四）泄露涉及国家秘密、商业秘密和个人隐私的信用信息的；
（五）违反信用信息安全管理制度造成信息丢失的；
（六）违反规定出售信用信息的；
（七）应当删除、变更信用信息而未予删除、变更的；
（八）违反规定实施信用激励和惩戒措施的；
（九）未按规定处理异议信息的；
（十）其他滥用职权、玩忽职守、徇私舞弊的行为。
禁止行为 · 「国家机关、法律法规授权具有管理公共事务职能的组织、人民团体及其工作人员，处理公共信用信息不得有下列行为：」
-/
def check_7d8aeb5944ad_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_7d8aeb5944ad_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_7d8aeb5944ad_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_7d8aeb5944ad_31, and_assoc]
example : (check_7d8aeb5944ad_31 false false false false false false false false false false, check_7d8aeb5944ad_31 false false false false false false false false false true, check_7d8aeb5944ad_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文
第三十二条　信用服务机构、行业协会商会以及其他企事业单位和社会组织及其工作人员，处理市场信用信息不得有下列行为：
（一）提供虚假信用产品的；
（二）采集禁止采集的信用信息或者未经同意违法采集自然人信用信息的；
（三）未履行保密义务的；
（四）超出法定、约定范围公开、使用信用信息的；
（五）篡改、虚构、窃取和非法买卖信用信息的；
（六）其他侵害信用主体合法权益的行为。
禁止行为 · 「信用服务机构、行业协会商会以及其他企事业单位和社会组织及其工作人员，处理市场信用信息不得有下列行为：」
-/
def check_7d8aeb5944ad_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7d8aeb5944ad_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7d8aeb5944ad_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7d8aeb5944ad_32, and_assoc]
example : (check_7d8aeb5944ad_32 false false false false false false, check_7d8aeb5944ad_32 false false false false false true, check_7d8aeb5944ad_32 true false false false false false) =
    (false, true, true) := by decide

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文
第三十四条　发展和改革部门、公共信用信息提供主体发现其采集、归集、储存、披露或者提供的信用信息存在错误、遗漏的，应当及时更正，并将更正后的信息及时录入公共信用信息共享平台。
信用主体认为公共信用信息的采集、归集、储存、披露或者提供存在以下情形之一的，可以向发展和改革部门或者公共信用信息提供主体提出异议申请，并提交相关证明材料。
（一）信用信息记载与事实不符、存在错误或者遗漏的；
（二）侵犯其商业秘密、个人隐私的； 
（三）不符合失信惩戒对象的认定条件而被列入的，或者应当移出惩戒对象名单而未移出的；
（四）信用信息超期公开的；
（五）法律、法规和国家规定的其他情形。
发展和改革部门或者公共信用信息提供主体应当在收到异议材料之日起两个工作日内作出异议标注，并在七个工作日内将核查及处理结果反馈申请人；情况复杂的，经其负责人批准可以延长核查期限，异议处理期限累计不得超过十五个工作日。经核查有误的，应当予以更正或者删除，并告知申请人；作出不予变更决定的，应当书面说明理由。
鼓励市场信用信息提供主体建立市场信用信息异议处理机制，及时处理相关信息异议事项。
工作日数余量 · 「两个工作日内」
-/
def check_7d8aeb5944ad_34 := remaining .workday 2
theorem rule_7d8aeb5944ad_34 (used : Nat) :
    (∃ r : Int, check_7d8aeb5944ad_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_7d8aeb5944ad_34 .workday 1, check_7d8aeb5944ad_34 .workday 2, check_7d8aeb5944ad_34 .workday 3, check_7d8aeb5944ad_34 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文
第四十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7d8aeb5944ad_40 := reached 20230101
theorem rule_7d8aeb5944ad_40 (d : Nat) (h : check_7d8aeb5944ad_40 d) (later : Nat) (le : d ≤ later) :
    check_7d8aeb5944ad_40 later := reached_later h le
example : ¬ check_7d8aeb5944ad_40 20221231 ∧ check_7d8aeb5944ad_40 20230101 := by
  unfold check_7d8aeb5944ad_40 reached
  decide

end LocalLaw.Supplement
