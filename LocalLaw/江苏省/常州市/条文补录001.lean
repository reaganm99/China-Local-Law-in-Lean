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

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文
第三十四条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_2b711e4313dd_34 := reached 20260501
theorem rule_2b711e4313dd_34 (d : Nat) (h : check_2b711e4313dd_34 d) (later : Nat) (le : d ≤ later) :
    check_2b711e4313dd_34 later := reached_later h le
example : ¬ check_2b711e4313dd_34 20260430 ∧ check_2b711e4313dd_34 20260501 := by
  unfold check_2b711e4313dd_34 reached
  decide

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文
第六十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_1b1079f1390b_65 := reached 20260101
theorem rule_1b1079f1390b_65 (d : Nat) (h : check_1b1079f1390b_65 d) (later : Nat) (le : d ≤ later) :
    check_1b1079f1390b_65 later := reached_later h le
example : ¬ check_1b1079f1390b_65 20251231 ∧ check_1b1079f1390b_65 20260101 := by
  unfold check_1b1079f1390b_65 reached
  decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第十一条　住宅小区符合应当召开首次业主大会会议条件的，建设单位应当在三十日内，向物业所在地街道办事处（镇人民政府）书面提出召开首次业主大会会议的申请，并按照《江苏省物业管理条例》的规定报送筹备首次业主大会会议所需资料。
十人以上业主公开联名可以向街道办事处（镇人民政府）或者县级市（区）物业管理主管部门书面提出召开首次业主大会会议的申请。县级市（区）物业管理主管部门收到申请的，应当在五个工作日内书面通知街道办事处（镇人民政府）。街道办事处（镇人民政府）应当及时审核是否符合召开首次业主大会会议条件，已符合条件而建设单位尚未按照规定报送相关资料的，应当督促建设单位报送；建设单位应当及时报送。
日数余量 · 「三十日内」
-/
def check_b8e68550ffb2_11 := remaining .day 30
theorem rule_b8e68550ffb2_11 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b8e68550ffb2_11 .day 29, check_b8e68550ffb2_11 .day 30, check_b8e68550ffb2_11 .day 31, check_b8e68550ffb2_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第十二条　街道办事处（镇人民政府）应当自收到申请之日起六十日内，按照《江苏省物业管理条例》的规定，组织成立首次业主大会会议筹备组。建设单位不派员参加的，不影响筹备组的成立。
符合本条例第十条第一款规定情形，建设单位或者业主未提出召开申请的，街道办事处（镇人民政府）应当自符合召开首次业主大会会议条件之日起九十日内，推动成立首次业主大会会议筹备组。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。九十日内因故未能召开的，筹备组可以在九十日期满前向街道办事处（镇人民政府）申请延期。符合延期条件的，街道办事处（镇人民政府）应当同意。具体延期条件和期限由市物业管理主管部门规定。
日数余量 · 「自收到申请之日起六十日内」
-/
def check_b8e68550ffb2_12 := remaining .day 60
theorem rule_b8e68550ffb2_12 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_b8e68550ffb2_12 .day 59, check_b8e68550ffb2_12 .day 60, check_b8e68550ffb2_12 .day 61, check_b8e68550ffb2_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第二十二条　业主委员会成员有下列情形之一的，经业主委员会核实后，其成员资格终止，并在物业管理区域内显著位置公告：
（一）不再具有完全民事行为能力；
（二）因物业转让、灭失等原因不再是业主；
（三）因疾病或者其他原因丧失履行职责能力；
（四）被依法限制人身自由无法履行职责；
（五）法律、法规规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，经业主委员会核实后，其成员资格终止，并在物业管理区域内显著位置公告：」
-/
def check_b8e68550ffb2_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b8e68550ffb2_22 (x1 x2 x3 x4 x5 : Bool) :
    check_b8e68550ffb2_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b8e68550ffb2_22, and_assoc]
example : (check_b8e68550ffb2_22 false false false false false, check_b8e68550ffb2_22 false false false false true, check_b8e68550ffb2_22 true false false false false) =
    (false, true, true) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第二十三条　业主委员会应当自选举产生之日起三十日内，按照《江苏省物业管理条例》的规定向所在地街道办事处（镇人民政府）备案，同时办理业主大会的备案。备案材料不齐全的，街道办事处（镇人民政府）应当一次性告知需要补正的材料。
街道办事处（镇人民政府）应当自收到备案材料之日起七个工作日内，出具业主大会和业主委员会的备案证书，并将备案材料抄送县级市（区）物业管理主管部门、公安派出所、居（村）民委员会。
备案事项发生变更的，业主委员会应当自变更之日起十五日内书面报告街道办事处（镇人民政府），并在物业管理区域内显著位置公告。街道办事处（镇人民政府）应当将备案事项变更的报告按照前款规定抄送相关单位。
取得业主大会、业主委员会备案证书后，业主委员会凭备案证书申请刻制业主大会、业主委员会等相关印章，开立业主大会的银行账户，并将印章式样和银行账号报街道办事处（镇人民政府）备案。
业主大会印章印文中应当包含业主大会名称，并根据业主大会决定使用。业主委员会印章应当经半数以上成员签字同意后方可使用。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_b8e68550ffb2_23 := remaining .day 30
theorem rule_b8e68550ffb2_23 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b8e68550ffb2_23 .day 29, check_b8e68550ffb2_23 .day 30, check_b8e68550ffb2_23 .day 31, check_b8e68550ffb2_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第二十五条　业主委员会至少每两个月召开一次业主委员会会议；经三分之一以上成员提议，应当召开业主委员会会议。
业主委员会会议应当有过半数成员出席，业主委员会成员不得委托他人出席会议。
业主委员会会议应当制作书面记录，由出席会议的成员签字确认后存档。
业主委员会会议作出的决定经全体成员过半数签名同意后通过，决定文书应当加盖业主委员会印章。业主委员会应当自作出决定之日起三日内，将决定文书在物业管理区域内显著位置公告，并书面告知居（村）民委员会。
业主可以在居（村）民委员会的指导下查阅业主委员会所有会议资料，并有权就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以答复。
日数余量 · 「自作出决定之日起三日内」
-/
def check_b8e68550ffb2_25 := remaining .day 3
theorem rule_b8e68550ffb2_25 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b8e68550ffb2_25 .day 2, check_b8e68550ffb2_25 .day 3, check_b8e68550ffb2_25 .day 4, check_b8e68550ffb2_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第二十七条　业主委员会及其成员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权，拒绝执行业主大会决定；
（二）违反规定使用业主大会或者业主委员会印章，在业主委员会换届、业主委员会成员资格丧失的情况下拒不移交，或者违反规定使用、转移、隐匿、毁弃业主大会、业主委员会印章；
（三）打击、报复、诽谤、陷害有关投诉人、举报人；
（四）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（五）未经业主大会决定，擅自与物业服务企业签订或者解除物业服务合同；
（六）骗取、挪用、侵占住宅专项维修资金或者公共收益等业主共有财产；
（七）索取或者收受建设单位、物业服务企业、维修保养等单位或者有利害关系的业主提供的财物或者其他利益；
（八）法律、法规禁止的其他行为。
禁止行为 · 「业主委员会及其成员不得有下列行为：」
-/
def check_b8e68550ffb2_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b8e68550ffb2_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b8e68550ffb2_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b8e68550ffb2_27, and_assoc]
example : (check_b8e68550ffb2_27 false false false false false false false false, check_b8e68550ffb2_27 false false false false false false false true, check_b8e68550ffb2_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第三十一条　业主委员会应当自换届选举小组成立之日起十日内，将其保管的档案资料、印章及其他属于全体业主所有的财物移交街道办事处（镇人民政府）保管。业主大会、业主委员会依法需要使用上述物品的，街道办事处（镇人民政府）应当及时提供。
街道办事处（镇人民政府）在新一届业主委员会选举产生并办理换届备案手续后十日内，将其保管的前款所述物品移交新一届业主委员会。
业主委员会不按时移交的，街道办事处（镇人民政府）、县级市（区）物业管理主管部门应当责令其限期移交；拒不移交的，公安机关应当协助移交。
日数余量 · 「自换届选举小组成立之日起十日内」
-/
def check_b8e68550ffb2_31 := remaining .day 10
theorem rule_b8e68550ffb2_31 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b8e68550ffb2_31 .day 9, check_b8e68550ffb2_31 .day 10, check_b8e68550ffb2_31 .day 11, check_b8e68550ffb2_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第三十四条　物业管理委员会应当自成立之日起三十日内，持下列材料向县级市（区）物业管理主管部门备案：
（一）物业管理委员会备案申请表；
（二）物业管理委员会成员名单；
（三）物业管理委员会工作规则；
（四）其他应当提供的材料。
物业管理委员会制定或者修改的工作规则，应当经县级市（区）物业管理主管部门审核后，在物业管理区域内显著位置公示，公示期限不少于十五日。
县级市（区）物业管理主管部门应当自收到备案材料之日起七个工作日内予以备案，出具备案证书。物业管理委员会应当在物业管理区域内显著位置公告备案情况。
备案事项发生变更的，物业管理委员会应当自变更之日起十五日内书面报告县级市（区）物业管理主管部门，并在物业管理区域内显著位置公告。
物业管理委员会取得备案证书后，可以凭备案证书申请刻制印章；未开立业主大会银行账户的，可以开立物业管理委员会的银行账户。
日数余量 · 「自成立之日起三十日内」
-/
def check_b8e68550ffb2_34 := remaining .day 30
theorem rule_b8e68550ffb2_34 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b8e68550ffb2_34 .day 29, check_b8e68550ffb2_34 .day 30, check_b8e68550ffb2_34 .day 31, check_b8e68550ffb2_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第三十五条　决定本条例第九条第二款所列事项，物业管理委员会应当依照法律、法规的规定征求全体业主意见，形成业主共同决定，并将共同决定在物业管理区域内显著位置公示，公示期限不少于十五日。
物业管理委员会作出的决定违反法律、法规的，县级市（区）物业管理主管部门应当责令限期改正或者撤销其决定，并通告全体业主。
物业管理委员会自新一届业主委员会产生之日起停止履行职责，并应当在七日内向新一届业主委员会移交相关资料和财物，移交后自动解散。由物业管理委员会管理公共收入、公共收益的，交接前，业主委员会可以委托专业机构进行审计，并将审计结果在物业管理区域内显著位置公示，公示期限不少于十五日。审计费用从公共收益中列支。
日数余量 · 「七日内」
-/
def check_b8e68550ffb2_35 := remaining .day 7
theorem rule_b8e68550ffb2_35 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b8e68550ffb2_35 .day 6, check_b8e68550ffb2_35 .day 7, check_b8e68550ffb2_35 .day 8, check_b8e68550ffb2_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第四十七条　物业服务企业不得有下列行为：
（一）违反物业服务合同约定降低物业服务标准或者减少服务项目；
（二）未按照规定程序提高物业服务收费标准；
（三）未经业主大会同意或者未按照物业服务合同约定，将物业费、汽车停放费、公共水电分摊等捆绑收费；
（四）未经业主大会同意或者未按照物业服务合同约定，擅自处分属于业主共有的财产；
（五）未经业主大会同意或者未按照物业服务合同约定，擅自在物业管理区域内从事影响业主生活或者住宅小区环境的活动；
（六）损坏物业共用部位、共用设施设备；
（七）通过利益输送、散布谣言、网络舆论攻击、泄露业主个人隐私等方式扰乱物业管理秩序，阻碍业主大会、业主委员会成立，影响业主依法自治；
（八）法律、法规禁止的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_b8e68550ffb2_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b8e68550ffb2_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b8e68550ffb2_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b8e68550ffb2_47, and_assoc]
example : (check_b8e68550ffb2_47 false false false false false false false false, check_b8e68550ffb2_47 false false false false false false false true, check_b8e68550ffb2_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第四十九条　物业服务企业应当在发生下列情形之日起十五日内退出物业管理区域：
（一）物业服务合同依法、依约解除的；
（二）经人民法院判决或者仲裁机构裁决物业服务企业应当退出的；
（三）物业服务企业营业执照被依法吊销的；
（四）依法不得继续从事物业服务活动的其他情形。
日数余量 · 「十五日内」
-/
def check_b8e68550ffb2_49 := remaining .day 15
theorem rule_b8e68550ffb2_49 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b8e68550ffb2_49 .day 14, check_b8e68550ffb2_49 .day 15, check_b8e68550ffb2_49 .day 16, check_b8e68550ffb2_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第六十七条　物业服务企业或者项目经理有下列行为之一的，认定为失信行为，录入市物业管理信用信息系统：
（一）在物业管理招投标活动中提供虚假信息，骗取中标的；
（二）骗取、挪用或者侵占住宅专项维修资金、公共收益等业主共有财产的；
（三）对业主或者业主委员会成员进行恶意骚扰、采用暴力等手段打击报复的；
（四）出售、泄露或者非法提供业主信息的；
（五）本条例第四十七条规定的行为且情节严重的。
任一情形 · 「物业服务企业或者项目经理有下列行为之一的，认定为失信行为，录入市物业管理信用信息系统：」
-/
def check_b8e68550ffb2_67 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b8e68550ffb2_67 (x1 x2 x3 x4 x5 : Bool) :
    check_b8e68550ffb2_67 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b8e68550ffb2_67, and_assoc]
