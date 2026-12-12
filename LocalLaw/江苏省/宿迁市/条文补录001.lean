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

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文
第四十条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_9dd47e6b6c41_40 := reached 20240301
theorem rule_9dd47e6b6c41_40 (d : Nat) (h : check_9dd47e6b6c41_40 d) (later : Nat) (le : d ≤ later) :
    check_9dd47e6b6c41_40 later := reached_later h le
example : ¬ check_9dd47e6b6c41_40 20240229 ∧ check_9dd47e6b6c41_40 20240301 := by
  unfold check_9dd47e6b6c41_40 reached
  decide

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文
第二十条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_a7fbb1ecba24_20 := reached 20260201
theorem rule_a7fbb1ecba24_20 (d : Nat) (h : check_a7fbb1ecba24_20 d) (later : Nat) (le : d ≤ later) :
    check_a7fbb1ecba24_20 later := reached_later h le
example : ¬ check_a7fbb1ecba24_20 20260131 ∧ check_a7fbb1ecba24_20 20260201 := by
  unfold check_a7fbb1ecba24_20 reached
  decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第十九条　业主委员会应当自选举产生之日起三十日内，持业主大会通过的相关文件和资料到街道办事处（乡镇人民政府）办理备案手续。
文件和资料齐全的，街道办事处（乡镇人民政府）应当在五个工作日内出具书面备案证明。街道办事处（乡镇人民政府）应当将备案的相关文件和资料抄送县（区）物业管理行政主管部门、公安机关、居（村）民委员会。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_9df7081475d8_19 := remaining .day 30
theorem rule_9df7081475d8_19 (used : Nat) :
    (∃ r : Int, check_9df7081475d8_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9df7081475d8_19 .day 29, check_9df7081475d8_19 .day 30, check_9df7081475d8_19 .day 31, check_9df7081475d8_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第二十二条　业主委员会应当自换届改选小组成立之日起十日内，将其保管的有关财务凭证、业主名册、会议纪要等档案资料、印章及其他属于业主大会所有的财物移交街道办事处（乡镇人民政府）保管。业主大会、业主委员会依法需要使用上述资料物品的，街道办事处（乡镇人民政府）应当及时提供。
街道办事处（乡镇人民政府）自新一届业主委员会选举产生并办理换届备案手续后十日内，将其保管的材料物品移交新一届业主委员会。
资料物品的移交、保管、使用应当办理有关确认手续。业主委员会不移交材料物品的，由街道办事处（乡镇人民政府）责令其限期移交。
日数余量 · 「自换届改选小组成立之日起十日内」
-/
def check_9df7081475d8_22 := remaining .day 10
theorem rule_9df7081475d8_22 (used : Nat) :
    (∃ r : Int, check_9df7081475d8_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9df7081475d8_22 .day 9, check_9df7081475d8_22 .day 10, check_9df7081475d8_22 .day 11, check_9df7081475d8_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第二十四条　物业管理区域内有下列情形之一的，可以成立物业管理委员会，作为物业管理的临时机构，代行业主大会和业主委员会职责：
（一）不具备本条例第十条规定的成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经街道办事处（乡镇人民政府）指导后仍然不能成立的；
（三）业主委员会长期无法正常开展工作，需要重新选举，经街道办事处（乡镇人民政府）多次指导后仍然不能选举产生新一届业主委员会的。
任一情形 · 「物业管理区域内有下列情形之一的，可以成立物业管理委员会，作为物业管理的临时机构，代行业主大会和业主委员会职责：」
-/
def check_9df7081475d8_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9df7081475d8_24 (x1 x2 x3 : Bool) :
    check_9df7081475d8_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9df7081475d8_24, and_assoc]
example : (check_9df7081475d8_24 false false false, check_9df7081475d8_24 false false true, check_9df7081475d8_24 true false false) =
    (false, true, true) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第二十六条　物业管理委员会自成立之日起十日内，街道办事处（乡镇人民政府）应当将成立情况书面告知县（区）物业管理行政主管部门。
物业管理委员会自新一届业主委员会产生或者原业主委员会恢复履行职责之日起停止履行职责，自动解散。
日数余量 · 「自成立之日起十日内」
-/
def check_9df7081475d8_26 := remaining .day 10
theorem rule_9df7081475d8_26 (used : Nat) :
    (∃ r : Int, check_9df7081475d8_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9df7081475d8_26 .day 9, check_9df7081475d8_26 .day 10, check_9df7081475d8_26 .day 11, check_9df7081475d8_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第二十九条　一个物业管理区域内有下列情形之一的，经县（区）物业管理行政主管部门批准，建设单位可以采取协议方式选聘物业服务企业：
（一）多层住宅总建筑面积少于三万平方米；
（二）多层、高层混合住宅总建筑面积少于二万平方米；
（三）只有高层住宅且总建筑面积少于一万平方米；
（四）投标人少于三人。
任一情形 · 「一个物业管理区域内有下列情形之一的，经县（区）物业管理行政主管部门批准，建设单位可以采取协议方式选聘物业服务企业：」
-/
def check_9df7081475d8_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9df7081475d8_29 (x1 x2 x3 x4 : Bool) :
    check_9df7081475d8_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9df7081475d8_29, and_assoc]
example : (check_9df7081475d8_29 false false false false, check_9df7081475d8_29 false false false true, check_9df7081475d8_29 true false false false) =
    (false, true, true) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第三十条　物业服务企业应当自与建设单位签定前期物业服务合同之日起十五日内，持下列资料向县（区）物业管理行政主管部门备案：
（一）中标通知书或者物业管理行政主管部门同意采取协议方式确定物业服务企业的文件；
（二）物业服务合同；
（三）企业营业执照；
（四）法律、法规规定的其他资料。
县（区）物业管理行政主管部门应当将备案的相关资料抄送街道办事处（乡镇人民政府）。
日数余量 · 「自与建设单位签定前期物业服务合同之日起十五日内」
-/
def check_9df7081475d8_30 := remaining .day 15
theorem rule_9df7081475d8_30 (used : Nat) :
    (∃ r : Int, check_9df7081475d8_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9df7081475d8_30 .day 14, check_9df7081475d8_30 .day 15, check_9df7081475d8_30 .day 16, check_9df7081475d8_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第三十七条　物业服务企业应当自物业交接完成之日起三十日内，向县（区）物业管理行政主管部门办理承接查验备案手续，并将物业承接查验情况在物业管理区域内显著位置公告。
县（区）物业管理行政主管部门应当将承接查验备案相关资料抄送街道办事处（乡镇人民政府）。
日数余量 · 「自物业交接完成之日起三十日内」
-/
def check_9df7081475d8_37 := remaining .day 30
theorem rule_9df7081475d8_37 (used : Nat) :
    (∃ r : Int, check_9df7081475d8_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9df7081475d8_37 .day 29, check_9df7081475d8_37 .day 30, check_9df7081475d8_37 .day 31, check_9df7081475d8_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第三十九条　物业承接查验档案资料属于全体业主所有，物业服务企业应当妥善保管。前期物业服务合同期限届满或者终止的，物业服务企业应当自合同期满或者终止之日起十日内，在县（区）物业管理行政主管部门、街道办事处（乡镇人民政府）的监督确认下向业主委员会或者新选聘的物业服务企业移交物业承接查验档案资料。
日数余量 · 「自合同期满或者终止之日起十日内」
-/
def check_9df7081475d8_39 := remaining .day 10
theorem rule_9df7081475d8_39 (used : Nat) :
    (∃ r : Int, check_9df7081475d8_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9df7081475d8_39 .day 9, check_9df7081475d8_39 .day 10, check_9df7081475d8_39 .day 11, check_9df7081475d8_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第四十九条　物业服务企业不得有下列行为：
（一）减少专业人员数量和物业服务面积，物业服务的质量达不到物业服务合同约定的标准；
（二）将一个物业管理区域内的全部物业管理业务一并委托给第三人或者将全部物业管理业务支解后分别转委托给第三人；
（三）挪用住宅专项维修资金；
（四）擅自改变物业服务用房用途；
（五）擅自改变物业管理区域内按照规划建设的公共建筑和公共设施用途；
（六）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
（七）擅自利用物业共用部位、共用设施设备进行经营；
（八）与物业管理招标人或者其他物业管理投标人相互串通，以不正当手段谋取中标；
（九）法律、法规禁止的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_9df7081475d8_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9df7081475d8_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9df7081475d8_49 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9df7081475d8_49, and_assoc]
example : (check_9df7081475d8_49 false false false false false false false false false, check_9df7081475d8_49 false false false false false false false false true, check_9df7081475d8_49 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第七十条　发生下列危及房屋安全和人身财产安全的紧急情况，需要立即进行维修和更新、改造的，业主大会或者业主委员会可以申请使用住宅专项维修资金，提出应急处置方案，经住宅专项维修资金代管部门复核后进行应急处置：
（一）电梯以及消防设施故障；
（二）屋面、外墙渗漏；
（三）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍；
（四）二次供水水泵运行中断，但专业经营单位负责二次供水水泵设备维修、养护的除外；
（五）楼顶、楼体外立面存在脱落危险；
（六）其他危及房屋安全和人身财产安全的紧急情况。
住宅专项维修资金代管部门应当自收到应急维修资金使用书面申请之日起五个工作日内完成复核。应急维修工程竣工验收后，应当将使用维修资金总额及业主分摊情况在物业管理区域内显著位置公示。
住宅专项维修资金代管部门应当方便快捷地处理应急维修事项，加强监督管理，保障资金安全。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起五个工作日内」
-/
def check_9df7081475d8_70 := remaining .workday 5
theorem rule_9df7081475d8_70 (used : Nat) :
    (∃ r : Int, check_9df7081475d8_70 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9df7081475d8_70 .workday 4, check_9df7081475d8_70 .workday 5, check_9df7081475d8_70 .workday 6, check_9df7081475d8_70 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第七十二条　建设单位违反本条例第十一条第一款规定，未按照相关标准将首次业主大会筹备经费交至专有账户的，由物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9df7081475d8_72 := inBand 5000000 10000000
theorem rule_9df7081475d8_72 (fen : Nat) :
    check_9df7081475d8_72 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9df7081475d8_72 4999999, check_9df7081475d8_72 5000000, check_9df7081475d8_72 10000000, check_9df7081475d8_72 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第七十三条　建设单位违反本条例第三十五条第三款规定，未报送承接查验结果等相关资料的，由物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_9df7081475d8_73 := inBand 5000000 20000000
theorem rule_9df7081475d8_73 (fen : Nat) :
    check_9df7081475d8_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9df7081475d8_73 4999999, check_9df7081475d8_73 5000000, check_9df7081475d8_73 20000000, check_9df7081475d8_73 20000001) =
    (false, true, true, false) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第七十四条　物业服务企业违反本条例第三十七条第一款规定，未将物业承接查验情况在物业管理区域内显著位置公告的，由物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9df7081475d8_74 := inBand 1000000 10000000
theorem rule_9df7081475d8_74 (fen : Nat) :
    check_9df7081475d8_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9df7081475d8_74 999999, check_9df7081475d8_74 1000000, check_9df7081475d8_74 10000000, check_9df7081475d8_74 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第七十六条　物业服务企业违反本条例第四十七条规定，未按照规定办理移交手续或者未移交资料的，由物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9df7081475d8_76 := inBand 5000000 10000000
theorem rule_9df7081475d8_76 (fen : Nat) :
    check_9df7081475d8_76 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9df7081475d8_76 4999999, check_9df7081475d8_76 5000000, check_9df7081475d8_76 10000000, check_9df7081475d8_76 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第七十七条　物业服务企业违反本条例第四十九条第一项规定，减少专业人员数量和物业服务面积，物业服务的质量、等级达不到物业服务合同约定的标准的，由物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
物业服务企业违反本条例第四十九条第二项至第七项规定，由物业管理行政主管部门依照国务院《物业管理条例》的规定处罚。
物业服务企业违反本条例第四十九条第八项规定，与物业管理招标人或者其他物业管理投标人相互串通，以不正当手段谋取中标的，中标无效，依照招标投标法律、法规的规定处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9df7081475d8_77 := inBand 1000000 5000000
theorem rule_9df7081475d8_77 (fen : Nat) :
    check_9df7081475d8_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9df7081475d8_77 999999, check_9df7081475d8_77 1000000, check_9df7081475d8_77 5000000, check_9df7081475d8_77 5000001) =
    (false, true, true, false) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第七十八条　物业服务企业违反本条例第六十二条第二款规定，未将公共收益和预收的物业公共服务费存入银行专用账户的，由物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_9df7081475d8_78 := inBand 5000000 20000000
theorem rule_9df7081475d8_78 (fen : Nat) :
    check_9df7081475d8_78 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9df7081475d8_78 4999999, check_9df7081475d8_78 5000000, check_9df7081475d8_78 20000000, check_9df7081475d8_78 20000001) =
    (false, true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第九条　个人在重点管理区内饲养犬只的，每户限养一只，提倡饲养绝育犬；在一般管理区内饲养大型犬、烈性犬的，应当实行拴养或者圈养。重点管理区内准养的犬只繁殖幼犬的，养犬人应当在幼犬出生之日起九十日内将超出限养数量的犬只自行妥善处置或者送交犬只留检机构。
大型犬标准和烈性犬名录由市公安机关会同市农业农村主管部门确定，及时向社会公布，并根据情况适时调整。
日数余量 · 「九十日内」
-/
def check_c80d78761488_9 := remaining .day 90
theorem rule_c80d78761488_9 (used : Nat) :
    (∃ r : Int, check_c80d78761488_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_c80d78761488_9 .day 89, check_c80d78761488_9 .day 90, check_c80d78761488_9 .day 91, check_c80d78761488_9 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十一条　本市实行犬只狂犬病强制免疫制度。养犬人应当按照下列规定按时为犬只接种狂犬病疫苗：
（一）幼犬自出生满三个月之日起三十日内接种；
（二）已免疫犬只在免疫有效期届满前接种；
（三）其他犬只自养犬人取得犬只之日起三十日内接种。
犬只应当在具有相关资质的动物诊疗机构、动物防疫社会化服务组织接种狂犬病疫苗，并取得狂犬病免疫证明。农业农村主管部门应当定期公布动物诊疗机构、动物防疫社会化服务组织名单，指导、监督上述机构和组织建立犬只免疫档案。
日数余量 · 「自出生满三个月之日起三十日内」
-/
def check_c80d78761488_11 := remaining .day 30
theorem rule_c80d78761488_11 (used : Nat) :
    (∃ r : Int, check_c80d78761488_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c80d78761488_11 .day 29, check_c80d78761488_11 .day 30, check_c80d78761488_11 .day 31, check_c80d78761488_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十二条　本市实行犬只登记管理制度。养犬人应当在取得犬只狂犬病免疫证明之日起十日内，向公安机关申请办理养犬登记。
市公安机关应当公布养犬登记办理场所，建立全市统一的养犬管理服务信息系统，为养犬登记、报备，犬只免疫、检疫等提供便利。农业农村、城市管理等部门以及乡镇人民政府、街道办事处应当将养犬管理相关信息录入养犬管理服务信息系统，实现信息共享和可追溯管理。
日数余量 · 「十日内」
-/
def check_c80d78761488_12 := remaining .day 10
theorem rule_c80d78761488_12 (used : Nat) :
    (∃ r : Int, check_c80d78761488_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c80d78761488_12 .day 9, check_c80d78761488_12 .day 10, check_c80d78761488_12 .day 11, check_c80d78761488_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十六条　养犬登记有效期根据犬只狂犬病免疫有效期确定。期满需要继续养犬的，养犬人应当在登记有效期届满前三十日内凭有效的犬只狂犬病免疫证明申请办理延续登记。
养犬人、养犬地址发生变更的，养犬人应当在变更之日起十五日内申请办理变更登记。
犬只遗失、死亡或者放弃饲养的，养犬人应当自上述情形发生之日起十五日内申请办理注销登记。
日数余量 · 「自上述情形发生之日起十五日内」
-/
def check_c80d78761488_16 := remaining .day 15
theorem rule_c80d78761488_16 (used : Nat) :
    (∃ r : Int, check_c80d78761488_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c80d78761488_16 .day 14, check_c80d78761488_16 .day 15, check_c80d78761488_16 .day 16, check_c80d78761488_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第二十五条　违反本条例第十一条第一款规定，养犬人未按照规定按时为犬只接种狂犬病疫苗的，由农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由养犬人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c80d78761488_25 := inBand 100000 500000
theorem rule_c80d78761488_25 (fen : Nat) :
    check_c80d78761488_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c80d78761488_25 99999, check_c80d78761488_25 100000, check_c80d78761488_25 500000, check_c80d78761488_25 500001) =
    (false, true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第二十七条　违反本条例第十八条第一款规定，养犬人有下列行为之一的，由公安机关按照下列规定处罚：
（一）干扰他人正常工作、生活，或者放任、驱使犬只恐吓、伤害他人的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
（二）在公共楼道、楼顶、架空层、消防连廊、地下车库、开放式露台等建筑物共有部分饲养犬只的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
（三）遗弃或者虐待犬只的，处五百元以上二千元以下罚款；虐待犬只造成恶劣影响的，吊销养犬登记证，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c80d78761488_27 := inBand 20000 100000
theorem rule_c80d78761488_27 (fen : Nat) :
    check_c80d78761488_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c80d78761488_27 19999, check_c80d78761488_27 20000, check_c80d78761488_27 100000, check_c80d78761488_27 100001) =
    (false, true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第二十八条　违反本条例第十九条第一款规定，在重点管理区内未采取有效措施导致犬只自行出户的，由公安机关责令改正；拒不改正的，处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c80d78761488_28 := inBand 5000 20000
theorem rule_c80d78761488_28 (fen : Nat) :
    check_c80d78761488_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c80d78761488_28 4999, check_c80d78761488_28 5000, check_c80d78761488_28 20000, check_c80d78761488_28 20001) =
    (false, true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第二十九条　养犬人有下列行为之一的，由公安机关责令改正；拒不改正的，处五十元以上二百元以下罚款：
（一）违反本条例第十九条第二款第一项至第三项规定，携带犬只外出未为犬只佩戴犬牌，或者未按照规定采取牵引带（链）牵引、戴犬嘴套、怀抱、装入犬袋犬笼等安全措施的；
（二）违反本条例第二十条第一款规定，携犬进入禁止区域的；
（三）违反本条例第二十条第四款规定，在禁止区域或者禁止时间携犬进入的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c80d78761488_29 := inBand 5000 20000
theorem rule_c80d78761488_29 (fen : Nat) :
    check_c80d78761488_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c80d78761488_29 4999, check_c80d78761488_29 5000, check_c80d78761488_29 20000, check_c80d78761488_29 20001) =
    (false, true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第三十条　违反本条例第十九条第二款第四项规定，在实施城市市容和环境卫生管理的区域携犬只外出未即时清理犬只粪便等排泄物的，由城市管理主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c80d78761488_30 := inBand 5000 20000
theorem rule_c80d78761488_30 (fen : Nat) :
    check_c80d78761488_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c80d78761488_30 4999, check_c80d78761488_30 5000, check_c80d78761488_30 20000, check_c80d78761488_30 20001) =
    (false, true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第三十一条　违反本条例第二十一条第一款规定，从事犬只经营活动影响市容环境卫生的，由城市管理主管部门依照市容管理有关法律、法规处罚。
违反本条例第二十一条第二款规定，在重点管理区内销售大型犬、烈性犬的，由市场监督管理主管部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_c80d78761488_31 := inBand 200000 1000000
theorem rule_c80d78761488_31 (fen : Nat) :
    check_c80d78761488_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c80d78761488_31 199999, check_c80d78761488_31 200000, check_c80d78761488_31 1000000, check_c80d78761488_31 1000001) =
    (false, true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第三十六条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_c80d78761488_36 := reached 20250701
theorem rule_c80d78761488_36 (d : Nat) (h : check_c80d78761488_36 d) (later : Nat) (le : d ≤ later) :
    check_c80d78761488_36 later := reached_later h le
example : ¬ check_c80d78761488_36 20250630 ∧ check_c80d78761488_36 20250701 := by
  unfold check_c80d78761488_36 reached
  decide

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文
第二十七条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_29418b13b1a1_27 := reached 20260601
theorem rule_29418b13b1a1_27 (d : Nat) (h : check_29418b13b1a1_27 d) (later : Nat) (le : d ≤ later) :
    check_29418b13b1a1_27 later := reached_later h le
example : ¬ check_29418b13b1a1_27 20260531 ∧ check_29418b13b1a1_27 20260601 := by
  unfold check_29418b13b1a1_27 reached
  decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第二十九条　违反本条例第十七条第一款第一项规定，农贸市场开办者未按照规定建立健全食品安全管理制度，或者未配备专（兼）职食品安全管理人员、专业技术人员，食用农产品批发市场开办者未配备食品安全总监的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
违反本条例第十七条第一款第二项、第二款规定，农贸市场开办者未查验食用农产品进货凭证和产品质量合格凭证，允许无法提供进货凭证的食用农产品入场销售，或者未经抽样检验或者快速检测合格，允许无承诺达标合格证或者其他产品质量合格凭证的食用农产品入场销售的，由市场监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_713f456be461_29 := inBand 500000 5000000
theorem rule_713f456be461_29 (fen : Nat) :
    check_713f456be461_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_713f456be461_29 499999, check_713f456be461_29 500000, check_713f456be461_29 5000000, check_713f456be461_29 5000001) =
    (false, true, true, false) := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第三十一条　违反本条例第十九条第一款规定，农贸市场开办者有下列情形的，依照下列规定处罚：
（一）未按照规定履行市容环卫责任的，由城市管理部门责令限期改正；逾期不改正的，给予警告，可以并处二百元以上二千元以下罚款。
（二）未按照国家和省相关要求设置生活垃圾分类收集设施设备的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
（三）未设置病媒生物预防控制设施，或者未落实专人负责病媒生物预防控制工作的，由卫生健康部门责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_713f456be461_31 := inBand 20000 200000
theorem rule_713f456be461_31 (fen : Nat) :
    check_713f456be461_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_713f456be461_31 19999, check_713f456be461_31 20000, check_713f456be461_31 200000, check_713f456be461_31 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第三十二条　违反本条例第二十条规定，农贸市场开办者有下列情形的，由市场监督管理部门依照下列规定处罚：
（一）未按照规定实行分区销售的，责令改正；拒不改正的，处五千元以上三万元以下罚款。
（二）未建立或者及时更新场内经营者档案的，责令改正；拒不改正的，处五千元以上三万元以下罚款。
（三）未在显著位置设置公平秤的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_713f456be461_32 := inBand 50000 100000
theorem rule_713f456be461_32 (fen : Nat) :
    check_713f456be461_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_713f456be461_32 49999, check_713f456be461_32 50000, check_713f456be461_32 100000, check_713f456be461_32 100001) =
    (false, true, true, false) := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第三十三条　违反本条例第二十二条规定，场内经营者有下列情形的，依照下列规定处罚：
（一）未按照要求在指定的地点或者区域从事经营活动的，由市场监督管理部门责令限期改正；逾期不改正的，可以处五十元以上二百元以下罚款。
（二）使用不合格的计量器具，造成消费者损失的，由市场监督管理部门责令赔偿损失，没收计量器具和违法所得，可以并处一千元以上二千元以下罚款。
（三）乱泼污水、乱倒垃圾的，由城市管理部门责令改正，采取补救措施，可以给予警告，并可以处二十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_713f456be461_33 := inBand 5000 20000
theorem rule_713f456be461_33 (fen : Nat) :
    check_713f456be461_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_713f456be461_33 4999, check_713f456be461_33 5000, check_713f456be461_33 20000, check_713f456be461_33 20001) =
    (false, true, true, false) := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第三十四条　违反本条例第二十三条第一款规定，农贸市场开办者从事动物或者动物产品经营，不符合规定的动物防疫条件的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_713f456be461_34 := inBand 300000 3000000
theorem rule_713f456be461_34 (fen : Nat) :
    check_713f456be461_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_713f456be461_34 299999, check_713f456be461_34 300000, check_713f456be461_34 3000000, check_713f456be461_34 3000001) =
    (false, true, true, false) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第十五条　立法规划、年度立法计划应当在通过前征求省人民代表大会常务委员会的意见，立法规划应当在每届第一年度，年度立法计划应当在上一年十二月三十一日前，专项立法计划应当在通过之日起十日内书面报送省人民代表大会常务委员会。
立法规划、立法计划在执行过程中作出调整的，应当及时书面报送省人民代表大会常务委员会。
日数余量 · 「十日内」
-/
def check_293e5007a7be_15 := remaining .day 10
theorem rule_293e5007a7be_15 (used : Nat) :
    (∃ r : Int, check_293e5007a7be_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_293e5007a7be_15 .day 9, check_293e5007a7be_15 .day 10, check_293e5007a7be_15 .day 11, check_293e5007a7be_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第六十一条　地方性法规报经批准后，由市人民代表大会常务委员会发布公告予以公布。
地方性法规修改的，应当公布新的法规文本。地方性法规废止的，除由其他地方性法规规定废止该法规的以外，应当发布公告予以公布。
地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《宿迁市人民代表大会常务委员会公报》、宿迁人大网上刊载，并自法规批准之日起十个工作日内将文本在《宿迁日报》上刊载。在《宿迁市人民代表大会常务委员会公报》上刊载的文本为标准文本。
工作日数余量 · 「自法规批准之日起十个工作日内」
-/
def check_293e5007a7be_61 := remaining .workday 10
theorem rule_293e5007a7be_61 (used : Nat) :
    (∃ r : Int, check_293e5007a7be_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_293e5007a7be_61 .workday 9, check_293e5007a7be_61 .workday 10, check_293e5007a7be_61 .workday 11, check_293e5007a7be_61 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第六十五条　市人民代表大会常务委员会对地方性法规的解释，应当在公布后三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_293e5007a7be_65 := remaining .day 30
theorem rule_293e5007a7be_65 (used : Nat) :
    (∃ r : Int, check_293e5007a7be_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_293e5007a7be_65 .day 29, check_293e5007a7be_65 .day 30, check_293e5007a7be_65 .day 31, check_293e5007a7be_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文
第二十九条　违反本条例第十五条第二款规定，建筑施工作业和餐饮、洗浴、车辆维修清洗等产生的污水未经预处理，排入城镇污水管网的，由城镇排水主管部门责令停止违法行为，限期改正，可以处五万元以下罚款；造成严重后果的，吊销污水排入排水管网许可证，并处五万元以上五十万元以下罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_5dc8c9ed18b2_29 := inBand 5000000 50000000
theorem rule_5dc8c9ed18b2_29 (fen : Nat) :
    check_5dc8c9ed18b2_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5dc8c9ed18b2_29 4999999, check_5dc8c9ed18b2_29 5000000, check_5dc8c9ed18b2_29 50000000, check_5dc8c9ed18b2_29 50000001) =
    (false, true, true, false) := by decide

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文
第三十一条　违反本条例第二十一条规定的，由相关行政主管部门按照下列规定处罚：
（一）在河道干流两侧距设计最高水位线五百米范围内设置有毒害的危险化学品专用仓库的，由负有危险化学品安全监督管理职责的部门责令停止建设或者停产停业整顿，限期改正，并处十万元以上五十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；逾期未改正的，处五十万元以上一百万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款。
（二）在河道干流两侧距设计最高水位线五百米范围内从事规模化畜禽养殖的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报市或者县（区）人民政府责令拆除或者关闭。
（三）使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞的，由渔业执法机构没收装置、器具、有毒物质、渔获物和违法所得，并处二十万元以下罚款；情节严重的，并处二十万元以上二百万元以下罚款，没收渔具，吊销捕捞许可证，可以没收船舶。
（四）在河道内围网养殖的，由农业农村主管部门责令限期改正，拆除养殖设施并恢复原状；逾期不改正的，依法强制拆除、代为恢复原状，所需费用由违法者承担。
（五）垂钓时丢弃生活垃圾的，由城市管理部门责令改正、采取补救措施，可以给予警告，并可以处二十元以上二百元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_5dc8c9ed18b2_31 := inBand 10000000 50000000
theorem rule_5dc8c9ed18b2_31 (fen : Nat) :
    check_5dc8c9ed18b2_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5dc8c9ed18b2_31 9999999, check_5dc8c9ed18b2_31 10000000, check_5dc8c9ed18b2_31 50000000, check_5dc8c9ed18b2_31 50000001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文
第十条　禁止在城市快速路管理范围从事下列行为：
（一）擅自占用、挖掘或者进行地下管线穿越作业；
（二）擅自跨越、穿越城市快速路，或者利用附属设施架设、增设管线设施、悬挂物品；
（三）利用桥梁进行带缆、牵拉、吊装等危及桥梁安全的施工作业，铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（四）从事挖沙、采石、取土、倾倒废弃物，或者进行爆破作业及其他危及城市快速路、桥梁、隧道安全的活动；
（五）损坏、涂改、遮挡或者擅自移动附属设施；
（六）法律、法规规定的其他行为。
禁止行为 · 「禁止在城市快速路管理范围从事下列行为：」
-/
def check_e901fc46b3d8_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e901fc46b3d8_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e901fc46b3d8_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e901fc46b3d8_10, and_assoc]
example : (check_e901fc46b3d8_10 false false false false false false, check_e901fc46b3d8_10 false false false false false true, check_e901fc46b3d8_10 true false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文
第十七条　有下列违法行为的，由城市快速路主管部门责令停止违法行为，限期改正，并可以给予以下处罚：
（一）违反本条例第十条第一项、第二项规定，擅自占用、挖掘或者进行地下管线穿越作业，或者擅自跨越、穿越城市快速路，或者利用附属设施架设、增设管线设施、悬挂物品，可能危及城市快速路安全的，可以处三千元以上三万元以下罚款；
（二）违反本条例第十条第三项规定，利用桥梁进行带缆、牵拉、吊装等危及桥梁安全的施工作业，或者铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道的，可以处二万元以上十万元以下罚款；
（三）违反本条例第十条第四项规定，从事挖沙、采石、取土、倾倒废弃物，或者进行爆破作业及其他危及城市快速路、桥梁、隧道安全的活动的，可以处一千元以上三万元以下罚款；
（四）违反本条例第十条第五项规定，损坏、涂改、遮挡或者擅自移动附属设施，可能危及城市快速路安全的，可以处三千元以上三万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e901fc46b3d8_17 := inBand 2000000 10000000
theorem rule_e901fc46b3d8_17 (fen : Nat) :
    check_e901fc46b3d8_17 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e901fc46b3d8_17 1999999, check_e901fc46b3d8_17 2000000, check_e901fc46b3d8_17 10000000, check_e901fc46b3d8_17 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文
第二十一条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_e901fc46b3d8_21 := reached 20251201
theorem rule_e901fc46b3d8_21 (d : Nat) (h : check_e901fc46b3d8_21 d) (later : Nat) (le : d ≤ later) :
    check_e901fc46b3d8_21 later := reached_later h le
example : ¬ check_e901fc46b3d8_21 20251130 ∧ check_e901fc46b3d8_21 20251201 := by
  unfold check_e901fc46b3d8_21 reached
  decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第四十条　禁止下列危害管线安全的行为：
（一）擅自压占管线进行建设；
（二）损坏、擅自占用、接驳、非法挪移管线；
（三）损坏、擅自移动、覆盖、涂改、拆除管线标识；
（四）种植危及管线安全的深根或高大植物；
（五）在管线保护范围内排放腐蚀性液体、气体，堆放易燃、易爆、有腐蚀性的物质；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止下列危害管线安全的行为：」
-/
def check_2321b96cf4fd_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2321b96cf4fd_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2321b96cf4fd_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2321b96cf4fd_40, and_assoc]
example : (check_2321b96cf4fd_40 false false false false false false, check_2321b96cf4fd_40 false false false false false true, check_2321b96cf4fd_40 true false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第四十四条　新建、改建、扩建、抢修以及废弃管线的，管线工程建设单位和管线产权单位、管理单位应当自竣工测量完成或者管线废弃之日起十个工作日内，分别向自然资源和规划主管部门、行业主管部门报送管线信息，并对管线信息的真实性、准确性、完整性负责。
工作日数余量 · 「自竣工测量完成或者管线废弃之日起十个工作日内」
-/
def check_2321b96cf4fd_44 := remaining .workday 10
theorem rule_2321b96cf4fd_44 (used : Nat) :
    (∃ r : Int, check_2321b96cf4fd_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2321b96cf4fd_44 .workday 9, check_2321b96cf4fd_44 .workday 10, check_2321b96cf4fd_44 .workday 11, check_2321b96cf4fd_44 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第四十八条　违反本条例第十九条第一款规定，管线工程未经验线，管线工程建设单位擅自开工建设的，由自然资源和规划主管部门责令停止建设，限期改正，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_2321b96cf4fd_48 := inBand 100000 500000
theorem rule_2321b96cf4fd_48 (fen : Nat) :
    check_2321b96cf4fd_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2321b96cf4fd_48 99999, check_2321b96cf4fd_48 100000, check_2321b96cf4fd_48 500000, check_2321b96cf4fd_48 500001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第五十条　违反本条例第三十九条规定，管线产权单位、管理单位对暂时无法清除的废弃管线，没有封填管道及其检查井，进行无害化、消险处理的，由管线行业主管部门责令限期改正；逾期未改正的，处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2321b96cf4fd_50 := inBand 5000000 10000000
theorem rule_2321b96cf4fd_50 (fen : Nat) :
    check_2321b96cf4fd_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2321b96cf4fd_50 4999999, check_2321b96cf4fd_50 5000000, check_2321b96cf4fd_50 10000000, check_2321b96cf4fd_50 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第五十一条　违反本条例第四十四条规定，管线工程建设单位和管线产权单位、管理单位未按照规定期限向自然资源和规划主管部门报送管线信息的，由自然资源和规划主管部门责令限期改正；逾期未改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_2321b96cf4fd_51 := inBand 1000000 3000000
theorem rule_2321b96cf4fd_51 (fen : Nat) :
    check_2321b96cf4fd_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2321b96cf4fd_51 999999, check_2321b96cf4fd_51 1000000, check_2321b96cf4fd_51 3000000, check_2321b96cf4fd_51 3000001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第二十三条　树木生长影响电力、通讯、交通等公共设施安全的，相关设施的管理单位可以向绿化行政主管部门提出修剪申请，由绿化行政主管部门组织实施树木修剪，申请单位应当提供必要的协助。
因自然灾害或者突发性事故致使树木倾倒危及公共安全的，养护主体或者应急处置的单位和人员可以先行修剪、扶正或者砍伐树木，及时排除安全隐患，并在三日内书面报告绿化行政主管部门。
日数余量 · 「三日内」
-/
def check_bd5ad874cf01_23 := remaining .day 3
theorem rule_bd5ad874cf01_23 (used : Nat) :
    (∃ r : Int, check_bd5ad874cf01_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_bd5ad874cf01_23 .day 2, check_bd5ad874cf01_23 .day 3, check_bd5ad874cf01_23 .day 4, check_bd5ad874cf01_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第二十五条　城市绿地范围内，禁止下列行为：
（一）擅自采摘花果枝叶、攀折花木、剥取树皮树根；
（二）依树搭建或者在树木及绿地附属设施上拴挂、钉钉；
（三）在草坪内停放车辆，非法设置营业摊点；
（四）在花坛、绿地内堆放物品；
（五）损毁护栏、标识牌、地面铺装等绿化配套设施；
（六）种植蔬菜等农作物或者饲养家禽家畜；
（七）排放污水，倾倒或者焚烧垃圾以及危害绿地生态平衡的放生行为；
（八）违规搭建建筑物、构筑物；
（九）向树穴、树池内倾倒热水（汤）、酸（碱）液、机油等妨害树木正常生长的有害物质或者硬化树穴、树池；
（十）向树冠、树干或者花草枝叶喷洒热水（汤）、酸（碱）液等妨害花草树木正常生长的有害物质；
（十一）擅自转让、买卖古树名木；
（十二）其他损坏绿地的行为。
禁止行为 · 「城市绿地范围内，禁止下列行为：」
-/
def check_bd5ad874cf01_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_bd5ad874cf01_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_bd5ad874cf01_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_bd5ad874cf01_25, and_assoc]
example : (check_bd5ad874cf01_25 false false false false false false false false false false false false, check_bd5ad874cf01_25 false false false false false false false false false false false true, check_bd5ad874cf01_25 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第二十八条　任何单位和个人不得擅自占用城市绿地。
因重要市政基础设施、公共设施建设或者其他情形确需临时占用城市绿地的，应当经绿化行政主管部门许可。临时占用城市绿地需要移植树木的，应当一并申请。
因抢险救灾或者处理突发事件等紧急情况需要临时占用绿地的，可以先行占用，并在三日内书面报告绿化行政主管部门。
日数余量 · 「三日内」
-/
def check_bd5ad874cf01_28 := remaining .day 3
theorem rule_bd5ad874cf01_28 (used : Nat) :
    (∃ r : Int, check_bd5ad874cf01_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_bd5ad874cf01_28 .day 2, check_bd5ad874cf01_28 .day 3, check_bd5ad874cf01_28 .day 4, check_bd5ad874cf01_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第三十三条　申请移植或者砍伐城市树木的，应当提交下列资料：
（一）申请书；
（二）拟移植或者砍伐树木品种、数量等情况；
（三）移植或者补植方案。
属于重要市政基础设施、公共设施建设需要的，应当一并提交相关规划许可文件。
属于城市居住区的，应当一并提交本居住区相关居民的意见。
绿化行政主管部门应当对申报资料进行审核，现场核实拟移植或者砍伐树木的情况，并自受理之日起五个工作日内作出是否许可的决定。不予许可的，应当书面说明理由。
工作日数余量 · 「自受理之日起五个工作日内」
-/
def check_bd5ad874cf01_33 := remaining .workday 5
theorem rule_bd5ad874cf01_33 (used : Nat) :
    (∃ r : Int, check_bd5ad874cf01_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bd5ad874cf01_33 .workday 4, check_bd5ad874cf01_33 .workday 5, check_bd5ad874cf01_33 .workday 6, check_bd5ad874cf01_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第四十三条　绿化行政主管部门在作出临时占用城市绿地和移植、砍伐树木的许可决定后三个工作日内，应当抄送同级规划行政主管部门。
工作日数余量 · 「三个工作日内」
-/
def check_bd5ad874cf01_43 := remaining .workday 3
theorem rule_bd5ad874cf01_43 (used : Nat) :
    (∃ r : Int, check_bd5ad874cf01_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bd5ad874cf01_43 .workday 2, check_bd5ad874cf01_43 .workday 3, check_bd5ad874cf01_43 .workday 4, check_bd5ad874cf01_43 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第四十六条　违反本条例第十九条第一款规定，城市居住区以及机关、事业单位、社会团体等单位擅自降低绿地率的，由绿化行政主管部门责令限期改正；逾期不改的，可以处每平方米五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_bd5ad874cf01_46 := inBand 50000 100000
theorem rule_bd5ad874cf01_46 (fen : Nat) :
    check_bd5ad874cf01_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_bd5ad874cf01_46 49999, check_bd5ad874cf01_46 50000, check_bd5ad874cf01_46 100000, check_bd5ad874cf01_46 100001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第四十七条　违反本条例第二十二条规定，城市绿地养护实施单位未按照相关规范和标准进行养护的，由绿化行政主管部门责令限期改正；逾期不改的，可以处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_bd5ad874cf01_47 := inBand 200000 1000000
theorem rule_bd5ad874cf01_47 (fen : Nat) :
    check_bd5ad874cf01_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_bd5ad874cf01_47 199999, check_bd5ad874cf01_47 200000, check_bd5ad874cf01_47 1000000, check_bd5ad874cf01_47 1000001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第四十八条　违反本条例第二十五条第一项至第四项规定，有下列情形之一的，由绿化行政主管部门责令停止违法行为，可以处二十元以上二百元以下罚款；造成树木损伤或者死亡的，应当赔偿损失，可以处损失费一倍以上五倍以下罚款：
（一）擅自采摘花果枝叶、攀折花木、剥取树皮树根；
（二）依树搭建或者在树木及绿地附属设施上拴挂、钉钉；
（三）在草坪内停放车辆，非法设置营业摊点；
（四）在花坛、绿地内堆放物品。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_bd5ad874cf01_48 := inBand 2000 20000
theorem rule_bd5ad874cf01_48 (fen : Nat) :
    check_bd5ad874cf01_48 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_bd5ad874cf01_48 1999, check_bd5ad874cf01_48 2000, check_bd5ad874cf01_48 20000, check_bd5ad874cf01_48 20001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第四十九条　违反本条例第二十五条第五项至第七项规定，有下列情形之一的，由绿化行政主管部门责令停止违法行为，赔偿损失，可以处二百元以上二千元以下罚款；情节严重的，可以处二千元以上二万元以下罚款：
（一）损毁护栏、标识牌、地面铺装等绿化配套设施；
（二）种植蔬菜等农作物或者饲养家禽家畜；
（三）排放污水，倾倒或者焚烧垃圾以及危害绿地生态平衡的放生行为。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_bd5ad874cf01_49 := inBand 20000 200000
theorem rule_bd5ad874cf01_49 (fen : Nat) :
    check_bd5ad874cf01_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bd5ad874cf01_49 19999, check_bd5ad874cf01_49 20000, check_bd5ad874cf01_49 200000, check_bd5ad874cf01_49 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第五十条　违反本条例第二十五条第八项规定，在绿地内违规搭建建筑物、构筑物的，由规划行政主管部门责令停止违法行为，限期拆除，可以处该建筑物、构筑物工程造价一倍以下罚款。
违反本条例第二十五条第九项、第十项规定，妨害花草树木正常生长的，由绿化行政主管部门责令停止违法行为，可以处五百元以上五千元以下罚款；情节严重的，可以处五千元以上二万元以下罚款。
违反本条例第二十五条第十一项规定，擅自转让、买卖古树名木的，由绿化行政主管部门责令停止违法行为，造成古树名木损伤或者死亡的，可以处损失费一倍以上五倍以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_bd5ad874cf01_50 := inBand 50000 500000
theorem rule_bd5ad874cf01_50 (fen : Nat) :
    check_bd5ad874cf01_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_bd5ad874cf01_50 49999, check_bd5ad874cf01_50 50000, check_bd5ad874cf01_50 500000, check_bd5ad874cf01_50 500001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第五十一条　违反本条例第二十八条第一款、第三十条规定，擅自占用城市绿地，或者超过批准面积占用城市绿地，或者临时占用期满逾期未恢复原状的，由绿化行政主管部门责令限期退还、恢复原状，可以处所占绿地每平方米五百元以上一千元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_bd5ad874cf01_51 := inBand 50000 100000
theorem rule_bd5ad874cf01_51 (fen : Nat) :
    check_bd5ad874cf01_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_bd5ad874cf01_51 49999, check_bd5ad874cf01_51 50000, check_bd5ad874cf01_51 100000, check_bd5ad874cf01_51 100001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第五十三条　违反本条例第三十六条规定，地下设施上缘未按标准留有符合植物生长要求的覆土层，影响树木正常生长和绿地使用功能的，由绿化行政主管部门责令限期改正；逾期不改的，可以处每平方米五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_bd5ad874cf01_53 := inBand 50000 100000
theorem rule_bd5ad874cf01_53 (fen : Nat) :
    check_bd5ad874cf01_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_bd5ad874cf01_53 49999, check_bd5ad874cf01_53 50000, check_bd5ad874cf01_53 100000, check_bd5ad874cf01_53 100001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第五十四条　违反本条例第三十七条第一款规定，敷设管线距树干外缘未达到规范要求距离的，由绿化行政主管部门责令重新敷设，可以处五百元以上五千元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_bd5ad874cf01_54 := inBand 50000 500000
theorem rule_bd5ad874cf01_54 (fen : Nat) :
    check_bd5ad874cf01_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_bd5ad874cf01_54 49999, check_bd5ad874cf01_54 50000, check_bd5ad874cf01_54 500000, check_bd5ad874cf01_54 500001) =
    (false, true, true, false) := by decide

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文
第二十条　在大运河物质文化遗产保护范围和建设控制地带内，禁止下列行为：
（一）刻划、涂污或者损毁、擅自修缮、拆除不可移动文物、历史建筑；
（二）涂污、损毁或者擅自移动、拆除大运河文化遗产保护标识标志、界桩界标；
（三）损毁闸、坝、堤岸等水工设施，大运河水文、水质监测等设施，交通标识、标志、助航导航设施，通讯、照明设施，防护、警示设施；
（四）擅自占用、填堵、围圈、覆盖或者挖掘河道；
（五）擅自打井、挖塘、采砂、挖渠、取土、建坟、立碑、深翻土地、平整土丘等可能影响大运河文化遗产安全及其环境的活动；
（六）向水体或者在坡岸倾倒、堆放垃圾、废料、泥沙、泥浆、工程渣土等废弃物；
（七）其他破坏大运河文化遗产的行为。
禁止行为 · 「在大运河物质文化遗产保护范围和建设控制地带内，禁止下列行为：」
-/
def check_d5a0f0e57234_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d5a0f0e57234_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d5a0f0e57234_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d5a0f0e57234_20, and_assoc]
example : (check_d5a0f0e57234_20 false false false false false false false, check_d5a0f0e57234_20 false false false false false false true, check_d5a0f0e57234_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文
第三十三条　违反本条例第二十条第二项规定，涂污、损毁或者擅自移动、拆除大运河文化遗产保护标识标志、界桩界标的，由文化广电和旅游（文物）部门责令限期改正；逾期不改正的，对单位处以一万元以上五万元以下罚款，对个人处以一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d5a0f0e57234_33 := inBand 1000000 5000000
theorem rule_d5a0f0e57234_33 (fen : Nat) :
    check_d5a0f0e57234_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d5a0f0e57234_33 999999, check_d5a0f0e57234_33 1000000, check_d5a0f0e57234_33 5000000, check_d5a0f0e57234_33 5000001) =
    (false, true, true, false) := by decide

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文
第三十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_d5a0f0e57234_35 := reached 20240101
theorem rule_d5a0f0e57234_35 (d : Nat) (h : check_d5a0f0e57234_35 d) (later : Nat) (le : d ≤ later) :
    check_d5a0f0e57234_35 later := reached_later h le
example : ¬ check_d5a0f0e57234_35 20231231 ∧ check_d5a0f0e57234_35 20240101 := by
  unfold check_d5a0f0e57234_35 reached
  decide

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文
第五十九条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_e7605cb52c4c_59 := reached 20231001
theorem rule_e7605cb52c4c_59 (d : Nat) (h : check_e7605cb52c4c_59 d) (later : Nat) (le : d ≤ later) :
    check_e7605cb52c4c_59 later := reached_later h le
example : ¬ check_e7605cb52c4c_59 20230930 ∧ check_e7605cb52c4c_59 20231001 := by
  unfold check_e7605cb52c4c_59 reached
  decide

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文
第三十四条　违反本条例第十四条规定，产生、收集、贮存、利用、处置工业危险废物的单位超期贮存工业危险废物的，由生态环境主管部门责令改正，没收违法所得，并处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_ba91a7143633_34 := inBand 5000000 20000000
theorem rule_ba91a7143633_34 (fen : Nat) :
    check_ba91a7143633_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ba91a7143633_34 4999999, check_ba91a7143633_34 5000000, check_ba91a7143633_34 20000000, check_ba91a7143633_34 20000001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第十二条　设置户外广告设施，不得损害建（构）筑物、街景和城市轮廓线的重要特征，不得破坏所依附载体的整体效果，不得影响所依附载体的使用功能，不得影响建筑物安全。
有下列情形之一的，禁止设置户外广告设施：
（一）在国家机关、文物保护单位、风景名胜区建筑控制地带以内的；
（二）利用电杆、灯杆影响市容整洁的；
（三）利用树木或者损毁绿地的；
（四）利用住宅建筑物（含商住混合类建筑的住宅部分）的屋顶和外立面的，或者非住宅建筑物屋顶的；
（五）利用交通安全设施、交通标志、永久性测量标志的；
（六）影响市政公共设施、交通安全设施、交通标志、永久性测量标志、逃生和灭火救援设施使用的；
（七）影响河道、湖泊、水库防洪和通航安全的；
（八）利用违法建（构）筑物、危险房屋的；
（九）在公路建筑控制区范围内的；
（十）法律、法规以及规章禁止设置户外广告设施的其他情形。
任一情形 · 「有下列情形之一的，禁止设置户外广告设施：」
-/
def check_7efeecd3398a_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_7efeecd3398a_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_7efeecd3398a_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_7efeecd3398a_12, and_assoc]
example : (check_7efeecd3398a_12 false false false false false false false false false false, check_7efeecd3398a_12 false false false false false false false false false true, check_7efeecd3398a_12 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第十七条　管理部门对申请人提出的户外广告设施设置申请，应当根据下列情况分别作出处理：
（一）申请事项不属于其职权范围的，应当即时作出不予受理的决定，并告知申请人向有管理权的部门申请；
（二）申请事项属于其职权范围，申请材料齐全、符合法定形式，或者申请人按照管理部门的要求提交全部补正申请材料的，应当受理申请；
（三）申请材料存在可以当场更正的错误的，应当允许申请人当场更正；申请材料不齐全的应当场告知；申请材料不符合法定形式的，应当在三个工作日内一次告知申请人需要补正的全部内容，逾期不告知的，自收到申请材料之日起即为受理。
工作日数余量 · 「三个工作日内」
-/
def check_7efeecd3398a_17 := remaining .workday 3
theorem rule_7efeecd3398a_17 (used : Nat) :
    (∃ r : Int, check_7efeecd3398a_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_7efeecd3398a_17 .workday 2, check_7efeecd3398a_17 .workday 3, check_7efeecd3398a_17 .workday 4, check_7efeecd3398a_17 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第十八条　申请人提交的申请材料齐全、符合法定形式，能够当场作出决定的，应当场作出书面许可决定。
除可以当场作出准予许可决定的以外，管理部门应当自受理户外广告设施设置申请之日起二十个工作日内作出是否许可的决定。不予许可的，应当书面说明理由。
具备网上办理条件的，可以实行网上许可。
工作日数余量 · 「自受理户外广告设施设置申请之日起二十个工作日内」
-/
def check_7efeecd3398a_18 := remaining .workday 20
theorem rule_7efeecd3398a_18 (used : Nat) :
    (∃ r : Int, check_7efeecd3398a_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_7efeecd3398a_18 .workday 19, check_7efeecd3398a_18 .workday 20, check_7efeecd3398a_18 .workday 21, check_7efeecd3398a_18 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第二十条　户外广告设施设置许可期限不得超过五年。期满需要延期的，设置者应当在期限届满前三十日向管理部门提出申请。经许可延期的，一次延期不超过三年，延续次数不得超过两次。
期满后不再设置或者未取得延期设置许可的，设置者应当自期满之日起二十日内自行拆除户外广告设施，并将载体恢复原状。
日数余量 · 「自期满之日起二十日内」
-/
def check_7efeecd3398a_20 := remaining .day 20
theorem rule_7efeecd3398a_20 (used : Nat) :
    (∃ r : Int, check_7efeecd3398a_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_7efeecd3398a_20 .day 19, check_7efeecd3398a_20 .day 20, check_7efeecd3398a_20 .day 21, check_7efeecd3398a_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第二十三条　申请设置临时户外广告设施的，管理部门应当场作出是否受理决定。申请材料符合第二十二条规定的，应当受理；申请材料不符合第二十二条规定或者申请事项不属于本部门管辖的，应当决定不予受理，并一次告知需要补充的材料或者具有管辖权的部门。
管理部门应当自受理之日起两个工作日内作出是否准予许可的决定。符合要求的，应当予以许可；能够当场许可的，应当场许可；不予许可的，应当说明理由。
临时户外广告设施应当按照许可要求设置，设置期限应当与许可的活动期限一致。设置者应当在设置期满后立即将其拆除，并将载体恢复原状。
工作日数余量 · 「自受理之日起两个工作日内」
-/
def check_7efeecd3398a_23 := remaining .workday 2
theorem rule_7efeecd3398a_23 (used : Nat) :
    (∃ r : Int, check_7efeecd3398a_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_7efeecd3398a_23 .workday 1, check_7efeecd3398a_23 .workday 2, check_7efeecd3398a_23 .workday 3, check_7efeecd3398a_23 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第二十九条　户外广告设施应当保持整洁、完好。出现设施破损或者画面污损、褪色、字体残缺等影响市容市貌情形的，应当及时维修、更新。
配置夜间照明设施的，应当保持照明设施功能完好；设置霓虹灯、电子显示装置等设施的，应当保持画面显示完整。出现断亮、残损的，设置者应当在三日内维修、更新，修复前应当停止使用。
日数余量 · 「三日内」
-/
def check_7efeecd3398a_29 := remaining .day 3
theorem rule_7efeecd3398a_29 (used : Nat) :
    (∃ r : Int, check_7efeecd3398a_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7efeecd3398a_29 .day 2, check_7efeecd3398a_29 .day 3, check_7efeecd3398a_29 .day 4, check_7efeecd3398a_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第三十一条　在沿街和道路两侧设置店招标牌的，应当按照设计要求进行设置，并在设置完成后三日内向所在地城市管理部门备案。
城市管理部门应当依据设置方案提供拟设置店招标牌的规格、图样等设计要求。
日数余量 · 「三日内」
-/
def check_7efeecd3398a_31 := remaining .day 3
theorem rule_7efeecd3398a_31 (used : Nat) :
    (∃ r : Int, check_7efeecd3398a_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7efeecd3398a_31 .day 2, check_7efeecd3398a_31 .day 3, check_7efeecd3398a_31 .day 4, check_7efeecd3398a_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第三十五条　违反本条例第十一条第二款规定，户外广告设施在招商期间未以公益性广告进行覆盖的，由管理部门责令限期改正；逾期未改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_7efeecd3398a_35 := inBand 100000 300000
theorem rule_7efeecd3398a_35 (fen : Nat) :
    check_7efeecd3398a_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_7efeecd3398a_35 99999, check_7efeecd3398a_35 100000, check_7efeecd3398a_35 300000, check_7efeecd3398a_35 300001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第三十六条　违反本条例第十四条、第二十二条规定，未经许可设置户外广告设施或者临时户外广告设施的，由管理部门责令限期改正或者拆除；属于大型户外广告设施的，处以一万元以上五万元以下罚款；属于中小型或者临时户外广告设施，且逾期未改正或者未拆除的，处以五百元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7efeecd3398a_36 := inBand 1000000 5000000
theorem rule_7efeecd3398a_36 (fen : Nat) :
    check_7efeecd3398a_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7efeecd3398a_36 999999, check_7efeecd3398a_36 1000000, check_7efeecd3398a_36 5000000, check_7efeecd3398a_36 5000001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第三十七条　违反本条例第二十一条第一款规定，未按照要求标注户外广告设施许可证编号、设置者和设置期限的，由管理部门责令限期改正；逾期未改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_7efeecd3398a_37 := inBand 50000 100000
theorem rule_7efeecd3398a_37 (fen : Nat) :
    check_7efeecd3398a_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7efeecd3398a_37 49999, check_7efeecd3398a_37 50000, check_7efeecd3398a_37 100000, check_7efeecd3398a_37 100001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第三十八条　违反本条例第二十一条第二款、第二十三条第三款规定，擅自变更许可证上载明的内容或者超过设置期限的，由管理部门责令限期改正；属于大型户外广告设施的，处以一万元以上三万元以下罚款；属于中小型或者临时户外广告设施且逾期未改正的，处以五百元以上三千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7efeecd3398a_38 := inBand 1000000 3000000
theorem rule_7efeecd3398a_38 (fen : Nat) :
    check_7efeecd3398a_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7efeecd3398a_38 999999, check_7efeecd3398a_38 1000000, check_7efeecd3398a_38 3000000, check_7efeecd3398a_38 3000001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第三十九条　违反本条例第二十五条第一款规定，伪造、涂改或者以出租、出借、倒卖等形式非法转让户外广告设施设置许可证的，由管理部门处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7efeecd3398a_39 := inBand 1000000 3000000
theorem rule_7efeecd3398a_39 (fen : Nat) :
    check_7efeecd3398a_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7efeecd3398a_39 999999, check_7efeecd3398a_39 1000000, check_7efeecd3398a_39 3000000, check_7efeecd3398a_39 3000001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第四十条　违反本条例第二十七条、第二十八条规定，大型户外广告设施未进行安全检测或者未履行安全防范义务的，由管理部门责令限期改正；逾期未改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7efeecd3398a_40 := inBand 500000 2000000
theorem rule_7efeecd3398a_40 (fen : Nat) :
    check_7efeecd3398a_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7efeecd3398a_40 499999, check_7efeecd3398a_40 500000, check_7efeecd3398a_40 2000000, check_7efeecd3398a_40 2000001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第四十一条　违反本条例第二十九条规定，未及时修复残损的户外广告设施的，由管理部门责令限期修复；逾期不修复的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7efeecd3398a_41 := inBand 100000 500000
theorem rule_7efeecd3398a_41 (fen : Nat) :
    check_7efeecd3398a_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7efeecd3398a_41 99999, check_7efeecd3398a_41 100000, check_7efeecd3398a_41 500000, check_7efeecd3398a_41 500001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第四十二条　违反本条例第三十一条第一款规定，未按照设计要求设置店招标牌的，由管理部门责令限期改正；逾期未改正的，处以五百元以上二千元以下罚款；未按照规定进行备案的，责令其在规定时间内备案，逾期仍未备案的，管理部门可以按照失信行为进行处理。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7efeecd3398a_42 := inBand 50000 200000
theorem rule_7efeecd3398a_42 (fen : Nat) :
    check_7efeecd3398a_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7efeecd3398a_42 49999, check_7efeecd3398a_42 50000, check_7efeecd3398a_42 200000, check_7efeecd3398a_42 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第四十三条　违反本条例第三十四条规定，店招标牌出现残缺破损、污渍明显、缺笔少划的，由管理部门责令限期改正；逾期不改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7efeecd3398a_43 := inBand 20000 200000
theorem rule_7efeecd3398a_43 (fen : Nat) :
    check_7efeecd3398a_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7efeecd3398a_43 19999, check_7efeecd3398a_43 20000, check_7efeecd3398a_43 200000, check_7efeecd3398a_43 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第二十九条　违反本条例第七条第二项规定，建设单位未将防治扬尘污染的费用按照规定的标准列入工程造价的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款；拒不改正的，处十万元以上一百万元以下的罚款，责令停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b1c05b6a9296_29 := inBand 2000000 10000000
theorem rule_b1c05b6a9296_29 (fen : Nat) :
    check_b1c05b6a9296_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b1c05b6a9296_29 1999999, check_b1c05b6a9296_29 2000000, check_b1c05b6a9296_29 10000000, check_b1c05b6a9296_29 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第三十一条　有下列行为之一，由住房和城乡建设主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）违反本条例第七条第四项规定，工程建设单位未对暂时或者超过三个月不能开工的建设用地采取扬尘防治措施的；
（二）违反本条例第八条规定，施工单位未制定施工扬尘污染防治实施方案或者未按照方案采取防尘降尘措施的；
（三）违反本条例第十一条规定，房屋建筑及其附属设施建设工程施工单位未采取扬尘防治措施的；
（四）违反本条例第十二条规定，城市道路、桥梁、广场及地下管线等市政工程施工单位未采取扬尘防治措施的；
（五）违反本条例第十七条规定，园林绿化和养护施工单位未采取扬尘防治措施的；
（六）违反本条例第十九条规定，装饰装修施工单位未采取扬尘防治措施的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b1c05b6a9296_31 := inBand 1000000 10000000
theorem rule_b1c05b6a9296_31 (fen : Nat) :
    check_b1c05b6a9296_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b1c05b6a9296_31 999999, check_b1c05b6a9296_31 1000000, check_b1c05b6a9296_31 10000000, check_b1c05b6a9296_31 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第三十二条　违反本条例第十三条规定，建（构）筑物拆除工程施工单位未采取扬尘防治措施的，由住房和城乡建设、城市管理等主管部门根据各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b1c05b6a9296_32 := inBand 1000000 10000000
theorem rule_b1c05b6a9296_32 (fen : Nat) :
    check_b1c05b6a9296_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b1c05b6a9296_32 999999, check_b1c05b6a9296_32 1000000, check_b1c05b6a9296_32 10000000, check_b1c05b6a9296_32 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第三十三条　违反本条例第十四条规定，建（构）筑物爆破、拆除、建设工程施工单位不停止施工或者作业的，由住房和城乡建设、城市管理、交通运输等主管部门根据各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b1c05b6a9296_33 := inBand 1000000 10000000
theorem rule_b1c05b6a9296_33 (fen : Nat) :
    check_b1c05b6a9296_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b1c05b6a9296_33 999999, check_b1c05b6a9296_33 1000000, check_b1c05b6a9296_33 10000000, check_b1c05b6a9296_33 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第三十四条　违反本条例第十五条规定，贮存堆放易产生扬尘物料的单位和预拌混凝土及砂浆生产企业未采取扬尘防治措施的，由生态环境、住房和城乡建设、交通运输等主管部门根据各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b1c05b6a9296_34 := inBand 1000000 10000000
theorem rule_b1c05b6a9296_34 (fen : Nat) :
    check_b1c05b6a9296_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b1c05b6a9296_34 999999, check_b1c05b6a9296_34 1000000, check_b1c05b6a9296_34 10000000, check_b1c05b6a9296_34 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第三十五条　违反本条例第十六条规定，运输易产生扬尘物料的车辆和船舶未采取密闭或者其他有效措施防止物料散落滴漏，或者未按照规定路线行驶的，由城市管理主管部门、交通运输主管部门、公安机关交通管理部门按照职责分工责令改正，对承运人处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b1c05b6a9296_35 := inBand 200000 2000000
theorem rule_b1c05b6a9296_35 (fen : Nat) :
    check_b1c05b6a9296_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b1c05b6a9296_35 199999, check_b1c05b6a9296_35 200000, check_b1c05b6a9296_35 2000000, check_b1c05b6a9296_35 2000001) =
    (false, true, true, false) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第三十六条　违反本条例第二十四条第三款规定，被检查的单位或者个人拒不配合监督检查，或者接受检查时弄虚作假的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b1c05b6a9296_36 := inBand 5000000 20000000
theorem rule_b1c05b6a9296_36 (fen : Nat) :
    check_b1c05b6a9296_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b1c05b6a9296_36 4999999, check_b1c05b6a9296_36 5000000, check_b1c05b6a9296_36 20000000, check_b1c05b6a9296_36 20000001) =
    (false, true, true, false) := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第十三条　禁止下列影响交通秩序的不文明行为：
（一）驾驶或者乘坐机动车时，向车外抛撒物品；
（二）驾驶机动车行经人行横道时，不礼让行人；
（三）机动车不按照箭头指向停放以及压占两个以上停车泊位；
（四）利用车辆占用公共停车泊位从事经营活动；
（五）驾驶非机动车时以手持方式使用移动电话、浏览电子设备，或者驾驶人力、电动三轮车时搭载人员超过一名；
（六）行人违反道路交通信号灯指示横穿道路，违反道路通行规定在机动车道内行走或者跨越交通护栏；
（七）行人通过路口或者人行横道时无故滞留，影响车辆通行；
（八）乘车人在公共交通工具内嬉戏、打闹、拉扯等影响驾驶人安全驾驶。
禁止行为 · 「禁止下列影响交通秩序的不文明行为：」
-/
def check_8c9cd573149f_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8c9cd573149f_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8c9cd573149f_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8c9cd573149f_13, and_assoc]
example : (check_8c9cd573149f_13 false false false false false false false false, check_8c9cd573149f_13 false false false false false false false true, check_8c9cd573149f_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第十四条　禁止下列影响市容环境卫生的不文明行为：
（一）随地吐痰、便溺，随意倾倒泔水；
（二）露天焚烧秸秆、树叶、垃圾或者其他物品；
（三）擅自在城市街道两侧、公园广场以及绿化带内露天烧烤食品；
（四）擅自在城市街道两侧、公园广场以及绿化带内搭建临时设施或者堆放物料；
（五）擅自占用道路、人行地下过街通道以及其他公共场地摆摊设点；
（六）沿街和广场周边的商业、饮食业以及制作、加工、车辆清洗、维修等行业的经营者，超出门窗、外墙进行店外占道经营、作业或者展示商品；
（七）非机动车未在划定的区域停放或者未按照指示箭头停放；
（八）在道路以及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者擅自悬挂横幅；
（九）在建（构）筑物或者其他设施以及树木、地面上涂写、刻画，或者未经批准在建（构）筑物或者其他设施上张挂、张贴小广告；
（十）未采取环境保护措施收购废旧物品、清洗维修车辆、排放餐饮油烟。
禁止行为 · 「禁止下列影响市容环境卫生的不文明行为：」
-/
def check_8c9cd573149f_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8c9cd573149f_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8c9cd573149f_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8c9cd573149f_14, and_assoc]
example : (check_8c9cd573149f_14 false false false false false false false false false false, check_8c9cd573149f_14 false false false false false false false false false true, check_8c9cd573149f_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第十五条　禁止下列影响居民小区物业管理秩序的不文明行为：
（一）圈占共有绿地，种植蔬菜等农作物；
（二）饲养家禽、家畜、食用鸽；
（三）从建筑物中抛掷物品；
（四）车辆未按照设置或者划定的车库、车位有序停放；
（五）在楼道内给电瓶车充电；
（六）擅自占用、堵塞、封闭消防通道（楼道），损坏、挪用或者停用消防设备；
（七）擅自架设电线、电缆、网线、晾衣绳。
禁止行为 · 「禁止下列影响居民小区物业管理秩序的不文明行为：」
-/
def check_8c9cd573149f_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8c9cd573149f_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8c9cd573149f_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8c9cd573149f_15, and_assoc]
example : (check_8c9cd573149f_15 false false false false false false false, check_8c9cd573149f_15 false false false false false false true, check_8c9cd573149f_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第十七条　禁止下列丧葬祭扫活动中的不文明行为：
（一）在丧事活动中进行淫秽、色情表演和代人哭丧；
（二）在城市街道两侧、居民小区、公园广场以及绿化带内焚烧祭祀物品；
（三）向街道和道路抛洒纸钱；
（四）制作、销售和焚烧带有人民币图案的冥钞冥币；
（五）在居民正常休息期间吹奏和播放超过噪声排放标准的哀乐。
禁止行为 · 「禁止下列丧葬祭扫活动中的不文明行为：」
-/
def check_8c9cd573149f_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8c9cd573149f_17 (x1 x2 x3 x4 x5 : Bool) :
    check_8c9cd573149f_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8c9cd573149f_17, and_assoc]
example : (check_8c9cd573149f_17 false false false false false, check_8c9cd573149f_17 false false false false true, check_8c9cd573149f_17 true false false false false) =
    (false, true, true) := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第三十八条　违反本条例第十四条第一项规定，随地吐痰、便溺，随意倾倒泔水的，由城市管理部门责令改正，采取补救措施，可以给予警告，并可以处以二十元以上二百元以下罚款。
违反本条例第十四条第九项规定，在建（构）筑物或者其他设施以及树木、地面上涂写、刻画，或者未经批准在建（构）筑物或者其他设施上张挂、张贴小广告的，由城市管理部门责令限期改正，采取补救措施；逾期不改正的，给予警告，处以一百元以上一千元以下罚款。其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处以二千元以上二万元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_8c9cd573149f_38 := inBand 2000 20000
theorem rule_8c9cd573149f_38 (fen : Nat) :
    check_8c9cd573149f_38 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_8c9cd573149f_38 1999, check_8c9cd573149f_38 2000, check_8c9cd573149f_38 20000, check_8c9cd573149f_38 20001) =
    (false, true, true, false) := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第四十条　违反本条例第十六条规定，按照下列规定处罚：
（一）在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放、吊挂易滑落的物品的，由城市管理部门责令限期改正，采取补救措施；逾期不改正的，给予警告，并可以对单位处以二百元以上二千元以下罚款，对个人处以五十元以上二百元以下罚款；
（二）在禁止吸烟的场所和区域内吸烟的，由教育、卫生健康、交通运输、公安、市场监督管理、文化和旅游、体育等部门按照行政管理权限责令改正，处以五十元罚款；
（三）在禁止燃放烟花爆竹的区域、地点或者限制燃放烟花爆竹的区域、地点、时间燃放烟花爆竹的，由公安机关责令停止燃放，处以一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8c9cd573149f_40 := inBand 20000 200000
theorem rule_8c9cd573149f_40 (fen : Nat) :
    check_8c9cd573149f_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8c9cd573149f_40 19999, check_8c9cd573149f_40 20000, check_8c9cd573149f_40 200000, check_8c9cd573149f_40 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文
第四十六条　旅行社有下列行为之一的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款：
违反本条例第三十九条规定，虚假宣传，欺骗、误导旅游者的；
（二）违反本条例第四十一条规定，选择不具备相应资质的承运人或者使用不符合要求的客运车辆、船舶承担旅游运输的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7bd1d74e24e6_46 := inBand 1000000 5000000
theorem rule_7bd1d74e24e6_46 (fen : Nat) :
    check_7bd1d74e24e6_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7bd1d74e24e6_46 999999, check_7bd1d74e24e6_46 1000000, check_7bd1d74e24e6_46 5000000, check_7bd1d74e24e6_46 5000001) =
    (false, true, true, false) := by decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文
第四十七条　旅行社违反本条例第四十二条规定，以零负团费或者其他不合理的低价诱骗旅游者，组织旅游活动，并通过强制安排购物或者另行付费旅游项目获取回扣等不正当利益的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处五万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处五千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_7bd1d74e24e6_47 := inBand 5000000 30000000
theorem rule_7bd1d74e24e6_47 (fen : Nat) :
    check_7bd1d74e24e6_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_7bd1d74e24e6_47 4999999, check_7bd1d74e24e6_47 5000000, check_7bd1d74e24e6_47 30000000, check_7bd1d74e24e6_47 30000001) =
    (false, true, true, false) := by decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文
第二十九条　违反本条例第二十五条第一项、第二项规定，在酒产区地下水保护区内，新建、扩建或者改建化学品生产企业、砂矿开采区、尾矿库、储灰场、危险废物处置场、危险废物填埋场、垃圾填埋场或者焚烧场的，由生态环境主管部门责令停止违法行为，处以十万元以上五十万元以下的罚款；并报有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_ec398fad8ef5_29 := inBand 10000000 50000000
theorem rule_ec398fad8ef5_29 (fen : Nat) :
    check_ec398fad8ef5_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ec398fad8ef5_29 9999999, check_ec398fad8ef5_29 10000000, check_ec398fad8ef5_29 50000000, check_ec398fad8ef5_29 50000001) =
    (false, true, true, false) := by decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文
第三十条　违反本条例第二十五条第三项规定，在酒产区地下水保护区内，新建需要取水的地热能开发利用项目的，由水行政主管部门责令停止违法行为，限期封井或者回填，处以二万元以上二十万元以下罚款；在地下水禁止开采区、限制开采区内新建的，处以五万元以上五十万元以下罚款；逾期不封井或者不回填的，由水行政主管部门组织封井或者回填，所需费用由违法行为人承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_ec398fad8ef5_30 := inBand 2000000 20000000
theorem rule_ec398fad8ef5_30 (fen : Nat) :
    check_ec398fad8ef5_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ec398fad8ef5_30 1999999, check_ec398fad8ef5_30 2000000, check_ec398fad8ef5_30 20000000, check_ec398fad8ef5_30 20000001) =
    (false, true, true, false) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文
第五十条　违反本条例第三十八条第二款规定，物业服务企业未对管理区域内的消防安全违法行为采取劝阻、制止措施的，由消防监管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f98c956b8467_50 := inBand 50000 200000
theorem rule_f98c956b8467_50 (fen : Nat) :
    check_f98c956b8467_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f98c956b8467_50 49999, check_f98c956b8467_50 50000, check_f98c956b8467_50 200000, check_f98c956b8467_50 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文
第五十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_f98c956b8467_52 := reached 20260501
theorem rule_f98c956b8467_52 (d : Nat) (h : check_f98c956b8467_52 d) (later : Nat) (le : d ≤ later) :
    check_f98c956b8467_52 later := reached_later h le
example : ¬ check_f98c956b8467_52 20260430 ∧ check_f98c956b8467_52 20260501 := by
  unfold check_f98c956b8467_52 reached
  decide

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文
第十五条　本市严格控制占用湿地。
重要湿地的占用，按照国家和省有关规定执行。
建设项目选址、选线应当避让湿地。无法避让的，应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。有关部门办理建设项目规划选址、选线审批或者核准手续时，涉及一般湿地的，应当按照管理权限征求市、县（区）林业主管部门的意见。林业主管部门应当在十个工作日内出具相关意见。
除因防洪、航道、港口或者其他水工程占用河道管理范围以及蓄滞洪区内的湿地外，经依法批准占用列入名录的一般湿地的单位应当根据当地自然条件编制湿地恢复、重建方案，恢复或者重建与所占用湿地面积和质量相当的湿地。
工作日数余量 · 「十个工作日内」
-/
def check_9c2b30aeec61_15 := remaining .workday 10
theorem rule_9c2b30aeec61_15 (used : Nat) :
    (∃ r : Int, check_9c2b30aeec61_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9c2b30aeec61_15 .workday 9, check_9c2b30aeec61_15 .workday 10, check_9c2b30aeec61_15 .workday 11, check_9c2b30aeec61_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文
第三十一条　违反本条例第十四条第二款规定，擅自移动湿地保护标志的，由林业等主管部门按照职责分工责令限期改正，处五百元以上二千元以下罚款；破坏湿地保护标志的，由林业等主管部门按照职责分工责令限期改正，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9c2b30aeec61_31 := inBand 50000 200000
theorem rule_9c2b30aeec61_31 (fen : Nat) :
    check_9c2b30aeec61_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9c2b30aeec61_31 49999, check_9c2b30aeec61_31 50000, check_9c2b30aeec61_31 200000, check_9c2b30aeec61_31 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文
第四十条　违反本条例第二十三条第一款规定，未按照规定的地点分类投放生活垃圾的，由城市管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处二十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3d363891cc18_40 := inBand 5000000 50000000
theorem rule_3d363891cc18_40 (fen : Nat) :
    check_3d363891cc18_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3d363891cc18_40 4999999, check_3d363891cc18_40 5000000, check_3d363891cc18_40 50000000, check_3d363891cc18_40 50000001) =
    (false, true, true, false) := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文
第四十一条　违反本条例第二十五条第一款第一项规定，管理责任人或者新建、改建、扩建项目的建设单位，未按照生活垃圾分类收集设施设备配置生活垃圾分类收集容器的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_3d363891cc18_41 := inBand 100000 1000000
theorem rule_3d363891cc18_41 (fen : Nat) :
    check_3d363891cc18_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3d363891cc18_41 99999, check_3d363891cc18_41 100000, check_3d363891cc18_41 1000000, check_3d363891cc18_41 1000001) =
    (false, true, true, false) := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文
第四十二条　违反本条例第二十五条第一款第六项规定，管理责任人未将已分类的生活垃圾交由符合要求的单位收集、运输的，由城市管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3d363891cc18_42 := inBand 200000 2000000
theorem rule_3d363891cc18_42 (fen : Nat) :
    check_3d363891cc18_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3d363891cc18_42 199999, check_3d363891cc18_42 200000, check_3d363891cc18_42 2000000, check_3d363891cc18_42 2000001) =
    (false, true, true, false) := by decide

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文
第四十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_6b46de890ed9_43 := reached 20250101
theorem rule_6b46de890ed9_43 (d : Nat) (h : check_6b46de890ed9_43 d) (later : Nat) (le : d ≤ later) :
    check_6b46de890ed9_43 later := reached_later h le
example : ¬ check_6b46de890ed9_43 20241231 ∧ check_6b46de890ed9_43 20250101 := by
  unfold check_6b46de890ed9_43 reached
  decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文
第三十九条　公共信用信息工作机构、公共信用信息提供单位、市场信用信息提供单位处理社会信用信息，应当符合法律、行政法规的规定以及与社会信用主体的约定，不得有下列行为：
（一）非法买卖、窃取信用信息，以欺诈、利诱、胁迫等手段获取社会信用信息；
（二）未经授权、强制授权或者一次性授权终身采集、使用自然人的社会信用信息；
（三）篡改、虚构、违规删除社会信用信息；
（四）非法提供、披露、使用社会信用信息；
（五）泄露在业务开展过程中知悉的国家秘密、商业秘密和个人隐私。
禁止行为 · 「公共信用信息工作机构、公共信用信息提供单位、市场信用信息提供单位处理社会信用信息，应当符合法律、行政法规的规定以及与社会信用主体的约定，不得有下列行为：」
-/
def check_5079ded6f420_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5079ded6f420_39 (x1 x2 x3 x4 x5 : Bool) :
    check_5079ded6f420_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5079ded6f420_39, and_assoc]
example : (check_5079ded6f420_39 false false false false false, check_5079ded6f420_39 false false false false true, check_5079ded6f420_39 true false false false false) =
    (false, true, true) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文
第十六条　禁止下列危害窨井盖安全的行为：
（一）盗窃、损毁、侵占窨井盖；
（二）擅自开启、移动窨井盖；
（三）损坏、擅自移动相关警示标志或者安全防护设施；
（四）擅自向检查井内倾倒污水，倾倒固体废弃物、排放腐蚀性液体或者有害气体；
（五）向检查井丢弃鞭炮、火种等可燃物或者堆放易燃易爆物品；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列危害窨井盖安全的行为：」
-/
def check_80136d626bf8_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_80136d626bf8_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_80136d626bf8_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_80136d626bf8_16, and_assoc]
example : (check_80136d626bf8_16 false false false false false false, check_80136d626bf8_16 false false false false false true, check_80136d626bf8_16 true false false false false false) =
    (false, true, true) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文
第十八条　窨井盖维护管理责任主体巡查发现窨井盖较大安全隐患或者接到相关通知后，应当在两小时内到达现场，设置警示标志、采取防护措施，并按照下列规定进行处置，在处置完成后恢复原状：
（一）窨井盖出现缺失、破损、移位、无防坠落装置等安全隐患的，应当立即更换安装窨井盖、加装防坠落装置，有施工养护要求且需保通的，应当先采取钢板覆盖等措施保障通行；因极端天气或者其他特殊情况，维修更换时间可以延长至特殊情况结束后六小时。
（二）窨井盖出现承载能力不满足要求、沉陷、凸起、盖座差超标、窨井盖异响、井周路面破损等其他安全隐患的，需要进行维修加固的，应当在七日内处置完成；因基础沉降、塌陷等原因需要采取工程措施的，应当在十五日内处置完成。
窨井盖维护管理责任主体按照前款规定对窨井盖安全隐患问题处置完成后，应当向县（区）行业主管部门报告。
日数余量 · 「七日内」
-/
def check_80136d626bf8_18 := remaining .day 7
theorem rule_80136d626bf8_18 (used : Nat) :
    (∃ r : Int, check_80136d626bf8_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_80136d626bf8_18 .day 6, check_80136d626bf8_18 .day 7, check_80136d626bf8_18 .day 8, check_80136d626bf8_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文
第二十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_80136d626bf8_25 := reached 20260101
theorem rule_80136d626bf8_25 (d : Nat) (h : check_80136d626bf8_25 d) (later : Nat) (le : d ≤ later) :
    check_80136d626bf8_25 later := reached_later h le
example : ¬ check_80136d626bf8_25 20251231 ∧ check_80136d626bf8_25 20260101 := by
  unfold check_80136d626bf8_25 reached
  decide

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文
第三十八条　违反本条例第十六条第一款第七项规定，在骆马湖湖区内设置住家船或者水上餐饮设施的，由市人民政府指定的部门责令限期拖离或者拆除，逾期不拖离的，予以拖离；不能拖离或者逾期不拆除的，代为拆除，所需费用由违法者承担，可以处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_2c8c98e524ed_38 := inBand 500000 2000000
theorem rule_2c8c98e524ed_38 (fen : Nat) :
    check_2c8c98e524ed_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2c8c98e524ed_38 499999, check_2c8c98e524ed_38 500000, check_2c8c98e524ed_38 2000000, check_2c8c98e524ed_38 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
