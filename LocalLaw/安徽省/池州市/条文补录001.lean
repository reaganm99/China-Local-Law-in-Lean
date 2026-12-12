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

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文
第二十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_0d26eba84595_23 := reached 20260101
theorem rule_0d26eba84595_23 (d : Nat) (h : check_0d26eba84595_23 d) (later : Nat) (le : d ≤ later) :
    check_0d26eba84595_23 later := reached_later h le
example : ¬ check_0d26eba84595_23 20251231 ∧ check_0d26eba84595_23 20260101 := by
  unfold check_0d26eba84595_23 reached
  decide

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文
第二十二条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《池州日报》上全文公布，并在《池州市人民代表大会常务委员会公报》上全文刊登。
在《池州市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_1f3ec6511c3a_22 := remaining .day 20
theorem rule_1f3ec6511c3a_22 (used : Nat) :
    (∃ r : Int, check_1f3ec6511c3a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1f3ec6511c3a_22 .day 19, check_1f3ec6511c3a_22 .day 20, check_1f3ec6511c3a_22 .day 21, check_1f3ec6511c3a_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文
第二十八条　本规定自2016年5月1日起施行。
施行日 · 「本规定自2016年5月1日起施行。」
-/
def check_1f3ec6511c3a_28 := reached 20160501
theorem rule_1f3ec6511c3a_28 (d : Nat) (h : check_1f3ec6511c3a_28 d) (later : Nat) (le : d ≤ later) :
    check_1f3ec6511c3a_28 later := reached_later h le
example : ¬ check_1f3ec6511c3a_28 20160430 ∧ check_1f3ec6511c3a_28 20160501 := by
  unfold check_1f3ec6511c3a_28 reached
  decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第十三条　首次业主大会筹备组一般由业主代表、建设单位代表、街道办事处或者乡镇人民政府、居民委员会或者村民委员会代表组成，成员人数应当为五至十一人的单数。
筹备组中的业主代表由街道办事处或者乡镇人民政府、居民委员会或者村民委员会组织业主推荐产生，所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处或者乡镇人民政府代表担任。
筹备组应当自成立之日起十五日内，将成员名单和工作职责在物业管理区域内显著位置进行公布。业主对筹备组成员有异议的，由街道办事处或者乡镇人民政府协调解决。
日数余量 · 「自成立之日起十五日内」
-/
def check_d5f2004d02a6_13 := remaining .day 15
theorem rule_d5f2004d02a6_13 (used : Nat) :
    (∃ r : Int, check_d5f2004d02a6_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d5f2004d02a6_13 .day 14, check_d5f2004d02a6_13 .day 15, check_d5f2004d02a6_13 .day 16, check_d5f2004d02a6_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第十四条　首次业主大会会议筹备经费由建设单位按照物业总建筑面积每平方米零点三元且总额不少于二万元、最高不超过十万元的标准承担。建设单位应当在住宅小区综合查验前，将筹备经费存入住宅小区所在地街道办事处或者乡镇人民政府指定的银行账户。
老旧小区的首次业主大会会议筹备经费由街道办事处或者乡镇人民政府统筹解决。
首次业主大会会议筹备经费应当专款专用，使用情况于业主大会召开后十日内，由筹备组在物业管理区域内显著位置公开。
日数余量 · 「十日内」
-/
def check_d5f2004d02a6_14 := remaining .day 10
theorem rule_d5f2004d02a6_14 (used : Nat) :
    (∃ r : Int, check_d5f2004d02a6_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d5f2004d02a6_14 .day 9, check_d5f2004d02a6_14 .day 10, check_d5f2004d02a6_14 .day 11, check_d5f2004d02a6_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第十七条　业主委员会及其委员不得有下列行为：
（一）阻挠业主大会行使职权，拒绝执行业主大会决定；
（二）违反规定使用业主大会或者业主委员会印章；
（三）煽动业主拒缴物业服务费，散布不利于物业管理的虚假信息，打击、报复、诽谤、陷害有关投诉人、举报人；
（四）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（五）未经业主大会决定，擅自与物业服务企业签订或者解除物业服务合同；
（六）骗取、挪用、侵占专项维修资金或者公共收益；
（七）索取或者违法收受建设单位、物业服务企业、维修保养等单位或者有利害关系的业主提供的财物或者其他利益；
（八）向物业服务企业兜销商品、承揽业务，牟取不当利益；
（九）其他侵害业主合法权益的行为。
禁止行为 · 「业主委员会及其委员不得有下列行为：」
-/
def check_d5f2004d02a6_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d5f2004d02a6_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d5f2004d02a6_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d5f2004d02a6_17, and_assoc]
example : (check_d5f2004d02a6_17 false false false false false false false false false, check_d5f2004d02a6_17 false false false false false false false false true, check_d5f2004d02a6_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第二十五条　物业管理委员会一般由街道办事处或者乡镇人民政府、居民委员会或者村民委员会、建设单位各指派一名代表和业主代表组成，委员人数应当为五至十一人的单数，其中业主代表所占比例不得低于委员会总人数的二分之一。
物业管理委员会设主任一名、副主任一至两人。主任由街道办事处或者乡镇人民政府指派的代表担任。街道办事处、乡镇人民政府应当自物业管理委员会成立之日起三日内在物业管理区域内显著位置公布其委员名单。
日数余量 · 「自物业管理委员会成立之日起三日内」
-/
def check_d5f2004d02a6_25 := remaining .day 3
theorem rule_d5f2004d02a6_25 (used : Nat) :
    (∃ r : Int, check_d5f2004d02a6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d5f2004d02a6_25 .day 2, check_d5f2004d02a6_25 .day 3, check_d5f2004d02a6_25 .day 4, check_d5f2004d02a6_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第五十三条　违反本条例规定，物业服务企业有下列情形的，按照以下规定处理：
（一）违反本条例第三十五条第一项规定，擅自利用物业共用部位、共用设施设备进行经营的，由住房和城乡建设主管部门责令限期改正，给予警告，并处五万元以上二十万元以下罚款；违反本条例第三十五条第二项规定，擅自改变物业服务用房用途的，由住房和城乡建设主管部门责令限期改正，给予警告，并处一万元以上十万元以下罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
（二）违反本条例第三十五条第六项规定，侵占属于业主共有的公共收益的，由住房和城乡建设主管部门责令退还，给予通报批评。
（三）违反本条例第三十七条第一项规定，未在物业管理区域内显著位置长期公开、及时更新物业服务项目负责人员的姓名、职务、联系方式的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
（四）违反本条例第三十七条第二项规定，未在物业管理区域内显著位置长期公开、及时更新物业服务内容和标准、收费项目和标准的，由发展改革部门责令限期改正并依法处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d5f2004d02a6_53 := inBand 5000000 20000000
theorem rule_d5f2004d02a6_53 (fen : Nat) :
    check_d5f2004d02a6_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d5f2004d02a6_53 4999999, check_d5f2004d02a6_53 5000000, check_d5f2004d02a6_53 20000000, check_d5f2004d02a6_53 20000001) =
    (false, true, true, false) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第五十四条　违反本条例第四十六条第八项规定，损坏公共安全防护设施设备的，由公安机关依法处罚。
违反本条例第四十六条第八项规定，损坏公共绿化及其附属设施的，由城市管理部门责令限期改正，赔偿损失，可以处二百元以上一千元以下罚款。
违反本条例第四十六条第十四项、第十五项规定，在建筑物公共门厅、楼梯间、疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域停放电动自行车、为电动自行车充电的，由消防救援机构责令改正；妨碍安全疏散或者消防车通行的，对单位处五千元以上五万元以下罚款，对个人处警告或者一百元以上五百元以下罚款；违反用电安全要求的，按照有关法律、法规规定处理。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d5f2004d02a6_54 := inBand 20000 100000
theorem rule_d5f2004d02a6_54 (fen : Nat) :
    check_d5f2004d02a6_54 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d5f2004d02a6_54 19999, check_d5f2004d02a6_54 20000, check_d5f2004d02a6_54 100000, check_d5f2004d02a6_54 100001) =
    (false, true, true, false) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第十二条　住宅电梯施工单位应当在电梯安装、改造完成并经监督检验合格后三十日内，将有关技术资料、文件、钥匙等移交给使用单位，办理交付手续。使用单位应当将有关技术资料、文件存入电梯安全技术档案。
使用单位发生变更的，原使用单位应当及时移交住宅电梯有关资料。
日数余量 · 「三十日内」
-/
def check_2f5904455293_12 := remaining .day 30
theorem rule_2f5904455293_12 (used : Nat) :
    (∃ r : Int, check_2f5904455293_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2f5904455293_12 .day 29, check_2f5904455293_12 .day 30, check_2f5904455293_12 .day 31, check_2f5904455293_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第十七条　乘用人应当按照使用安全注意事项和警示标志的要求，安全、文明使用住宅电梯，不得有下列行为：
（一）乘用明示处于非正常状态的电梯；
（二）超过额定载重量乘用电梯；
（三）未采取防护措施运载装修材料、建筑垃圾或者大件物品；
（四）运载摩托车、电动自行车或者其蓄电池；
（五）携带易燃易爆危险物品乘用电梯；
（六）强行开启或者阻挡关闭电梯门；
（七）拆除、损坏电梯零部件、报警装置或者有关标志、标识；
（八）在轿厢内打闹、蹦跳、吸烟、便溺、乱扔垃圾；
（九）其他影响电梯安全运行的行为。
禁止行为 · 「乘用人应当按照使用安全注意事项和警示标志的要求，安全、文明使用住宅电梯，不得有下列行为：」
-/
def check_2f5904455293_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2f5904455293_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2f5904455293_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2f5904455293_17, and_assoc]
example : (check_2f5904455293_17 false false false false false false false false false, check_2f5904455293_17 false false false false false false false false true, check_2f5904455293_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第十八条　检验、检测机构在接到使用单位的检验、检测申请后，应当按照安全技术规范及时进行检验、检测，并在完成检验、检测后的五个工作日内出具报告；发现住宅电梯存在重大事故隐患的，应当立即报告市场监督管理部门。
工作日数余量 · 「五个工作日内」
-/
def check_2f5904455293_18 := remaining .workday 5
theorem rule_2f5904455293_18 (used : Nat) :
    (∃ r : Int, check_2f5904455293_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2f5904455293_18 .workday 4, check_2f5904455293_18 .workday 5, check_2f5904455293_18 .workday 6, check_2f5904455293_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第二十七条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_2f5904455293_27 := reached 20251201
theorem rule_2f5904455293_27 (d : Nat) (h : check_2f5904455293_27 d) (later : Nat) (le : d ≤ later) :
    check_2f5904455293_27 later := reached_later h le
example : ¬ check_2f5904455293_27 20251130 ∧ check_2f5904455293_27 20251201 := by
  unfold check_2f5904455293_27 reached
  decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第十二条　养犬实行登记制度,养犬人应当在取得犬只狂犬病免疫证后十五日内申请养犬登记。
公安部门应当自收到养犬登记申请材料之日起十日内完成审核。符合条件的，应当予以登记，核发养犬登记证、犬牌，并为犬只植入电子标识；不符合条件的，不予登记并书面说明理由。
养犬登记证有效期一年。期满后需要继续养犬的，养犬人应当在期满前三十日内，持犬只狂犬病免疫证和养犬登记证办理养犬登记延续手续。
电子标识的费用由养犬人承担，具体费用标准由市相关部门依法核定，并向社会公布。
日数余量 · 「十五日内」
-/
def check_97f30cab418c_12 := remaining .day 15
theorem rule_97f30cab418c_12 (used : Nat) :
    (∃ r : Int, check_97f30cab418c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_97f30cab418c_12 .day 14, check_97f30cab418c_12 .day 15, check_97f30cab418c_12 .day 16, check_97f30cab418c_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第十三条　个人申请办理养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）取得合法有效的犬只狂犬病免疫证；
（四）法律、法规规定的其他条件。
全部条件 · 「个人申请办理养犬登记，应当符合下列条件：」
-/
def check_97f30cab418c_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_97f30cab418c_13 (x1 x2 x3 x4 : Bool) :
    check_97f30cab418c_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_97f30cab418c_13, and_assoc]
example : (check_97f30cab418c_13 true true true true, check_97f30cab418c_13 true true true false, check_97f30cab418c_13 false true true true) =
    (true, false, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第十四条　单位申请养犬登记，应当符合下列条件：
（一）有护卫或者安全保护工作需要；
（二）具有健全的养犬管理制度，配备专门的管理人员；
（三）具有犬笼、犬舍等圈养设施；
（四）取得合法有效的犬只狂犬病免疫证；
（五）法律、法规规定的其他条件。
全部条件 · 「单位申请养犬登记，应当符合下列条件：」
-/
def check_97f30cab418c_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_97f30cab418c_14 (x1 x2 x3 x4 x5 : Bool) :
    check_97f30cab418c_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_97f30cab418c_14, and_assoc]
example : (check_97f30cab418c_14 true true true true true, check_97f30cab418c_14 true true true true false, check_97f30cab418c_14 false true true true true) =
    (true, false, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第十五条　养犬登记证、犬牌、电子标识遗失或者损毁的，养犬人应当在十五日内申请补发或者补植。
日数余量 · 「十五日内」
-/
def check_97f30cab418c_15 := remaining .day 15
theorem rule_97f30cab418c_15 (used : Nat) :
    (∃ r : Int, check_97f30cab418c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_97f30cab418c_15 .day 14, check_97f30cab418c_15 .day 15, check_97f30cab418c_15 .day 16, check_97f30cab418c_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第十六条　有下列情形之一的，养犬人应当在三十日内变更养犬登记：
（一）养犬人住所、联系方式等发生变化的；
（二）犬只出售或者赠与他人的；
（三）犬只送交收留场所的；
（四）其他需要变更养犬登记的情形。
任一情形 · 「有下列情形之一的，养犬人应当在三十日内变更养犬登记：」
-/
def check_97f30cab418c_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_97f30cab418c_16 (x1 x2 x3 x4 : Bool) :
    check_97f30cab418c_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_97f30cab418c_16, and_assoc]
example : (check_97f30cab418c_16 false false false false, check_97f30cab418c_16 false false false true, check_97f30cab418c_16 true false false false) =
    (false, true, true) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第十七条　有下列情形之一的，养犬人应当在三十日内注销养犬登记：
（一）犬只下落不明的；
（二）犬只死亡的；
（三）其他需要注销养犬登记的情形。
任一情形 · 「有下列情形之一的，养犬人应当在三十日内注销养犬登记：」
-/
def check_97f30cab418c_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_97f30cab418c_17 (x1 x2 x3 : Bool) :
    check_97f30cab418c_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_97f30cab418c_17, and_assoc]
example : (check_97f30cab418c_17 false false false, check_97f30cab418c_17 false false true, check_97f30cab418c_17 true false false) =
    (false, true, true) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第二十条　养犬人应当依法养犬、文明养犬，不得有下列行为：
（一）在住宅共有、小区公共区域饲养犬只；
（二）干扰他人正常生活；
（三）放任犬只恐吓他人；
（四）影响公共环境卫生；
（五）虐待、遗弃犬只；
（六）随意抛弃或者擅自掩埋病死的犬只尸体；
（七）伪造、变造、买卖养犬有关证件；
（八）法律、法规禁止的其他行为。
禁止行为 · 「养犬人应当依法养犬、文明养犬，不得有下列行为：」
-/
def check_97f30cab418c_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_97f30cab418c_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_97f30cab418c_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_97f30cab418c_20, and_assoc]
example : (check_97f30cab418c_20 false false false false false false false false, check_97f30cab418c_20 false false false false false false false true, check_97f30cab418c_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第三十三条　违反本条例第十条规定，重点管理区内，个人或者单位养犬超过限养数量的，由公安部门责令限期依法处置；逾期不处置的，处每只五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_97f30cab418c_33 := inBand 50000 100000
theorem rule_97f30cab418c_33 (fen : Nat) :
    check_97f30cab418c_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_97f30cab418c_33 49999, check_97f30cab418c_33 50000, check_97f30cab418c_33 100000, check_97f30cab418c_33 100001) =
    (false, true, true, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第三十四条　违反本条例第十一条第一款规定，重点管理区内，个人饲养烈性犬、大型犬的，由公安部门责令限期依法处置；逾期不处置的，没收犬只，并处每只五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_97f30cab418c_34 := inBand 50000 300000
theorem rule_97f30cab418c_34 (fen : Nat) :
    check_97f30cab418c_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_97f30cab418c_34 49999, check_97f30cab418c_34 50000, check_97f30cab418c_34 300000, check_97f30cab418c_34 300001) =
    (false, true, true, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第三十五条　违反本条例第十二条第一款规定，养犬未登记的，由公安部门责令限期补办；逾期未补办的，对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款。
违反本条例第十二条第三款规定，未办理养犬登记延续手续的，由公安部门责令限期改正；逾期未改正的，对个人处一百元以上五百元以下罚款，对单位处一千元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_97f30cab418c_35 := inBand 20000 100000
theorem rule_97f30cab418c_35 (fen : Nat) :
    check_97f30cab418c_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_97f30cab418c_35 19999, check_97f30cab418c_35 20000, check_97f30cab418c_35 100000, check_97f30cab418c_35 100001) =
    (false, true, true, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第三十七条　违反本条例第二十二条第一款规定，携带烈性犬、大型犬进入重点管理区的，由公安部门责令立即改正；拒不改正的，处每只五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_97f30cab418c_37 := inBand 50000 300000
theorem rule_97f30cab418c_37 (fen : Nat) :
    check_97f30cab418c_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_97f30cab418c_37 49999, check_97f30cab418c_37 50000, check_97f30cab418c_37 300000, check_97f30cab418c_37 300001) =
    (false, true, true, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第三十八条　违反本条例第二十三条第一款规定，携带犬只出户的，未由完全民事行为能力人携带、未用长度一点五米以下的犬绳牵领、未为犬只佩戴犬牌的，由城市管理行政执法部门责令改正；拒不改正的，对个人处五十元以上一百元以下罚款，对单位处五百元以上一千元以下罚款。
违反本条例第二十三条第二款第四项规定，养犬人未即时清除犬只粪便影响环境卫生的，由城市管理行政执法部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_97f30cab418c_38 := inBand 5000 10000
theorem rule_97f30cab418c_38 (fen : Nat) :
    check_97f30cab418c_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_97f30cab418c_38 4999, check_97f30cab418c_38 5000, check_97f30cab418c_38 10000, check_97f30cab418c_38 10001) =
    (false, true, true, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第三十九条　违反本条例第二十四条规定，携带犬只进入犬只禁入场所的，由城市管理行政执法部门责令改正，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_97f30cab418c_39 := inBand 5000 10000
theorem rule_97f30cab418c_39 (fen : Nat) :
    check_97f30cab418c_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_97f30cab418c_39 4999, check_97f30cab418c_39 5000, check_97f30cab418c_39 10000, check_97f30cab418c_39 10001) =
    (false, true, true, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第四十二条　养犬管理相关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对符合养犬登记规定条件的养犬人不予办理或者故意拖延办理养犬登记的；
（二）为不符合养犬规定条件的养犬人办理养犬登记的；
（三）对发现的问题或者接到的举报、投诉，不及时依法处理或者相互推诿的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「养犬管理相关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_97f30cab418c_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_97f30cab418c_42 (x1 x2 x3 x4 : Bool) :
    check_97f30cab418c_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_97f30cab418c_42, and_assoc]
example : (check_97f30cab418c_42 false false false false, check_97f30cab418c_42 false false false true, check_97f30cab418c_42 true false false false) =
    (false, true, true) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第四十四条　本条例施行前，重点管理区内，个人饲养烈性犬、大型犬的，应当在本条例施行之日起三十日内依法处置；个人或者单位饲养的超过限养数量的非禁养犬只，已经办理养犬登记的，可以继续饲养，但应当自本条例施行之日起三个月内持有效犬只免疫证和原养犬登记证，重新办理养犬登记。
日数余量 · 「三十日内」
-/
def check_97f30cab418c_44 := remaining .day 30
theorem rule_97f30cab418c_44 (used : Nat) :
    (∃ r : Int, check_97f30cab418c_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_97f30cab418c_44 .day 29, check_97f30cab418c_44 .day 30, check_97f30cab418c_44 .day 31, check_97f30cab418c_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文
第二十三条　违反本条例第二十条第一款规定，在供水工程设施保护范围内从事影响供水工程运行和危害供水工程安全的爆破、打井、采石、取土、修建建筑物构筑物等活动的，由水行政主管部门责令停止违法行为，采取补救措施，并处一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6ff258f3d1be_23 := inBand 1000000 3000000
theorem rule_6ff258f3d1be_23 (fen : Nat) :
    check_6ff258f3d1be_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6ff258f3d1be_23 999999, check_6ff258f3d1be_23 1000000, check_6ff258f3d1be_23 3000000, check_6ff258f3d1be_23 3000001) =
    (false, true, true, false) := by decide

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文
第二十四条　违反本条例第二十一条第一款规定，擅自在农村供水工程输配水管网上接水，擅自向其他单位和个人转供用水，或者擅自改装、迁移、拆除供水设施的，由水行政主管部门责令停止违法行为，限期改正，可以处二千元以上一万元以下罚款。
违反本条例第二十一条第二款规定，擅自在城乡一体供水、区域规模供水管网覆盖区域内新建公共供水工程的，由水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除或者封闭其供水工程；逾期不拆除或者不封闭其供水工程的，由水行政主管部门组织拆除或者封闭，所需费用由违法行为人承担，可以处二万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6ff258f3d1be_24 := inBand 200000 1000000
theorem rule_6ff258f3d1be_24 (fen : Nat) :
    check_6ff258f3d1be_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6ff258f3d1be_24 199999, check_6ff258f3d1be_24 200000, check_6ff258f3d1be_24 1000000, check_6ff258f3d1be_24 1000001) =
    (false, true, true, false) := by decide

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文
第二十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_6ff258f3d1be_28 := reached 20250101
theorem rule_6ff258f3d1be_28 (d : Nat) (h : check_6ff258f3d1be_28 d) (later : Nat) (le : d ≤ later) :
    check_6ff258f3d1be_28 later := reached_later h le
example : ¬ check_6ff258f3d1be_28 20241231 ∧ check_6ff258f3d1be_28 20250101 := by
  unfold check_6ff258f3d1be_28 reached
  decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文
第十四条　农村村民有下列情形之一申请宅基地的，不予批准：
（一）宅基地选址不符合国土空间规划或者乡镇土地利用总体规划、村庄规划的；
（二）将原有住房出卖、出租、赠与或者改作生产经营用途的；
（三）申请另址新建住房，未签订退出原有宅基地协议的；
（四）法律、法规规定不予批准的其他情形。
任一情形 · 「农村村民有下列情形之一申请宅基地的，不予批准：」
-/
def check_ae117bee136b_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ae117bee136b_14 (x1 x2 x3 x4 : Bool) :
    check_ae117bee136b_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ae117bee136b_14, and_assoc]
example : (check_ae117bee136b_14 false false false false, check_ae117bee136b_14 false false false true, check_ae117bee136b_14 true false false false) =
    (false, true, true) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文
第十八条　农村村民有下列情形之一的，可以依法申请建设住房：
（一）农村无住房的；
（二）现有住房属危旧房需要拆除重建或者原有住房毁损灭失需要重建的；
（三）分户取得宅基地的；
（四）向集中居住区搬迁的；
（五）县级以上人民政府规定的其他情形。
任一情形 · 「农村村民有下列情形之一的，可以依法申请建设住房：」
-/
def check_ae117bee136b_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ae117bee136b_18 (x1 x2 x3 x4 x5 : Bool) :
    check_ae117bee136b_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ae117bee136b_18, and_assoc]