example : (check_b8e68550ffb2_67 false false false false false, check_b8e68550ffb2_67 false false false false true, check_b8e68550ffb2_67 true false false false false) =
    (false, true, true) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第七十九条　县级市（区）人民政府应当建立物业管理区域违法行为投诉登记制度，在物业管理区域内显著位置公布相关部门的具体职责范围、联系人姓名和联系方式，依法处理投诉、举报。
相关部门接到投诉、举报后应当登记，属于本部门职权范围的事项，应当受理，并在五个工作日内予以回复；不属于本部门职权范围的事项，应当及时移交给有权部门，接受移交的部门对管辖权有异议的，由物业所在地县级市（区）人民政府指定管辖。
执法单位需要进入住宅小区开展执法工作的，物业服务企业、业主自治组织、业主应当予以协助。
工作日数余量 · 「五个工作日内」
-/
def check_b8e68550ffb2_79 := remaining .workday 5
theorem rule_b8e68550ffb2_79 (used : Nat) :
    (∃ r : Int, check_b8e68550ffb2_79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b8e68550ffb2_79 .workday 4, check_b8e68550ffb2_79 .workday 5, check_b8e68550ffb2_79 .workday 6, check_b8e68550ffb2_79 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第八十条　建设单位违反本条例规定，由县级市（区）物业管理主管部门责令限期改正；逾期不改正的，按照下列规定进行处罚：
（一）违反本条例第十一条规定，未按照要求提出筹备首次业主大会会议的书面申请或者未报送相关文件资料的，处一万元以上五万元以下的罚款；
（二）违反本条例第十四条第一款规定，未按照要求交纳首次业主大会会议筹备经费的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b8e68550ffb2_80 := inBand 1000000 5000000
theorem rule_b8e68550ffb2_80 (fen : Nat) :
    check_b8e68550ffb2_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b8e68550ffb2_80 999999, check_b8e68550ffb2_80 1000000, check_b8e68550ffb2_80 5000000, check_b8e68550ffb2_80 5000001) =
    (false, true, true, false) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第八十一条　物业服务企业违反本条例规定，由县级市（区）物业管理主管部门责令限期改正；逾期不改正的，按照下列规定进行处罚：
（一）违反本条例第四十六条规定，物业服务企业未公布、公示物业服务内容等相关信息或者公布、公示虚假信息的，处一万元以上五万元以下的罚款；
（二）违反本条例第四十九条规定，物业服务企业未在规定期限内退出物业管理区域的，处五万元以上二十万元以下的罚款；
（三）违反本条例第五十三条规定，物业服务企业对物业管理违法行为未予以劝阻、制止，或者未及时报告有关主管部门的，可以处一千元以上五千元以下的罚款；
（四）违反本条例第五十六条第一款规定，物业服务企业未单独列账、独立核算的，处三万元以上十万元以下的罚款；挪用公共收益的，给予警告，没收违法所得，可以并处挪用资金二倍以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b8e68550ffb2_81 := inBand 1000000 5000000
theorem rule_b8e68550ffb2_81 (fen : Nat) :
    check_b8e68550ffb2_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b8e68550ffb2_81 999999, check_b8e68550ffb2_81 1000000, check_b8e68550ffb2_81 5000000, check_b8e68550ffb2_81 5000001) =
    (false, true, true, false) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第八十二条　第三方机构违反本条例规定，在物业项目承接查验、物业服务标准和费用测算、物业服务质量评估活动中，出具有虚假内容、误导性陈述、重大遗漏的评估报告的，由县级市（区）物业管理主管部门责令限期改正，没收违法所得，处三万元以上五万元以下的罚款；造成当事人损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_b8e68550ffb2_82 := inBand 3000000 5000000
theorem rule_b8e68550ffb2_82 (fen : Nat) :
    check_b8e68550ffb2_82 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_b8e68550ffb2_82 2999999, check_b8e68550ffb2_82 3000000, check_b8e68550ffb2_82 5000000, check_b8e68550ffb2_82 5000001) =
    (false, true, true, false) := by decide

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文
第四十七条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_d736eb92c986_47 := reached 20251001
theorem rule_d736eb92c986_47 (d : Nat) (h : check_d736eb92c986_47 d) (later : Nat) (le : d ≤ later) :
    check_d736eb92c986_47 later := reached_later h le
example : ¬ check_d736eb92c986_47 20250930 ∧ check_d736eb92c986_47 20251001 := by
  unfold check_d736eb92c986_47 reached
  decide

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文
第四十八条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_d3c245e3de8e_48 := reached 20240901
theorem rule_d3c245e3de8e_48 (d : Nat) (h : check_d3c245e3de8e_48 d) (later : Nat) (le : d ≤ later) :
    check_d3c245e3de8e_48 later := reached_later h le
example : ¬ check_d3c245e3de8e_48 20240831 ∧ check_d3c245e3de8e_48 20240901 := by
  unfold check_d3c245e3de8e_48 reached
  decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第二十条　申请公共汽车线路运营权应当符合下列条件：
（一）具有企业法人营业执照；
（二）具有符合运营线路要求的运营车辆或者提供保证符合国家有关标准和规定车辆的承诺书；
（三）具有合理可行、符合安全运营要求的线路运营方案；
（四）具有与其业务相适应的经营场所、设施设备和停车场地；
（五）具有健全的经营服务管理制度、安全生产管理制度和服务质量保障制度；
（六）具有相应的管理人员和与运营业务相适应的从业人员；
（七）法律、法规规定的其他条件。
全部条件 · 「申请公共汽车线路运营权应当符合下列条件：」
-/
def check_f610e5a9c0ba_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_f610e5a9c0ba_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f610e5a9c0ba_20 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_f610e5a9c0ba_20, and_assoc]
example : (check_f610e5a9c0ba_20 true true true true true true true, check_f610e5a9c0ba_20 true true true true true true false, check_f610e5a9c0ba_20 false true true true true true true) =
    (true, false, false) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第二十八条　交通运输主管部门应当建立公共汽车客运服务质量监督的公众参与机制。定期发放乘客意见表，聘请第三方定期对公共汽车客运整体情况进行满意度调查，并向社会公布调查结果。
交通运输主管部门应当通过公布监督投诉电话、电子邮箱、网络平台等方式，接受公众对公共汽车客运服务和管理的建议和投诉。对使用真实姓名并提供联系方式的建议人、投诉人，应当在七个工作日内答复相关处理情况。
工作日数余量 · 「七个工作日内」
-/
def check_f610e5a9c0ba_28 := remaining .workday 7
theorem rule_f610e5a9c0ba_28 (used : Nat) :
    (∃ r : Int, check_f610e5a9c0ba_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f610e5a9c0ba_28 .workday 6, check_f610e5a9c0ba_28 .workday 7, check_f610e5a9c0ba_28 .workday 8, check_f610e5a9c0ba_28 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第四十七条　任何单位和个人都有保护公共汽车及客运服务设施的义务，不得有下列行为：
（一）破坏、盗窃公共汽车、设施设备；
（二）擅自关闭、侵占、拆除、迁移、毁坏公共汽车客运服务设施、安全设施或者挪作他用；
（三）覆盖、涂写、刻画，污损站台、站牌、候车亭，擅自张挂、张贴宣传品等；
（四）擅自利用公共汽车或者相关设施设置广告装置；
（五）其他影响公共汽车、客运服务设施功能和安全的行为。
禁止行为 · 「任何单位和个人都有保护公共汽车及客运服务设施的义务，不得有下列行为：」
-/
def check_f610e5a9c0ba_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f610e5a9c0ba_47 (x1 x2 x3 x4 x5 : Bool) :
    check_f610e5a9c0ba_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f610e5a9c0ba_47, and_assoc]
example : (check_f610e5a9c0ba_47 false false false false false, check_f610e5a9c0ba_47 false false false false true, check_f610e5a9c0ba_47 true false false false false) =
    (false, true, true) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第四十九条　违反本条例规定，公共汽车客运服务设施日常管理单位未按照规定对设施进行管理和维护的，由交通运输主管部门责令限期改正；逾期未改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_f610e5a9c0ba_49 := inBand 300000 1000000
theorem rule_f610e5a9c0ba_49 (fen : Nat) :
    check_f610e5a9c0ba_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_f610e5a9c0ba_49 299999, check_f610e5a9c0ba_49 300000, check_f610e5a9c0ba_49 1000000, check_f610e5a9c0ba_49 1000001) =
    (false, true, true, false) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第五十条　违反本条例规定，公共汽车客运经营企业未按照规定安装、使用或者故意破坏视频监控设备和卫星定位行车安全信息设备，或者未按照规定及时提供计划、统计报表、动态监控等数据、信息的，由交通运输主管部门责令限期改正；逾期未改正的，处一千元以上三千元以下罚款；情节严重的，可以并处吊销相应的道路运输经营许可证件或者核减相应的经营范围。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_f610e5a9c0ba_50 := inBand 100000 300000
theorem rule_f610e5a9c0ba_50 (fen : Nat) :
    check_f610e5a9c0ba_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_f610e5a9c0ba_50 99999, check_f610e5a9c0ba_50 100000, check_f610e5a9c0ba_50 300000, check_f610e5a9c0ba_50 300001) =
    (false, true, true, false) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第五十一条　违反本条例规定，公共汽车客运经营企业有下列行为之一的，由交通运输主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款：
（一）未定期对公共汽车安全设施、设备进行检测、维护、更新的；
（二）未在公共汽车和场站的醒目位置设置安全警示标志、安全疏散示意图和安全应急设备的；
（三）聘用不具备本条例规定条件的人员担任驾驶员、乘务员的；
（四）未对驾驶员、乘务员等进行培训考核的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f610e5a9c0ba_51 := inBand 500000 1000000
theorem rule_f610e5a9c0ba_51 (fen : Nat) :
    check_f610e5a9c0ba_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f610e5a9c0ba_51 499999, check_f610e5a9c0ba_51 500000, check_f610e5a9c0ba_51 1000000, check_f610e5a9c0ba_51 1000001) =
    (false, true, true, false) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第五十二条　违反本条例规定，在公共汽车场站及其门前道路、公交站台及其沿道道路擅自停放非机动车、堆放杂物或者摆摊设点的，由城市管理主管部门依法处理。
违反本条例规定，覆盖、涂写、刻画，污损站台、站牌、候车亭，擅自张挂、张贴宣传品等的，由城市管理主管部门责令限期改正，采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款。其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处二千元以上二万元以下罚款。造成损失的，依法承担赔偿责任。
违反本条例规定，擅自关闭、侵占、拆除、迁移、毁坏公共汽车客运服务设施、安全设施或者挪作他用，擅自利用公共汽车或者相关设施设置广告装置的，由交通运输主管部门责令改正，对损坏的设施和车辆依法赔偿，并对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_f610e5a9c0ba_52 := inBand 10000 100000
theorem rule_f610e5a9c0ba_52 (fen : Nat) :
    check_f610e5a9c0ba_52 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_f610e5a9c0ba_52 9999, check_f610e5a9c0ba_52 10000, check_f610e5a9c0ba_52 100000, check_f610e5a9c0ba_52 100001) =
    (false, true, true, false) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第五条　居（村）民委员会以及物业服务企业应当开展依法养犬、文明养犬的宣传教育。