example : (check_ae117bee136b_18 false false false false false, check_ae117bee136b_18 false false false false true, check_ae117bee136b_18 true false false false false) =
    (false, true, true) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文
第二十一条　农村村民申请建设住房有下列情形之一的，不得批准：
（一）不符合村庄规划的；
（二）不符合一户一宅规定的；
（三）原住房被征收已得到住房安置的；
（四）法律、法规规定的其他情形。
任一情形 · 「农村村民申请建设住房有下列情形之一的，不得批准：」
-/
def check_ae117bee136b_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ae117bee136b_21 (x1 x2 x3 x4 : Bool) :
    check_ae117bee136b_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ae117bee136b_21, and_assoc]
example : (check_ae117bee136b_21 false false false false, check_ae117bee136b_21 false false false true, check_ae117bee136b_21 true false false false) =
    (false, true, true) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文
第二十二条　乡镇人民政府自受理农村村民宅基地和建房规划许可申请之日起十个工作日内，组织现场核查。
经审核符合审批条件的，乡镇人民政府应当在五个工作日内核发农村宅基地批准书和乡村建设规划许可证；不符合审批条件的，应当在三个工作日内书面说明理由。
工作日数余量 · 「自受理农村村民宅基地和建房规划许可申请之日起十个工作日内」
-/
def check_ae117bee136b_22 := remaining .workday 10
theorem rule_ae117bee136b_22 (used : Nat) :
    (∃ r : Int, check_ae117bee136b_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ae117bee136b_22 .workday 9, check_ae117bee136b_22 .workday 10, check_ae117bee136b_22 .workday 11, check_ae117bee136b_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文
第十六条　市人民政府应当及时向社会公布古建筑名录。
县、区人民政府、九华山风景区管委会应当自古建筑名录公布之日起三十个工作日内，建立档案并在古建筑显著位置设置保护标志。
工作日数余量 · 「自古建筑名录公布之日起三十个工作日内」
-/
def check_d8df5b731ae0_16 := remaining .workday 30
theorem rule_d8df5b731ae0_16 (used : Nat) :
    (∃ r : Int, check_d8df5b731ae0_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_d8df5b731ae0_16 .workday 29, check_d8df5b731ae0_16 .workday 30, check_d8df5b731ae0_16 .workday 31, check_d8df5b731ae0_16 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文
第二十八条　禁止下列危害和影响古建筑安全、景观的行为：
（一）外墙上增设、拆改门窗等擅自改变古建筑外观和风貌的；
（二）擅自拆卸古建筑构件的；
（三）损坏古建筑承重结构等内部结构的；
（四）违法搭建建筑物、构筑物的；
（五）擅自在古建筑内储存、堆放易燃、易爆、剧毒、放射性和腐蚀性等危险物品的；
（六）占用古建筑保护规划确定保留的古水系的；
（七）擅自挖掘、改动、占用或者损坏古道、古桥的；
（八）其他危害和影响古建筑安全、景观的行为。
禁止行为 · 「禁止下列危害和影响古建筑安全、景观的行为：」
-/
def check_d8df5b731ae0_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d8df5b731ae0_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d8df5b731ae0_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d8df5b731ae0_28, and_assoc]
example : (check_d8df5b731ae0_28 false false false false false false false false, check_d8df5b731ae0_28 false false false false false false false true, check_d8df5b731ae0_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文
第三十五条　违反本条例第二十四条第一款、第二款规定，擅自迁移、拆除古建筑的，由文化旅游主管部门责令改正，限期恢复原状；造成严重后果的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d8df5b731ae0_35 := inBand 5000000 20000000
theorem rule_d8df5b731ae0_35 (fen : Nat) :
    check_d8df5b731ae0_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d8df5b731ae0_35 4999999, check_d8df5b731ae0_35 5000000, check_d8df5b731ae0_35 20000000, check_d8df5b731ae0_35 20000001) =
    (false, true, true, false) := by decide

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文
第三十六条　违反本条例第二十八条第一项、第二项、第三项、第四项、第六项、第七项规定，外墙上增设、拆改门窗等擅自改变古建筑外观和风貌的，或者擅自拆卸古建筑构件的，或者损坏古建筑承重结构等内部结构的，或者违法搭建建筑物、构筑物的，或者占用古建筑保护规划确定保留的古水系的，或者擅自挖掘、改动、占用或者损坏古道、古桥的，由文化旅游主管部门责令停止违法行为、限期恢复原状；有违法所得的，没收违法所得；造成严重后果的，对单位并处二万元以上十万元以下罚款，对个人并处三千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十八条第五项规定，擅自在古建筑内储存、堆放易燃、易爆、剧毒、放射性和腐蚀性等危险物品的，依照有关危险物品安全管理的法律、行政法规的规定予以处罚；构成犯罪的，依照刑法有关规定追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d8df5b731ae0_36 := inBand 2000000 10000000
theorem rule_d8df5b731ae0_36 (fen : Nat) :
    check_d8df5b731ae0_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d8df5b731ae0_36 1999999, check_d8df5b731ae0_36 2000000, check_d8df5b731ae0_36 10000000, check_d8df5b731ae0_36 10000001) =
    (false, true, true, false) := by decide

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文
第三十七条　违反本条例第二十九条规定，擅自在古建筑保护范围内进行古建筑维修之外的其他建设工程或者爆破、钻探、挖掘等作业的，由文化旅游主管部门责令改正，造成严重后果的，处五万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d8df5b731ae0_37 := inBand 5000000 20000000
theorem rule_d8df5b731ae0_37 (fen : Nat) :
    check_d8df5b731ae0_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d8df5b731ae0_37 4999999, check_d8df5b731ae0_37 5000000, check_d8df5b731ae0_37 20000000, check_d8df5b731ae0_37 20000001) =
    (false, true, true, false) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第二十一条　实施城市化管理区域内，禁止下列影响市容市貌、环境卫生和道路交通的行为：