居（村）民委员会应当调解因养犬引起的纠纷。
物业服务企业应当对本物业管理区域内的违法养犬行为进行劝阻，对犬吠扰民、犬只伤人等情况予以记录，并及时向公安机关报告；未委托物业服务企业实施物业管理的，由居（村）民委员会进行劝阻、记录、报告。
个人和单位养犬的，应当自养犬之日起七日内告知物业服务企业或者所在地居（村）民委员会。
动物诊疗机构、犬只相关经营单位、相关社会团体以及其他有关单位应当积极协助和参与养犬管理工作。鼓励民间组织和个人依法从事养犬培训、犬只救助、犬只训练等活动。
日数余量 · 「自养犬之日起七日内」
-/
def check_c36c09a03563_5 := remaining .day 7
theorem rule_c36c09a03563_5 (used : Nat) :
    (∃ r : Int, check_c36c09a03563_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c36c09a03563_5 .day 6, check_c36c09a03563_5 .day 7, check_c36c09a03563_5 .day 8, check_c36c09a03563_5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第十条　个人养犬的，在重点管理区内，每户限养一只。
重点管理区内准养犬只繁殖幼犬的，养犬人应当自幼犬出生之日起九十日内将超过限养数量的犬只妥善处置或者送至犬只留检机构。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_c36c09a03563_10 := remaining .day 90
theorem rule_c36c09a03563_10 (used : Nat) :
    (∃ r : Int, check_c36c09a03563_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_c36c09a03563_10 .day 89, check_c36c09a03563_10 .day 90, check_c36c09a03563_10 .day 91, check_c36c09a03563_10 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第十四条　公安机关自受理养犬登记申请之日起五个工作日内作出是否准予登记的决定。符合登记条件的，应当予以登记，发放养犬登记证、犬只识别牌，并为犬只植入或者佩戴电子身份标识；不符合登记条件的，不予登记并书面说明理由，一并告知申请人七日内将犬只妥善处置或者送至犬只留检机构。
养犬登记有效期根据犬只狂犬病免疫有效期确定，并由公安机关书面告知养犬人。有效期届满前，养犬人应当再次为犬只进行狂犬病疫苗接种，凭有效的犬只狂犬病免疫证明办理延续登记。
公安机关在发放养犬登记证时，应当开展依法养犬、文明养犬教育。
工作日数余量 · 「自受理养犬登记申请之日起五个工作日内」
-/
def check_c36c09a03563_14 := remaining .workday 5
theorem rule_c36c09a03563_14 (used : Nat) :
    (∃ r : Int, check_c36c09a03563_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c36c09a03563_14 .workday 4, check_c36c09a03563_14 .workday 5, check_c36c09a03563_14 .workday 6, check_c36c09a03563_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第十五条　养犬人、登记的养犬地址发生变更的，养犬人应当自变更之日起十五日内办理变更登记。
犬只死亡、放弃饲养犬只或者犬只丢失无法找回的，养犬人应当自相关事项发生之日起十五日内书面告知公安机关，申请办理注销登记。
变更登记、注销登记以及补办养犬登记证、犬只识别牌，应当到养犬登记办理场所或者通过养犬管理服务信息系统办理。
日数余量 · 「自变更之日起十五日内」
-/
def check_c36c09a03563_15 := remaining .day 15
theorem rule_c36c09a03563_15 (used : Nat) :
    (∃ r : Int, check_c36c09a03563_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c36c09a03563_15 .day 14, check_c36c09a03563_15 .day 15, check_c36c09a03563_15 .day 16, check_c36c09a03563_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第十八条　养犬人或者犬只管理人是养犬管理的责任主体，应当依法养犬、文明养犬，不得有下列行为：
（一）干扰他人正常工作、生活；
（二）驱使、放任犬只恐吓他人；
（三）影响交通秩序和安全；
（四）影响环境卫生、破坏公共设施；
（五）中小学以及幼儿园上学放学时在校门周边遛犬；
（六）在住宅楼、办公楼的公共楼道、楼顶、架空层、地下车库等共有部分饲养犬只、遛犬；
（七）遗弃、虐待犬只；
（八）随意弃置犬只尸体；
（九）法律、法规规定的其他禁止行为。
禁止行为 · 「养犬人或者犬只管理人是养犬管理的责任主体，应当依法养犬、文明养犬，不得有下列行为：」
-/
def check_c36c09a03563_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c36c09a03563_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c36c09a03563_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c36c09a03563_18, and_assoc]
example : (check_c36c09a03563_18 false false false false false false false false false, check_c36c09a03563_18 false false false false false false false false true, check_c36c09a03563_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第二十六条　违反本条例第七条规定，养犬人对饲养的犬只未按照规定免疫接种狂犬病疫苗的，由农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由养犬人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c36c09a03563_26 := inBand 100000 500000
theorem rule_c36c09a03563_26 (fen : Nat) :
    check_c36c09a03563_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c36c09a03563_26 99999, check_c36c09a03563_26 100000, check_c36c09a03563_26 500000, check_c36c09a03563_26 500001) =
    (false, true, true, false) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第二十七条　违反本条例第九条第一款规定，养犬人饲养禁养犬只的，由公安机关责令限期改正，处五百元以上五千元以下罚款；逾期不改正的，没收犬只。违法饲养禁养犬只，对他人造成伤害的，公安机关对养犬人五年内不予办理养犬登记。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c36c09a03563_27 := inBand 50000 500000
theorem rule_c36c09a03563_27 (fen : Nat) :
    check_c36c09a03563_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c36c09a03563_27 49999, check_c36c09a03563_27 50000, check_c36c09a03563_27 500000, check_c36c09a03563_27 500001) =
    (false, true, true, false) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第二十八条　违反本条例第十条第一款规定，养犬人饲养犬只超过限养数量的，由公安机关责令限期改正，处二百元以上二千元以下罚款；逾期不改正的，没收超过限养数量的犬只。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_c36c09a03563_28 := inBand 20000 200000
theorem rule_c36c09a03563_28 (fen : Nat) :
    check_c36c09a03563_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c36c09a03563_28 19999, check_c36c09a03563_28 20000, check_c36c09a03563_28 200000, check_c36c09a03563_28 200001) =
    (false, true, true, false) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第二十九条　违反本条例第十一条规定，养犬人未办理养犬登记的，由公安机关责令限期改正，可以处警告或者五百元以上二千元以下罚款；逾期不改正的，没收犬只。
违反本条例第十五条第一款规定，养犬人未按期办理变更登记的，由公安机关责令限期改正，可以处警告或者二百元以上一千元以下罚款；逾期不改正的，吊销养犬登记证，没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_c36c09a03563_29 := inBand 50000 200000
theorem rule_c36c09a03563_29 (fen : Nat) :
    check_c36c09a03563_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c36c09a03563_29 49999, check_c36c09a03563_29 50000, check_c36c09a03563_29 200000, check_c36c09a03563_29 200001) =
    (false, true, true, false) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第三十条　违反本条例第十八条规定，养犬人有下列行为之一的，由公安机关按照下列规定予以处罚：
（一）在住宅楼、办公楼的公共楼道、楼顶、架空层、地下车库等共有部分饲养犬只的，责令改正，可以处警告或者二百元以上一千元以下罚款；在地下车库遛犬污染环境的，责令改正，可以处警告或者五十元以上五百元以下罚款。
（二）遗弃犬只的，处五百元以上三千元以下罚款，吊销养犬登记证。
（三）虐待犬只的，处五百元以上三千元以下罚款；造成严重社会影响的，吊销养犬登记证，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c36c09a03563_30 := inBand 20000 100000
theorem rule_c36c09a03563_30 (fen : Nat) :
    check_c36c09a03563_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c36c09a03563_30 19999, check_c36c09a03563_30 20000, check_c36c09a03563_30 100000, check_c36c09a03563_30 100001) =
    (false, true, true, false) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第三十一条　违反本条例第十九条第一款第一项规定，携犬出户未为犬只佩戴犬只识别牌的，由公安机关责令改正，可以处警告或者五十元以上五百元以下罚款。
违反本条例第十九条第二款第一项规定，未按规定束牵引带牵引犬只或者由无民事行为能力人、限制民事行为能力人单独携犬出户的，由公安机关责令改正，可以处警告或者五十元以上五百元以下罚款。
违反本条例第十九条第二款第三项规定，携犬出户未即时清理犬只粪便的，由城市管理主管部门责令改正；拒不改正的，处五十元以上五百元以下罚款。
违反本条例第十九条第三款规定，未采取有效措施导致犬只自行出户的，由公安机关责令改正，可以处警告或者五十元以上五百元以下罚款。
违反本条例第十九条第四款规定，未对犬只进行拴养或者圈养，除进行免疫、办理养犬登记、诊疗等必要情形外携犬外出或者未采取安全防范措施的，由公安机关责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_c36c09a03563_31 := inBand 50000 200000
theorem rule_c36c09a03563_31 (fen : Nat) :
    check_c36c09a03563_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c36c09a03563_31 49999, check_c36c09a03563_31 50000, check_c36c09a03563_31 200000, check_c36c09a03563_31 200001) =
    (false, true, true, false) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第三十三条　违反本条例第二十五条第三款规定，销售烈性犬只的，由公安机关责令改正，处五千元以上二万元以下罚款。
违反本条例第二十五条第五款规定，经营活动干扰他人正常工作、生活的，由公安机关责令改正；拒不改正的，处五百元以上二千元以下罚款。
违反本条例第二十五条第五款规定，经营活动污染环境的，由城市管理主管部门责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c36c09a03563_33 := inBand 500000 2000000
theorem rule_c36c09a03563_33 (fen : Nat) :
    check_c36c09a03563_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c36c09a03563_33 499999, check_c36c09a03563_33 500000, check_c36c09a03563_33 2000000, check_c36c09a03563_33 2000001) =
    (false, true, true, false) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文