（一）在车行道上停留、乞讨、兜售、散发物品；
（二）在指定公共张贴栏之外的场所和设施张贴、写印广告传单；
（三）未经许可在城市道路和公共场地堆放物料、出店经营、搭建亭棚；
（四）其他影响市容市貌、环境卫生和道路交通的行为。
禁止行为 · 「实施城市化管理区域内，禁止下列影响市容市貌、环境卫生和道路交通的行为：」
-/
def check_9ddf1a8e5ec8_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9ddf1a8e5ec8_21 (x1 x2 x3 x4 : Bool) :
    check_9ddf1a8e5ec8_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9ddf1a8e5ec8_21, and_assoc]
example : (check_9ddf1a8e5ec8_21 false false false false, check_9ddf1a8e5ec8_21 false false false true, check_9ddf1a8e5ec8_21 true false false false) =
    (false, true, true) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第二十六条　城市园林绿化应当因地制宜、科学规划。园林绿化工程的设计、建设、管理、养护和更新应当符合相关规范要求，注重景观、生态、游憩、防灾等功能，兼顾城市区域功能和生物多样性。
禁止下列破坏城市园林绿化的行为：
（一）损害、砍伐、擅自移植古树名木；
（二）损害、擅自砍伐绿化树木，损坏、擅自挖掘花坛、绿篱、草坪等花草植被；
（三）污损建筑小品、雕塑等景观设施；
（四）在城市绿地、风景林地堆放物料，倾倒垃圾、化学物品以及液化气残渣；
（五）在城市绿地内设摊经营；
（六）其他破坏城市园林绿化的行为。
禁止行为 · 「禁止下列破坏城市园林绿化的行为：」
-/
def check_9ddf1a8e5ec8_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9ddf1a8e5ec8_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9ddf1a8e5ec8_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9ddf1a8e5ec8_26, and_assoc]
example : (check_9ddf1a8e5ec8_26 false false false false false false, check_9ddf1a8e5ec8_26 false false false false false true, check_9ddf1a8e5ec8_26 true false false false false false) =
    (false, true, true) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第二十七条　城市公园和风景区应当做到环境优美、设施完善、管理规范。