第五十八条　市人民代表大会及其常务委员会制定的地方性法规在审议通过的两个月前，由法制工作委员会将法规草案及有关资料报省人民代表大会常务委员会法制工作委员会征求意见。
地方性法规在审议通过之日起十五日内，报请省人民代表大会常务委员会批准。
日数余量 · 「十五日内」
-/
def check_35f278c2ae71_58 := remaining .day 15
theorem rule_35f278c2ae71_58 (used : Nat) :
    (∃ r : Int, check_35f278c2ae71_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_35f278c2ae71_58 .day 14, check_35f278c2ae71_58 .day 15, check_35f278c2ae71_58 .day 16, check_35f278c2ae71_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文
第六十八条　地方性法规解释草案由法制工作委员会拟订，经主任会议决定列入常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《常州市人民代表大会常务委员会公报》、常州人大网和《常州日报》上刊载。
常务委员会对地方性法规的解释，在审议通过前应当报省人民代表大会常务委员会法制工作委员会征求意见。
常务委员会对地方性法规的解释，应当在公布后三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_35f278c2ae71_68 := remaining .day 30
theorem rule_35f278c2ae71_68 (used : Nat) :
    (∃ r : Int, check_35f278c2ae71_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35f278c2ae71_68 .day 29, check_35f278c2ae71_68 .day 30, check_35f278c2ae71_68 .day 31, check_35f278c2ae71_68 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文
第五十条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_7164a3c0e01f_50 := reached 20231001
theorem rule_7164a3c0e01f_50 (d : Nat) (h : check_7164a3c0e01f_50 d) (later : Nat) (le : d ≤ later) :
    check_7164a3c0e01f_50 later := reached_later h le
example : ¬ check_7164a3c0e01f_50 20230930 ∧ check_7164a3c0e01f_50 20231001 := by
  unfold check_7164a3c0e01f_50 reached
  decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第三十七条　历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段核心保护范围内，拆除文物保护单位、不可移动文物、历史建筑以外的建筑物、构筑物或者其他设施的，应当向市、辖市城乡规划行政主管部门提出申请。市、辖市城乡规划行政主管部门应当会同同级文物行政主管部门进行审查，并在受理之日起二十个工作日内作出决定。
工作日数余量 · 「二十个工作日内」
-/
def check_b939f66f4944_37 := remaining .workday 20
theorem rule_b939f66f4944_37 (used : Nat) :
    (∃ r : Int, check_b939f66f4944_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_b939f66f4944_37 .workday 19, check_b939f66f4944_37 .workday 20, check_b939f66f4944_37 .workday 21, check_b939f66f4944_37 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第六十条　违反本条例规定，国家机关及其工作人员有下列情形之一的，由市、辖市（区）人民政府或者有关行政主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未组织编制保护规划的；
（二）未按照法定程序组织编制、修改、公布保护规划和确定、调整保护名录的；
（三）未按照法定程序或者未按照保护规划的要求履行审批职责的；
（四）未制定适应保护需要的保障方案的；
（五）未履行对历史建筑和传统风貌建筑安全监管职责的；
（六）未履行或者未按照要求履行其他相应职责，导致历史文化名城保护工作受到严重影响，或者列入保护名录的对象历史、艺术、科学、社会、文化等价值受到破坏性影响的。
任一情形 · 「违反本条例规定，国家机关及其工作人员有下列情形之一的，由市、辖市（区）人民政府或者有关行政主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b939f66f4944_60 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b939f66f4944_60 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b939f66f4944_60 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b939f66f4944_60, and_assoc]
example : (check_b939f66f4944_60 false false false false false false, check_b939f66f4944_60 false false false false false true, check_b939f66f4944_60 true false false false false false) =
    (false, true, true) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第六十二条　保护责任人未按照规定履行保护责任，对历史建筑的历史、艺术、科学、社会、文化等价值造成破坏性影响的，由城乡规划行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
保护责任人未按照规定履行保护责任，对传统风貌建筑造成损坏的，由城乡规划行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二万元以上十万元以下的罚款，对个人并处三千元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b939f66f4944_62 := inBand 5000000 10000000
theorem rule_b939f66f4944_62 (fen : Nat) :
    check_b939f66f4944_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b939f66f4944_62 4999999, check_b939f66f4944_62 5000000, check_b939f66f4944_62 10000000, check_b939f66f4944_62 10000001) =
    (false, true, true, false) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第六十三条　违反本条例第三十四条规定，有下列情形之一的，由城乡规划行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_b939f66f4944_63 := inBand 50000000 100000000
theorem rule_b939f66f4944_63 (fen : Nat) :
    check_b939f66f4944_63 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_b939f66f4944_63 49999999, check_b939f66f4944_63 50000000, check_b939f66f4944_63 100000000, check_b939f66f4944_63 100000001) =
    (false, true, true, false) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第六十四条　违反本条例第三十七条规定，擅自拆除历史文化街区、历史文化名镇、历史文化名村核心保护范围内文物保护单位、不可移动文物、历史建筑以外建筑物、构筑物或者其他设施的，由城乡规划行政主管部门按照国务院《历史文化名城名镇名村保护条例》的有关规定进行处罚。
擅自拆除中国传统村落、历史地段核心保护范围内文物保护单位、不可移动文物、历史建筑以外建筑物、构筑物或者其他设施的，由城乡规划行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b939f66f4944_64 := inBand 5000000 10000000
theorem rule_b939f66f4944_64 (fen : Nat) :
    check_b939f66f4944_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b939f66f4944_64 4999999, check_b939f66f4944_64 5000000, check_b939f66f4944_64 10000000, check_b939f66f4944_64 10000001) =
    (false, true, true, false) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第六十五条　违反本条例第四十八条第四款规定，擅自设置、移动、涂改或者损毁保护标志、标识的，由城乡规划行政主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b939f66f4944_65 := inBand 1000000 5000000
theorem rule_b939f66f4944_65 (fen : Nat) :
    check_b939f66f4944_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b939f66f4944_65 999999, check_b939f66f4944_65 1000000, check_b939f66f4944_65 5000000, check_b939f66f4944_65 5000001) =
    (false, true, true, false) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文
第三十四条　禁止下列危及地下管线安全和妨碍地下管线正常使用的行为：
（一）擅自占压地下管线进行建设活动；
（二）损坏或者擅自占用、迁移、接驳地下管线；
（三）在地下管线保护范围内取土、采石、用火；
（四）在地下管线保护范围内倾倒垃圾，排放污水、施工浊水、腐蚀性液体和气体，堆放易燃、易爆、腐蚀性物质；
（五）在地下管线保护范围内种植可能损坏地下管线的深根植物；
（六）损毁、覆盖、涂改或者擅自拆除、移动地下管线安全警示标志；
（七）法律、法规、规章规定的其他危及地下管线安全和妨碍地下管线正常使用的行为。
禁止行为 · 「禁止下列危及地下管线安全和妨碍地下管线正常使用的行为：」
-/
def check_365cc74902ec_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_365cc74902ec_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_365cc74902ec_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_365cc74902ec_34, and_assoc]
example : (check_365cc74902ec_34 false false false false false false false, check_365cc74902ec_34 false false false false false false true, check_365cc74902ec_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文
第五十条　违反本条例第四十三条第一款规定，负责汇交管线数据的单位未在规定期限内或者未按照地下管线入库数据标准向自然资源和规划主管部门汇交管线数据的，由自然资源和规划主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_365cc74902ec_50 := inBand 1000000 3000000
theorem rule_365cc74902ec_50 (fen : Nat) :
    check_365cc74902ec_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_365cc74902ec_50 999999, check_365cc74902ec_50 1000000, check_365cc74902ec_50 3000000, check_365cc74902ec_50 3000001) =
    (false, true, true, false) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文
第五十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_365cc74902ec_52 := reached 20250701
theorem rule_365cc74902ec_52 (d : Nat) (h : check_365cc74902ec_52 d) (later : Nat) (le : d ≤ later) :
    check_365cc74902ec_52 later := reached_later h le
example : ¬ check_365cc74902ec_52 20250630 ∧ check_365cc74902ec_52 20250701 := by
  unfold check_365cc74902ec_52 reached
  decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文
第二十八条　树木影响交通、电力、通信、有线电视等公共设施安全运行需要修剪的，相关单位应当会同绿化管理责任人依法依规进行修剪。
因不可抗力致使树木危及管线安全等公共安全的，相关单位可以先行实施扶正、移植或者砍伐，排除安全隐患，但是应当及时告知绿化管理责任人，并在险情排除后五个工作日内报告城市绿化主管部门。
工作日数余量 · 「五个工作日内」
-/
def check_262b98132db9_28 := remaining .workday 5
theorem rule_262b98132db9_28 (used : Nat) :
    (∃ r : Int, check_262b98132db9_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_262b98132db9_28 .workday 4, check_262b98132db9_28 .workday 5, check_262b98132db9_28 .workday 6, check_262b98132db9_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文
第三十六条　违反本条例第二十一条第一款规定，临时占用绿地未设立告示牌的，由城市绿化主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本条例第二十一条第二款规定，临时占用绿地期限届满未恢复绿地原状的，由城市绿化主管部门责令限期改正，可以处所占绿地面积每平方米五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_262b98132db9_36 := inBand 100000 500000
theorem rule_262b98132db9_36 (fen : Nat) :
    check_262b98132db9_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_262b98132db9_36 99999, check_262b98132db9_36 100000, check_262b98132db9_36 500000, check_262b98132db9_36 500001) =
    (false, true, true, false) := by decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文
第三十八条　违反本条例第二十九条规定，损害城市绿化的，由城市绿化主管部门责令停止违法行为，恢复原状，造成损失的，承担赔偿责任，可以处损失费三倍以上五倍以下罚款；未造成损失的，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_262b98132db9_38 := inBand 5000 50000
theorem rule_262b98132db9_38 (fen : Nat) :
    check_262b98132db9_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_262b98132db9_38 4999, check_262b98132db9_38 5000, check_262b98132db9_38 50000, check_262b98132db9_38 50001) =
    (false, true, true, false) := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第十六条　在一般保护区内，禁止下列行为：
（一）新建、改建、扩建排放含持久性有机污染物和含汞、镉、铅、砷、硫、铬、氰化物、磷、氮等污染物的建设项目；
（二）新建、改建、扩建化学制浆造纸、制革、电镀、印制线路板、印染、染料、炼油、炼焦、农药、石棉、水泥、玻璃、冶炼、酿造、淀粉、化工、医药等建设项目；
（三）排放污染环境的有机毒物；
（四）设置高尔夫球场或者从事水上餐饮经营；
（五）设置废物回收（加工）场、有毒有害物品仓库、堆栈、煤场、灰场或者垃圾填埋场；
（六）设置排污口；
（七）设置屠宰场、畜禽养殖场、畜禽养殖小区；
（八）设置剧毒物质或者危险化学品贮存、运输设施；
（九）新建、改建、扩建对水体污染严重的其他建设项目，或者从事法律、法规禁止的其他活动。
禁止行为 · 「在一般保护区内，禁止下列行为：」
-/
def check_766cd8f4d8c7_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_766cd8f4d8c7_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_766cd8f4d8c7_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_766cd8f4d8c7_16, and_assoc]
example : (check_766cd8f4d8c7_16 false false false false false false false false false, check_766cd8f4d8c7_16 false false false false false false false false true, check_766cd8f4d8c7_16 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第十七条　在重要保护区内，除禁止本条例第十六条规定的行为外，禁止下列行为：
（一）从事危险化学品装卸作业或者煤炭、矿砂、水泥等散货装卸作业；
（二）围垦河道和滩地，或者从事围网、网箱养殖；
（三）设置水上娱乐设施（场所），从事船舶、机动车等修造、拆解作业，或者在水域内采砂、取土；
（四）新建、改建、扩建排放污染物的其他建设项目，或者从事法律、法规禁止的其他活动。
禁止行为 · 「在重要保护区内，除禁止本条例第十六条规定的行为外，禁止下列行为：」
-/
def check_766cd8f4d8c7_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_766cd8f4d8c7_17 (x1 x2 x3 x4 : Bool) :
    check_766cd8f4d8c7_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_766cd8f4d8c7_17, and_assoc]