在城市公园和风景区水域，禁止下列行为：
（一）清洗车辆、衣服、拖把等物品；
（二）擅自放养家禽家畜；
（三）擅自种植、采挖水生植物；
（四）在禁止区域游泳、垂钓；
（五）猎捕鸟兽或者以毒杀、电杀等灭绝性方式捕捞鱼类及其他水生动物；
（六）投放对生态环境可能产生不良影响的动物；
（七）其他影响水域生态、环境卫生和安全的行为。
禁止行为 · 「在城市公园和风景区水域，禁止下列行为：」
-/
def check_9ddf1a8e5ec8_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9ddf1a8e5ec8_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9ddf1a8e5ec8_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9ddf1a8e5ec8_27, and_assoc]
example : (check_9ddf1a8e5ec8_27 false false false false false false false, check_9ddf1a8e5ec8_27 false false false false false false true, check_9ddf1a8e5ec8_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第三十六条　住宅小区内禁止下列行为：
（一）装修过程中擅自变动房屋建筑主体和承重结构；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）违反法律、法规和管理规约，以及未经有利害关系的业主同意，改变建筑物及其附属设施的用途；
（四）擅自改变房屋外观；
（五）堆放易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质；
（六）违反规定饲养动物；
（七）在绿化场地种植蔬菜等农作物；
（八）法律、法规禁止的其他行为。
禁止行为 · 「住宅小区内禁止下列行为：」
-/
def check_9ddf1a8e5ec8_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9ddf1a8e5ec8_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9ddf1a8e5ec8_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9ddf1a8e5ec8_36, and_assoc]
example : (check_9ddf1a8e5ec8_36 false false false false false false false false, check_9ddf1a8e5ec8_36 false false false false false false false true, check_9ddf1a8e5ec8_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第五十七条　违反本条例第二十六条第二款第一项规定，由城市管理行政主管部门进行处罚。损害古树名木的，处一千元以上五千元以下罚款；砍伐、擅自移植古树名木，或者致使古树名木死亡的，处古树名木价值一倍以上五倍以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十六条第二款第二项、第三项、第四项、第五项规定，破坏城市园林绿化及设施的，由城市管理行政主管部门责令限期改正，赔偿损失，可以处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9ddf1a8e5ec8_57 := inBand 100000 500000
theorem rule_9ddf1a8e5ec8_57 (fen : Nat) :
    check_9ddf1a8e5ec8_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9ddf1a8e5ec8_57 99999, check_9ddf1a8e5ec8_57 100000, check_9ddf1a8e5ec8_57 500000, check_9ddf1a8e5ec8_57 500001) =
    (false, true, true, false) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第五十八条　违反本条例第二十七条第二款第一项、第二项、第三项、第四项规定，在城市公园和风景区水域清洗车辆、衣服、拖把等物品，擅自放养家禽家畜，擅自种植、采挖水生植物，或者在禁止区域游泳、垂钓的，由城市管理行政主管部门责令停止违法行为，可以给予警告，并可以对个人处二百元以下罚款；对单位处一千元以下罚款。