example : (check_766cd8f4d8c7_17 false false false false, check_766cd8f4d8c7_17 false false false true, check_766cd8f4d8c7_17 true false false false) =
    (false, true, true) := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第四十二条　违反本条例第十七条规定，依照下列规定追究法律责任：
（一）从事危险化学品装卸作业或者煤炭、矿砂、水泥等散货装卸作业的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）从事围网、网箱养殖的，由生态环境主管部门责令停止违法行为，限期拆除违法设施，处三千元以上一万元以下罚款，逾期不拆除的，依法代为拆除；
（三）新建、改建、扩建排放污染物的建设项目的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_766cd8f4d8c7_42 := inBand 300000 1000000
theorem rule_766cd8f4d8c7_42 (fen : Nat) :
    check_766cd8f4d8c7_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_766cd8f4d8c7_42 299999, check_766cd8f4d8c7_42 300000, check_766cd8f4d8c7_42 1000000, check_766cd8f4d8c7_42 1000001) =
    (false, true, true, false) := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第四十三条　违反本条例第十八条第一款第四项规定，组织进行垂钓或者其他可能污染水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；个人游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处一百元以上五百元以下罚款。
在本条例第十条第一项规定的区域内从事围网、网箱养殖的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_766cd8f4d8c7_43 := inBand 10000 50000
theorem rule_766cd8f4d8c7_43 (fen : Nat) :
    check_766cd8f4d8c7_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_766cd8f4d8c7_43 9999, check_766cd8f4d8c7_43 10000, check_766cd8f4d8c7_43 50000, check_766cd8f4d8c7_43 50001) =
    (false, true, true, false) := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第四十四条　违反本条例第三十条第二款规定，侵占、损毁、擅自移动生态环境监测设施设备（含污染物排放自动监测设备）及其通信线路或者改变其用途的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_766cd8f4d8c7_44 := inBand 2000000 20000000
theorem rule_766cd8f4d8c7_44 (fen : Nat) :
    check_766cd8f4d8c7_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_766cd8f4d8c7_44 1999999, check_766cd8f4d8c7_44 2000000, check_766cd8f4d8c7_44 20000000, check_766cd8f4d8c7_44 20000001) =
    (false, true, true, false) := by decide

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文
第五十六条　违反本条例第十七条第一款规定，擅自拆除社区养老服务用房或者其他规划用于社区养老服务的设施的，由民政部门责令限期改正；逾期不改正的，责令退还建设补贴和有关费用，处五万元以上五十万元以下罚款，情节严重的处五十万元以上一百万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_6849e1409f67_56 := inBand 5000000 50000000
theorem rule_6849e1409f67_56 (fen : Nat) :
    check_6849e1409f67_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6849e1409f67_56 4999999, check_6849e1409f67_56 5000000, check_6849e1409f67_56 50000000, check_6849e1409f67_56 50000001) =
    (false, true, true, false) := by decide

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文
第六十条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_6849e1409f67_60 := reached 20250701
theorem rule_6849e1409f67_60 (d : Nat) (h : check_6849e1409f67_60 d) (later : Nat) (le : d ≤ later) :
    check_6849e1409f67_60 later := reached_later h le
example : ¬ check_6849e1409f67_60 20250630 ∧ check_6849e1409f67_60 20250701 := by
  unfold check_6849e1409f67_60 reached
  decide

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文
第四十四条　违反本条例第十九条第一款规定，消防安全统一管理人不具有维护保养检测能力，且未依法委托符合从业条件的消防技术服务机构或者具有相应资质的消防设施施工单位开展维护保养和检测的，由消防救援部门责令限期改正，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_245a87d91a38_44 := inBand 100000 500000
theorem rule_245a87d91a38_44 (fen : Nat) :
    check_245a87d91a38_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_245a87d91a38_44 99999, check_245a87d91a38_44 100000, check_245a87d91a38_44 500000, check_245a87d91a38_44 500001) =
    (false, true, true, false) := by decide

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文
第五十四条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_5e1a84009411_54 := reached 20240601
theorem rule_5e1a84009411_54 (d : Nat) (h : check_5e1a84009411_54 d) (later : Nat) (le : d ≤ later) :
    check_5e1a84009411_54 later := reached_later h le
example : ¬ check_5e1a84009411_54 20240531 ∧ check_5e1a84009411_54 20240601 := by
  unfold check_5e1a84009411_54 reached
  decide

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文
第四十八条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_9009cfd5370c_48 := reached 20240301
theorem rule_9009cfd5370c_48 (d : Nat) (h : check_9009cfd5370c_48 d) (later : Nat) (le : d ≤ later) :
    check_9009cfd5370c_48 later := reached_later h le
example : ¬ check_9009cfd5370c_48 20240229 ∧ check_9009cfd5370c_48 20240301 := by
  unfold check_9009cfd5370c_48 reached
  decide

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文
第三十三条　违反本条例第十七条规定，未按照导则设置相关设施设备，对焦溪古镇历史风貌造成破坏的，由城市管理部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_26eddc1a7457_33 := inBand 10000 100000
theorem rule_26eddc1a7457_33 (fen : Nat) :
    check_26eddc1a7457_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_26eddc1a7457_33 9999, check_26eddc1a7457_33 10000, check_26eddc1a7457_33 100000, check_26eddc1a7457_33 100001) =
    (false, true, true, false) := by decide

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文
第五十五条　违反本条例第二十条第一项规定，管理责任人未按照规定设置生活垃圾分类收集设施设备的，由城市管理主管部门责令限期改正；逾期未改正的，处一千元以上一万元以下罚款。
违反本条例第二十条第三项规定，管理责任人未将已分类的生活垃圾分别交由符合相应要求的单位进行收集、运输的，由城市管理主管部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_677d81819e91_55 := inBand 100000 1000000
theorem rule_677d81819e91_55 (fen : Nat) :
    check_677d81819e91_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_677d81819e91_55 99999, check_677d81819e91_55 100000, check_677d81819e91_55 1000000, check_677d81819e91_55 1000001) =
    (false, true, true, false) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第十九条　电梯使用单位是电梯使用安全的责任主体，应当对电梯使用安全负责，履行下列安全管理义务：
（一）配备满足需要的电梯安全管理人员，每个物业管理区域应当至少配备一名电梯安全管理人员并在管理区域内公示；
（二）制定资金保障、日常巡查、定期报检、安全培训、意外事件或者事故的应急专项预案与应急救援演练等安全管理制度，落实安全管理责任；
（三）依法办理电梯使用登记、变更登记、注销手续和提出定期检验要求；
（四）在电梯的显著位置张贴安全注意事项、设置有效的使用登记标志、救援标识等，并保持其完好；保持电梯紧急报警装置能够随时与安全管理值班人员实现有效联系；
（五）确保电梯安全运行的通风、温度、湿度、照度等环境要求，不得在电梯轿厢、机房、井道内安装或者放置与电梯运行无关的设施和物品，用于防爆场所以及建设工程等特殊环境下的电梯应当满足相应的使用管理要求；
（六）加强日常安全检查，发现隐患及时整改，对违反电梯使用规定的行为，予以劝阻；
（七）选择依法取得许可的单位实施电梯改造、修理和维护保养，监督电梯的维护保养质量，对维护保养记录进行确认；更换电梯维护保养单位的，在新维护保养合同生效之日起三十日内到原登记机关办理变更手续；
（八）电梯发生困人事件、伤人事故时，立即通知并协助电梯维护保养单位实施救援，采取措施安抚被困人员、救助受伤人员；
（九）电梯出现故障时，做好警戒工作，故障排除后方可继续使用；电梯需要停止运行超过二十四小时的，应当公告停止运行的原因和所需时间；
（十）建立电梯安全技术档案，并按照规定保存；使用单位发生变更的，应当及时移交电梯安全技术档案；
（十一）法律、法规和安全技术规范规定的其他电梯安全管理义务。
日数余量 · 「三十日内」
-/
def check_31a59af7b458_19 := remaining .day 30
theorem rule_31a59af7b458_19 (used : Nat) :
    (∃ r : Int, check_31a59af7b458_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_31a59af7b458_19 .day 29, check_31a59af7b458_19 .day 30, check_31a59af7b458_19 .day 31, check_31a59af7b458_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第三十四条　发现电梯使用单位有下列情形之一的，电梯维护保养单位应当及时向所在地特种设备安全监督管理部门报告：
（一）使用未经检验或者检验不合格电梯的；
（二）使用存在严重事故隐患或者已经报停、报废电梯的；
（三）违规进行电梯修理、改造或者其他严重危及电梯安全的行为。
任一情形 · 「发现电梯使用单位有下列情形之一的，电梯维护保养单位应当及时向所在地特种设备安全监督管理部门报告：」
-/
def check_31a59af7b458_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_31a59af7b458_34 (x1 x2 x3 : Bool) :
    check_31a59af7b458_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_31a59af7b458_34, and_assoc]
example : (check_31a59af7b458_34 false false false, check_31a59af7b458_34 false false true, check_31a59af7b458_34 true false false) =
    (false, true, true) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第三十五条　在本市从事电梯检验检测工作的机构，应当取得相应资质，遵守电梯检验检测相关规定，并在本市首次开展电梯检验检测工作之日起三十日内，将从业资质、固定办公场所、检验检测人员、质量保证体系和检验检测工作相关信息书面告知市特种设备安全监督管理部门。
日数余量 · 「三十日内」
-/
def check_31a59af7b458_35 := remaining .day 30
theorem rule_31a59af7b458_35 (used : Nat) :
    (∃ r : Int, check_31a59af7b458_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_31a59af7b458_35 .day 29, check_31a59af7b458_35 .day 30, check_31a59af7b458_35 .day 31, check_31a59af7b458_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第三十七条　电梯检验检测机构应当自接到检验要求之日起五个工作日内，与申请人约定现场检验时间，按期实施检验。
电梯检验检测机构完成在用电梯现场检验工作，不能在上次检验合格有效期届满前出具检验报告的，应当对检验报告发出之前该电梯能否继续使用提出书面意见。
电梯检验检测机构应当建立符合电梯动态监督管理要求的检验数据信息交换系统，并在出具检验报告当日，按照特种设备安全监督管理部门要求传输更新检验数据。
工作日数余量 · 「自接到检验要求之日起五个工作日内」
-/
def check_31a59af7b458_37 := remaining .workday 5
theorem rule_31a59af7b458_37 (used : Nat) :
    (∃ r : Int, check_31a59af7b458_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_31a59af7b458_37 .workday 4, check_31a59af7b458_37 .workday 5, check_31a59af7b458_37 .workday 6, check_31a59af7b458_37 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第五十四条　违反本条例规定，生产单位将报废的零部件用于电梯生产的，由特种设备安全监督管理部门责令改正，没收违法所得，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_31a59af7b458_54 := inBand 2000000 20000000
theorem rule_31a59af7b458_54 (fen : Nat) :
    check_31a59af7b458_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_31a59af7b458_54 1999999, check_31a59af7b458_54 2000000, check_31a59af7b458_54 20000000, check_31a59af7b458_54 20000001) =
    (false, true, true, false) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第五十五条　违反本条例规定，电梯安装、改造、修理、维护保养单位将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包的，由特种设备安全监督管理部门责令改正，没收违法所得，并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_31a59af7b458_55 := inBand 5000000 20000000
theorem rule_31a59af7b458_55 (fen : Nat) :
    check_31a59af7b458_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_31a59af7b458_55 4999999, check_31a59af7b458_55 5000000, check_31a59af7b458_55 20000000, check_31a59af7b458_55 20000001) =
    (false, true, true, false) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第五十六条　违反本条例规定，电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款：
（一）未保持电梯紧急报警装置正常运转的；
（二）未按照要求设置救援标识并保持其完好的；
（三）未及时移交电梯安全技术档案的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_31a59af7b458_56 := inBand 200000 2000000
theorem rule_31a59af7b458_56 (fen : Nat) :
    check_31a59af7b458_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_31a59af7b458_56 199999, check_31a59af7b458_56 200000, check_31a59af7b458_56 2000000, check_31a59af7b458_56 2000001) =
    (false, true, true, false) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第五十七条　违反本条例规定，公众聚集场所的电梯使用单位未配备视频监控设施，或者未能保证视频监控设施正常运行的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_31a59af7b458_57 := inBand 100000 500000
theorem rule_31a59af7b458_57 (fen : Nat) :
    check_31a59af7b458_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_31a59af7b458_57 99999, check_31a59af7b458_57 100000, check_31a59af7b458_57 500000, check_31a59af7b458_57 500001) =
    (false, true, true, false) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第五十八条　违反本条例规定，电梯安全评估单位出具虚假评估结论的，由特种设备安全监督管理部门责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_31a59af7b458_58 := inBand 5000000 20000000
theorem rule_31a59af7b458_58 (fen : Nat) :
    check_31a59af7b458_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_31a59af7b458_58 4999999, check_31a59af7b458_58 5000000, check_31a59af7b458_58 20000000, check_31a59af7b458_58 20000001) =
    (false, true, true, false) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第五十九条　违反本条例规定，电梯维护保养单位未在本市设置固定办公场所，或者未配备相应作业人员的，由市特种设备安全监督管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_31a59af7b458_59 := inBand 200000 2000000
theorem rule_31a59af7b458_59 (fen : Nat) :
    check_31a59af7b458_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_31a59af7b458_59 199999, check_31a59af7b458_59 200000, check_31a59af7b458_59 2000000, check_31a59af7b458_59 2000001) =
    (false, true, true, false) := by decide

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文
第七十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_b13862ed2e0b_76 := reached 20250101
theorem rule_b13862ed2e0b_76 (d : Nat) (h : check_b13862ed2e0b_76 d) (later : Nat) (le : d ≤ later) :
    check_b13862ed2e0b_76 later := reached_later h le