违反本条例第二十七条第二款第五项规定，在城市公园和风景区水域猎捕鸟兽或者以毒杀、电杀等灭绝性方式捕捞鱼类及其他水生动物的，由城市管理行政主管部门没收猎获物、猎捕工具和违法所得，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9ddf1a8e5ec8_58 := inBand 50000 200000
theorem rule_9ddf1a8e5ec8_58 (fen : Nat) :
    check_9ddf1a8e5ec8_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9ddf1a8e5ec8_58 49999, check_9ddf1a8e5ec8_58 50000, check_9ddf1a8e5ec8_58 200000, check_9ddf1a8e5ec8_58 200001) =
    (false, true, true, false) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第五十九条　违反本条例第三十条第三款规定，个人擅自倾倒、抛撒、丢弃、遗撒、堆放、焚烧生活垃圾的，由城市管理行政主管部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9ddf1a8e5ec8_59 := inBand 10000 100000
theorem rule_9ddf1a8e5ec8_59 (fen : Nat) :
    check_9ddf1a8e5ec8_59 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9ddf1a8e5ec8_59 9999, check_9ddf1a8e5ec8_59 10000, check_9ddf1a8e5ec8_59 100000, check_9ddf1a8e5ec8_59 100001) =
    (false, true, true, false) := by decide

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文
第十八条　违反本条例第十一条第一款、第二款、第三款规定，将疫木调出疫区的，或者将松科植物及其制品调入重点区域的，或者在每年的4月1日至10月31日期间，将松科植物及其制品运经重点区域的，由林业行政主管部门封存、没收、销毁松科植物及其制品，或者责令停止调运、改变用途，处以五千元以上二万元以下罚款。
违反本条例第十一条第四款规定，非法经营、加工、利用疫木的，由林业行政主管部门责令改正，没收违法所得；拒不改正或者造成疫木流失的，处以一万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_18ad8f5e61a1_18 := inBand 500000 2000000
theorem rule_18ad8f5e61a1_18 (fen : Nat) :
    check_18ad8f5e61a1_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_18ad8f5e61a1_18 499999, check_18ad8f5e61a1_18 500000, check_18ad8f5e61a1_18 2000000, check_18ad8f5e61a1_18 2000001) =
    (false, true, true, false) := by decide

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文
第十九条　违反本条例第十二条第一款规定，未取得《植物检疫证书》调运松科植物及其制品的，由县级林检机构责令改正，没收违法所得，可以处以五千元以上二万元以下罚款，可以封存、没收、销毁松科植物及其制品或者责令改变用途。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_18ad8f5e61a1_19 := inBand 500000 2000000
theorem rule_18ad8f5e61a1_19 (fen : Nat) :
    check_18ad8f5e61a1_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_18ad8f5e61a1_19 499999, check_18ad8f5e61a1_19 500000, check_18ad8f5e61a1_19 2000000, check_18ad8f5e61a1_19 2000001) =
    (false, true, true, false) := by decide

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文
第二十四条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_18ad8f5e61a1_24 := reached 20221101
theorem rule_18ad8f5e61a1_24 (d : Nat) (h : check_18ad8f5e61a1_24 d) (later : Nat) (le : d ≤ later) :
    check_18ad8f5e61a1_24 later := reached_later h le