example : ¬ check_b13862ed2e0b_76 20241231 ∧ check_b13862ed2e0b_76 20250101 := by
  unfold check_b13862ed2e0b_76 reached
  decide

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文
第十条　租赁厂房的，租赁当事人应当依法签订书面租赁合同。租赁合同签订之日起三十日内，出租人应当按照规定备案；未按规定备案的，由住房城乡建设主管部门责令限期备案。厂房租赁合同备案具体办法由市住房城乡建设主管部门制定。
日数余量 · 「三十日内」
-/
def check_ea3d823dac28_10 := remaining .day 30
theorem rule_ea3d823dac28_10 (used : Nat) :
    (∃ r : Int, check_ea3d823dac28_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ea3d823dac28_10 .day 29, check_ea3d823dac28_10 .day 30, check_ea3d823dac28_10 .day 31, check_ea3d823dac28_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文
第二十二条　本规定自2026年2月1日起施行。
施行日 · 「本规定自2026年2月1日起施行。」
-/
def check_ea3d823dac28_22 := reached 20260201
theorem rule_ea3d823dac28_22 (d : Nat) (h : check_ea3d823dac28_22 d) (later : Nat) (le : d ≤ later) :
    check_ea3d823dac28_22 later := reached_later h le
example : ¬ check_ea3d823dac28_22 20260131 ∧ check_ea3d823dac28_22 20260201 := by
  unfold check_ea3d823dac28_22 reached
  decide

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文
第三条　在本市行政区域外注册登记的第三方平台提供者，应当在本市提供网络餐饮第三方平台服务之日起三十日内，将其在本市行政区域的实际运营机构名称、地址、负责人、联系方式等相关信息向市食品安全监督管理部门报告。
日数余量 · 「三十日内」
-/
def check_83b57a8ffa29_3 := remaining .day 30
theorem rule_83b57a8ffa29_3 (used : Nat) :
    (∃ r : Int, check_83b57a8ffa29_3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_83b57a8ffa29_3 .day 29, check_83b57a8ffa29_3 .day 30, check_83b57a8ffa29_3 .day 31, check_83b57a8ffa29_3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文
第十六条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_83b57a8ffa29_16 := reached 20240301
theorem rule_83b57a8ffa29_16 (d : Nat) (h : check_83b57a8ffa29_16 d) (later : Nat) (le : d ≤ later) :
    check_83b57a8ffa29_16 later := reached_later h le
example : ¬ check_83b57a8ffa29_16 20240229 ∧ check_83b57a8ffa29_16 20240301 := by
  unfold check_83b57a8ffa29_16 reached
  decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第十条　市自然资源和规划主管部门应当按照批准的轨道交通相关规划，做好轨道交通及衔接设施用地的控制管理。
轨道交通线网规划批准后至轨道交通工程开工前，应当设立轨道交通规划控制区，范围为：以规划线路中线为基线，每侧宽度六十米内；规划有多条线路平行通过地段，经专项研究确定。
在前款规定的轨道交通规划控制区范围内新建、改建、扩建建（构）筑物或者进行管线等工程建设，自然资源和规划等主管部门应当在行政许可前书面征求轨道交通经营单位的意见。轨道交通经营单位应当组织研究并在五个工作日内给予书面答复。
工作日数余量 · 「五个工作日内」
-/
def check_29712bb6cde3_10 := remaining .workday 5
theorem rule_29712bb6cde3_10 (used : Nat) :
    (∃ r : Int, check_29712bb6cde3_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_29712bb6cde3_10 .workday 4, check_29712bb6cde3_10 .workday 5, check_29712bb6cde3_10 .workday 6, check_29712bb6cde3_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第二十条　在控制保护区内进行下列活动，依法需要申请行政许可的，有关部门应当在行政许可前书面征求轨道交通经营单位的意见；依法不需要申请行政许可的，建设（作业）单位应当在作业前征得轨道交通经营单位的同意。轨道交通经营单位应当在五个工作日内给予书面答复：
（一）新建、改建、扩建或者拆除建（构）筑物；
（二）挖掘、爆破、地基加固、打井、基坑施工、桩基础施工、钻探、灌浆、喷锚、地下顶进作业；
（三）敷设或者搭架管线、吊装等架空作业；
（四）取土、采石、采砂、疏浚河道；
（五）对地下水产生影响的取用、回灌地下水作业和行为；
（六）大面积增加或者减少建（构）筑物载荷的活动；
（七）电焊、气焊或者使用明火等具有火灾危险的作业；
（八）其他可能危害轨道交通设施安全的活动。
工作日数余量 · 「五个工作日内」
-/
def check_29712bb6cde3_20 := remaining .workday 5
theorem rule_29712bb6cde3_20 (used : Nat) :
    (∃ r : Int, check_29712bb6cde3_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_29712bb6cde3_20 .workday 4, check_29712bb6cde3_20 .workday 5, check_29712bb6cde3_20 .workday 6, check_29712bb6cde3_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第三十七条　市交通运输主管部门和轨道交通经营单位应当分别建立投诉受理制度，接到乘客投诉后，应当及时处理，并在七个工作日内将处理结果告知乘客。
工作日数余量 · 「七个工作日内」
-/
def check_29712bb6cde3_37 := remaining .workday 7
theorem rule_29712bb6cde3_37 (used : Nat) :
    (∃ r : Int, check_29712bb6cde3_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_29712bb6cde3_37 .workday 6, check_29712bb6cde3_37 .workday 7, check_29712bb6cde3_37 .workday 8, check_29712bb6cde3_37 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第四十二条　禁止下列危害或者可能危害轨道交通设施设备安全的行为：
（一）干扰轨道交通无线电业务正常进行，或者对控制轨道交通列车运行的无线电频率产生有害干扰；
（二）干扰通信信号、视频监控设备等系统；
（三）损坏轨道交通设施设备；
（四）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（五）伪造、擅自移动、遮盖安全、消防、疏散导向、站牌、保护区警示等标志、监测设施以及安全防护设备；
（六）在特别保护区的过河（湖）隧道水域内抛锚、拖锚；
（七）其他危害或者可能危害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害或者可能危害轨道交通设施设备安全的行为：」
-/
def check_29712bb6cde3_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_29712bb6cde3_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_29712bb6cde3_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_29712bb6cde3_42, and_assoc]
example : (check_29712bb6cde3_42 false false false false false false false, check_29712bb6cde3_42 false false false false false false true, check_29712bb6cde3_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第四十九条　违反本条例规定，有下列行为之一的，由市城市管理主管部门责令改正，可以按照下列规定进行处罚：
（一）违反第二十一条规定，在控制保护区内（不含特别保护区）作业，未制定轨道交通设施保护方案或者方案未经轨道交通经营单位同意、未按照轨道交通经营单位同意的方案实施、未按照规定进行安全监测或者未及时消除安全隐患的，处二万元以上十万元以下罚款；
（二）违反第二十一条规定，在特别保护区内作业，未制定轨道交通设施保护方案或者方案未经轨道交通经营单位同意、未按照轨道交通经营单位同意的方案实施、未按照规定进行安全监测或者未及时消除安全隐患的，处五万元以上二十万元以下罚款；
（三）违反第四十二条规定，在特别保护区内的过河（湖）隧道水域内抛锚、拖锚的，处五千元以上五万元以下罚款。
市城市管理主管部门应当将行政处罚信息依法报送市公共信用信息系统。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_29712bb6cde3_49 := inBand 2000000 10000000
theorem rule_29712bb6cde3_49 (fen : Nat) :
    check_29712bb6cde3_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_29712bb6cde3_49 1999999, check_29712bb6cde3_49 2000000, check_29712bb6cde3_49 10000000, check_29712bb6cde3_49 10000001) =
    (false, true, true, false) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第五十条　违反本条例规定，轨道交通经营单位有下列行为之一的，由市交通运输主管部门责令限期改正；逾期未改正的，处一万元以下罚款：
（一）违反第二十八条规定，列车运行图未报市交通运输主管部门备案；
（二）违反第二十九条第一款规定，未按照规定向乘客提供运营服务和安全应急等信息；
（三）违反第三十七条规定，未建立投诉受理制度或者未及时处理乘客投诉并将处理结果告知乘客；
（四）违反第四十四条第一款规定，未在车站内醒目位置公示禁止、限制携带物品目录；
（五）违反第四十七条规定，采取的限流、甩站、封站或者停运等措施未及时告知乘客和公众，或者封站、停运等措施未向市公安机关和市交通运输主管部门报告。
违反本条例第四十八条规定，轨道交通经营单位未配备专业应急救援装备或者未建立应急救援队伍的，由市交通运输主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_29712bb6cde3_50 := inBand 500000 3000000
theorem rule_29712bb6cde3_50 (fen : Nat) :
    check_29712bb6cde3_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_29712bb6cde3_50 499999, check_29712bb6cde3_50 500000, check_29712bb6cde3_50 3000000, check_29712bb6cde3_50 3000001) =
    (false, true, true, false) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第十九条　机动车所有人申请机动车登记时，应当如实提供住址和联系方式。机动车所有人住址或者联系方式变更的，应当在变更后三十日内向公安机关交通管理部门备案。
日数余量 · 「三十日内」
-/
def check_924585373bff_19 := remaining .day 30
theorem rule_924585373bff_19 (used : Nat) :
    (∃ r : Int, check_924585373bff_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_924585373bff_19 .day 29, check_924585373bff_19 .day 30, check_924585373bff_19 .day 31, check_924585373bff_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第四十九条　有下列情形之一的，公安机关交通管理部门应当通过信件、网络推送、短信等方式告知在本市注册登记的机动车所有人或者驾驶人：
（一）交通安全违法记分达九分以上的；
（二）驾驶证审验、换发、机动车检验期满前一个月的；
（三）交通技术监控设备记录的同一车辆在同一道路同一地点交通安全违法行为达三次以上的；
（四）机动车报废期满前两个月的；
（五）其他需要告知的事项。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当通过信件、网络推送、短信等方式告知在本市注册登记的机动车所有人或者驾驶人：」
-/
def check_924585373bff_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_924585373bff_49 (x1 x2 x3 x4 x5 : Bool) :
    check_924585373bff_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_924585373bff_49, and_assoc]
example : (check_924585373bff_49 false false false false false, check_924585373bff_49 false false false false true, check_924585373bff_49 true false false false false) =
    (false, true, true) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第五十条　录入道路交通安全违法信息管理系统的违法行为信息，经核实有下列情形之一的，应当予以消除：
（一）记录的机动车号牌信息错误的；
（二）因交通信号指示不一致造成的；
（三）因交通标志、标线不清晰造成的；
（四）机动车被盗抢期间发生的；
（五）因机动车号牌被冒用造成的；
（六）因救助危难或者紧急避险造成的；
（七）因道路或者道路交通设施改造、维修占用道路造成的；
（八）警车、应急救援车、救护车、工程救险车等执行紧急任务的；
（九）已被交通警察现场处理过的；
（十）其他依法应当消除记录的情形。
任一情形 · 「录入道路交通安全违法信息管理系统的违法行为信息，经核实有下列情形之一的，应当予以消除：」
-/
def check_924585373bff_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_924585373bff_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_924585373bff_50 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_924585373bff_50, and_assoc]
example : (check_924585373bff_50 false false false false false false false false false false, check_924585373bff_50 false false false false false false false false false true, check_924585373bff_50 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第六十三条　行人违反本条例第三十三条规定，有下列情形之一的，由公安机关交通管理部门处警告或者二十元罚款：
（一）钻爬、跨越、倚坐道路隔离设施的；
（二）在机动车道内停留、追逐、拉客、乞讨、兜售物品、散发物品的；
（三）扒车、追车、强行拦车、抛物击车的；
（四）进入城市快速路的。
任一情形 · 「行人违反本条例第三十三条规定，有下列情形之一的，由公安机关交通管理部门处警告或者二十元罚款：」
-/
def check_924585373bff_63 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_924585373bff_63 (x1 x2 x3 x4 : Bool) :
    check_924585373bff_63 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_924585373bff_63, and_assoc]
example : (check_924585373bff_63 false false false false, check_924585373bff_63 false false false true, check_924585373bff_63 true false false false) =
    (false, true, true) := by decide

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文
第二十八条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_ed37d0668b9d_28 := reached 20251201
theorem rule_ed37d0668b9d_28 (d : Nat) (h : check_ed37d0668b9d_28 d) (later : Nat) (le : d ≤ later) :
    check_ed37d0668b9d_28 later := reached_later h le
example : ¬ check_ed37d0668b9d_28 20251130 ∧ check_ed37d0668b9d_28 20251201 := by
  unfold check_ed37d0668b9d_28 reached
  decide

end LocalLaw.Supplement