example : ¬ check_18ad8f5e61a1_24 20221031 ∧ check_18ad8f5e61a1_24 20221101 := by
  unfold check_18ad8f5e61a1_24 reached
  decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第三十三条　违反本条例第十四条第三款、第二十一条第一款规定，在禁采区或者禁采期从事采砂活动，或者未取得河道采砂许可证在河道管理范围内采砂的，由水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上五倍以下罚款；货值金额不足十万元的，并处二十万元以上五十万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_5d04df693b27_33 := inBand 20000000 50000000
theorem rule_5d04df693b27_33 (fen : Nat) :
    check_5d04df693b27_33 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_5d04df693b27_33 19999999, check_5d04df693b27_33 20000000, check_5d04df693b27_33 50000000, check_5d04df693b27_33 50000001) =
    (false, true, true, false) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第三十四条　违反本条例第二十二条规定，伪造、变造、涂改或者转让河道采砂许可证的，由水行政主管部门予以吊销或者收缴，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5d04df693b27_34 := inBand 5000000 10000000
theorem rule_5d04df693b27_34 (fen : Nat) :
    check_5d04df693b27_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5d04df693b27_34 4999999, check_5d04df693b27_34 5000000, check_5d04df693b27_34 10000000, check_5d04df693b27_34 10000001) =
    (false, true, true, false) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第三十五条　违反本条例第二十三条规定，有下列行为之一的，由水行政主管部门责令停止违法行为，并按照下列规定处罚：
（一）违反第一项规定，未按照河道采砂许可证规定的要求采砂的，没收违法开采的砂石和违法所得，并处违法开采的砂石货值金额一倍以上二倍以下罚款；情节严重的，没收违法开采的砂石和违法所得以及采砂船舶、设备、工具，吊销河道采砂许可证，并处违法开采的砂石货值金额二倍以上五倍以下罚款，货值金额不足十万元的，并处二十万元以上五十万元以下罚款。超范围、超高程开采等影响防洪安全、通航安全和涉河工程安全的，责令对作业现场进行清理、修复或者采取其他补救措施；逾期未清理、修复，经催告仍不清理、修复的，可以代为清理、修复，所需费用由责任者承担。
（二）违反第三项规定，未随采随运，擅自在河道内设置砂场、堆积砂石或者废弃物的，责令恢复原状，清除在河道内堆积的砂石、废弃物或者采取其他补救措施；逾期未清除、清理、平整，经催告仍不清除、清理、平整影响河道安全的，可以代为清除、清理、平整，所需费用由责任者承担，并处五万元以上十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_5d04df693b27_35 := inBand 20000000 50000000
theorem rule_5d04df693b27_35 (fen : Nat) :
    check_5d04df693b27_35 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_5d04df693b27_35 19999999, check_5d04df693b27_35 20000000, check_5d04df693b27_35 50000000, check_5d04df693b27_35 50000001) =
    (false, true, true, false) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第三十六条　违反本条例第二十七条第一款规定，没有合法来源单证装运、收购、销售河道砂石的，由市或者县、区人民政府有关部门责令停止违法行为，没收违法装运、收购、销售的砂石和违法所得，并处二万元以上五万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_5d04df693b27_36 := inBand 2000000 5000000
theorem rule_5d04df693b27_36 (fen : Nat) :
    check_5d04df693b27_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_5d04df693b27_36 1999999, check_5d04df693b27_36 2000000, check_5d04df693b27_36 5000000, check_5d04df693b27_36 5000001) =
    (false, true, true, false) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第三十九条　各级人民政府和有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）不执行已批准的河道采砂规划，擅自修改河道采砂规划或者违反河道采砂规划批准采砂的；
（二）不按照规定实施河道采砂许可或者核签河道砂石合法来源单证等其他有关证件的；
（三）不依法履行管理和监督职责，造成河道采砂秩序混乱或者发生重大安全责任事故的；
（四）违反国家规定参与河道采砂经营活动或者纵容、包庇河道采砂违法行为的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府和有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5d04df693b27_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5d04df693b27_39 (x1 x2 x3 x4 x5 : Bool) :
    check_5d04df693b27_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5d04df693b27_39, and_assoc]
example : (check_5d04df693b27_39 false false false false false, check_5d04df693b27_39 false false false false true, check_5d04df693b27_39 true false false false false) =
    (false, true, true) := by decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文
第二十八条　违反本条例第十五条第二款规定，施工单位有下列行为之一的，由城市管理行政主管部门责令限期改正，并按照下列规定处罚：
（一）不按照工程设计图纸或者施工技术标准进行施工的，处工程合同价款百分之二以上百分之四以下的罚款；
（二）未对使用的建筑材料、建筑构配件和设备进行检验的，处十万元以上二十万元以下罚款。
前款行为情节严重的，由有关机关依照法律法规予以处罚。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_6f9b970f7a58_28 := inBand 10000000 20000000
theorem rule_6f9b970f7a58_28 (fen : Nat) :
    check_6f9b970f7a58_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_6f9b970f7a58_28 9999999, check_6f9b970f7a58_28 10000000, check_6f9b970f7a58_28 20000000, check_6f9b970f7a58_28 20000001) =
    (false, true, true, false) := by decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文
第二十九条　违反本条例第十七条规定，建设单位在建设工程项目竣工后，有下列行为之一的，由城市管理行政主管部门责令限期改正，并按照下列规定处罚：
（一）未组织勘察、设计、施工、工程监理等有关单位进行竣工验收，擅自交付使用的，处工程合同价款百分之二以上百分之四以下罚款；
（二）未将竣工验收报告依法报备的，处二十万元以上五十万元以下罚款。
任一情形 · 「违反本条例第十七条规定，建设单位在建设工程项目竣工后，有下列行为之一的，由城市管理行政主管部门责令限期改正，并按照下列规定处罚：」
-/
def check_6f9b970f7a58_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6f9b970f7a58_29 (x1 x2 : Bool) :
    check_6f9b970f7a58_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6f9b970f7a58_29]
example : (check_6f9b970f7a58_29 false false, check_6f9b970f7a58_29 false true, check_6f9b970f7a58_29 true false) =
    (false, true, true) := by decide

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文
第十六条　违反本条例第五条、第六条、第七条第一款、第八条第一款或者第九条规定，在禁放区域、禁放场所或者重污染天气预警期间燃放烟花爆竹，或者违反燃放烟花爆竹安全规定的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1295ef560f3e_16 := inBand 10000 50000
theorem rule_1295ef560f3e_16 (fen : Nat) :
    check_1295ef560f3e_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1295ef560f3e_16 9999, check_1295ef560f3e_16 10000, check_1295ef560f3e_16 50000, check_1295ef560f3e_16 50001) =
    (false, true, true, false) := by decide

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文
第十七条　违反本条例第十条第二款规定，在禁放区域、禁放场所经营烟花爆竹的，由安全生产监督管理部门责令停止违法行为，对批发企业和无经营许可证的零售经营者处两万元以上十万元以下罚款，对有经营许可证的零售经营者处一千元以上五千元以下罚款，并没收违法经营物品和违法所得。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_1295ef560f3e_17 := inBand 2000000 10000000
theorem rule_1295ef560f3e_17 (fen : Nat) :
    check_1295ef560f3e_17 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1295ef560f3e_17 1999999, check_1295ef560f3e_17 2000000, check_1295ef560f3e_17 10000000, check_1295ef560f3e_17 10000001) =
    (false, true, true, false) := by decide

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文
第十八条　批发企业违反本条例第十一条第一款规定，在烟花爆竹经营许可证载明的场所以外储存烟花爆竹的，由安全生产监督管理部门责令其限期改正，处五千元以上三万元以下罚款。
零售经营者违反本条例第十一条第二款规定，存放的烟花爆竹数量超过零售许可证载明数量的，由安全生产监督管理部门责令其限期改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1295ef560f3e_18 := inBand 100000 500000
theorem rule_1295ef560f3e_18 (fen : Nat) :
    check_1295ef560f3e_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1295ef560f3e_18 99999, check_1295ef560f3e_18 100000, check_1295ef560f3e_18 500000, check_1295ef560f3e_18 500001) =
    (false, true, true, false) := by decide

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文
第二十条　行政管理部门及其工作人员有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）对不符合法定条件的烟花爆竹经营申请予以许可的；
（二）对违法经营、燃放烟花爆竹的行为不依法查处的；
（三）对举报不受理或者不及时处理的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「行政管理部门及其工作人员有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1295ef560f3e_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1295ef560f3e_20 (x1 x2 x3 x4 : Bool) :
    check_1295ef560f3e_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1295ef560f3e_20, and_assoc]
example : (check_1295ef560f3e_20 false false false false, check_1295ef560f3e_20 false false false true, check_1295ef560f3e_20 true false false false) =
    (false, true, true) := by decide

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文
第二十四条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_1d40e6196a55_24 := reached 20231101
theorem rule_1d40e6196a55_24 (d : Nat) (h : check_1d40e6196a55_24 d) (later : Nat) (le : d ≤ later) :
    check_1d40e6196a55_24 later := reached_later h le
example : ¬ check_1d40e6196a55_24 20231031 ∧ check_1d40e6196a55_24 20231101 := by
  unfold check_1d40e6196a55_24 reached
  decide

end LocalLaw.Supplement
