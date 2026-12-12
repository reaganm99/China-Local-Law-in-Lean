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

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文
第二十七条　专职消防队应当符合下列条件：
（一）有明确的消防安全管理制度；
（二）不少于六名队员；
（三）配备一辆以上消防车和必要的灭火、救援器材；
（四）配备必要的安全防护器材、装备；
（五）有固定的工作场所及配套基础设施。
全部条件 · 「专职消防队应当符合下列条件：」
-/
def check_a62c00e7ea04_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_a62c00e7ea04_27 (x1 x2 x3 x4 x5 : Bool) :
    check_a62c00e7ea04_27 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_a62c00e7ea04_27, and_assoc]
example : (check_a62c00e7ea04_27 true true true true true, check_a62c00e7ea04_27 true true true true false, check_a62c00e7ea04_27 false true true true true) =
    (true, false, false) := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文
第六十条　县级以上人民政府应当自接到应急管理部门对于城乡消防安全布局、公共消防设施不符合消防安全要求，或者影响公共安全的重大火灾隐患的报告之日起三个工作日内进行核实；情况属实的，应当立即组织有关部门或者单位明确整改责任，落实整改措施，确保消防安全。
工作日数余量 · 「三个工作日内」
-/
def check_a62c00e7ea04_60 := remaining .workday 3
theorem rule_a62c00e7ea04_60 (used : Nat) :
    (∃ r : Int, check_a62c00e7ea04_60 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a62c00e7ea04_60 .workday 2, check_a62c00e7ea04_60 .workday 3, check_a62c00e7ea04_60 .workday 4, check_a62c00e7ea04_60 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文
第七十条　违反本条例规定，建筑构件、建筑材料、建筑保温材料和室内装修、装饰材料的防火性能不符合消防技术标准和管理规定的，由住房城乡建设主管部门责令限期改正；逾期不改正的，责令停止使用，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a62c00e7ea04_70 := inBand 1000000 5000000
theorem rule_a62c00e7ea04_70 (fen : Nat) :
    check_a62c00e7ea04_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a62c00e7ea04_70 999999, check_a62c00e7ea04_70 1000000, check_a62c00e7ea04_70 5000000, check_a62c00e7ea04_70 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第九条　有下列情形之一的，价格主管部门的价格认定机构可以不予受理：
（一）不符合属地管辖或者分级管理要求的；
（二）法律、法规规定无需进行价格认定的；
（三）超越价格主管部门的价格认定机构认定范围的；
（四）涉案财物价格认定事项不符合相关规定的；
（五）涉案财物灭失且价格认定提出机关无法提供详实材料的；
（六）其他不予受理的情形。
任一情形 · 「有下列情形之一的，价格主管部门的价格认定机构可以不予受理：」
-/
def check_d7f4c34d8333_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d7f4c34d8333_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d7f4c34d8333_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d7f4c34d8333_9, and_assoc]
example : (check_d7f4c34d8333_9 false false false false false false, check_d7f4c34d8333_9 false false false false false true, check_d7f4c34d8333_9 true false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第十二条　价格主管部门的价格认定机构应当在受理涉案财物价格认定事项之日起七个工作日内作出价格认定结论；另有约定的，在约定期限内作出价格认定结论。
对重大、疑难或者特殊的涉案财物价格认定事项，价格主管部门的价格认定机构认为必要或者价格认定提出机关提出申请，价格主管部门的价格认定机构可以通过听证、座谈等方式，听取价格认定提出机关、相关当事人、专家对涉案财物价格认定事项的意见。
工作日数余量 · 「七个工作日内」
-/
def check_d7f4c34d8333_12 := remaining .workday 7
theorem rule_d7f4c34d8333_12 (used : Nat) :
    (∃ r : Int, check_d7f4c34d8333_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_d7f4c34d8333_12 .workday 6, check_d7f4c34d8333_12 .workday 7, check_d7f4c34d8333_12 .workday 8, check_d7f4c34d8333_12 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第二十八条　价格认定提出机关有确切证据证明自治区人民政府价格主管部门的价格认定机构作出的二次复核决定有下列情形之一的，可以向国务院价格主管部门的价格认定机构申请最终复核：
（一）程序不符合相关规定的；
（二）适用依据错误的；
（三）选用方法不当的；
（四）采用参数不合理的；
（五）测算错误的；
（六）其他需要最终复核的情形。
任一情形 · 「价格认定提出机关有确切证据证明自治区人民政府价格主管部门的价格认定机构作出的二次复核决定有下列情形之一的，可以向国务院价格主管部门的价格认定机构申请最终复核：」
-/
def check_d7f4c34d8333_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d7f4c34d8333_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d7f4c34d8333_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d7f4c34d8333_28, and_assoc]
example : (check_d7f4c34d8333_28 false false false false false false, check_d7f4c34d8333_28 false false false false false true, check_d7f4c34d8333_28 true false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第二十九条　价格主管部门的价格认定机构应当对价格认定提出机关提供的价格认定复核申请书和相关材料进行审核，并在十个工作日内决定受理或者不予受理复核。
受理复核的，应当出具价格认定复核受理通知书，并在受理复核之日起六十日内作出复核决定；另有约定的，在约定期限内作出。
不予受理复核的，应当出具价格认定复核不予受理通知书并说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_d7f4c34d8333_29 := remaining .workday 10
theorem rule_d7f4c34d8333_29 (used : Nat) :
    (∃ r : Int, check_d7f4c34d8333_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d7f4c34d8333_29 .workday 9, check_d7f4c34d8333_29 .workday 10, check_d7f4c34d8333_29 .workday 11, check_d7f4c34d8333_29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第三十条　有下列情形之一的，价格主管部门的价格认定机构不予受理复核：
（一）不符合属地管辖或者分级管理要求的；
（二）涉案财物价格认定复核申请书异议事项不属于价格认定范围的；
（三）超出复核申请期限的；
（四）申请复核的涉案财物价格认定事项中，涉案财物、价格认定基准日或者价格内涵与原价格认定协助书或者复核申请书所载内容不符的；
（五）价格认定提出机关没有明确提出复核事实依据和具体理由的；
（六）对影响价格认定结论的事实存在争议，价格认定提出机关无法确认或者缺少相关专业部门出具的鉴定报告的；
（七）国务院价格主管部门的价格认定机构已经作出最终复核的；
（八）司法机关按照法律程序已经结案，且未进入另外司法程序的；
（九）其他不予受理复核的情形。
任一情形 · 「有下列情形之一的，价格主管部门的价格认定机构不予受理复核：」
-/
def check_d7f4c34d8333_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d7f4c34d8333_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d7f4c34d8333_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d7f4c34d8333_30, and_assoc]
example : (check_d7f4c34d8333_30 false false false false false false false false false, check_d7f4c34d8333_30 false false false false false false false false true, check_d7f4c34d8333_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第三十二条　有下列情形之一的，价格主管部门的价格认定机构应当撤销原涉案财物价格认定结论或者复核决定，并作出新的价格认定结论：
（一）违反法定程序的；
（二）适用依据错误的；
（三）选用方法不当的；
（四）采用参数不合理的；
（五）测算有误的；
（六）其他应当撤销的情形。
任一情形 · 「有下列情形之一的，价格主管部门的价格认定机构应当撤销原涉案财物价格认定结论或者复核决定，并作出新的价格认定结论：」
-/
def check_d7f4c34d8333_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d7f4c34d8333_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d7f4c34d8333_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d7f4c34d8333_32, and_assoc]
example : (check_d7f4c34d8333_32 false false false false false false, check_d7f4c34d8333_32 false false false false false true, check_d7f4c34d8333_32 true false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文
第二十一条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地、永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，排放有毒有害气体，倾倒、堆放、丢弃、遗撒固体废物，投放可能危害水体、水生生物的化学物品；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）破坏野生动植物的原生地或者破坏野生动物的繁衍场所、栖息地和迁徙通道；
（六）在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾掏取鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动；
（七）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_78fb7a790ec8_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_78fb7a790ec8_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_78fb7a790ec8_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_78fb7a790ec8_21, and_assoc]
example : (check_78fb7a790ec8_21 false false false false false false false, check_78fb7a790ec8_21 false false false false false false true, check_78fb7a790ec8_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文
第四十四条　本条例自2025年2月1日起施行。
施行日 · 「本条例自2025年2月1日起施行。」
-/
def check_78fb7a790ec8_44 := reached 20250201
theorem rule_78fb7a790ec8_44 (d : Nat) (h : check_78fb7a790ec8_44 d) (later : Nat) (le : d ≤ later) :
    check_78fb7a790ec8_44 later := reached_later h le
example : ¬ check_78fb7a790ec8_44 20250131 ∧ check_78fb7a790ec8_44 20250201 := by
  unfold check_78fb7a790ec8_44 reached
  decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第七条　开展登山活动，应当组织登山团队。登山团队应当具备下列条件：
（一）由一个具有法人资格的单位发起；
（二）队员两人以上，并参加过登山知识和技能的基础培训以及体能训练；
（三）所有成员须经二级以上医院身体检查合格，无障碍疾患；
（四）配备与保障登山活动安全相适应的具有相应资格证书和登山资历的教练员、高山向导；
（五）配备保障登山活动实施的基本技术装备、保暖装备、应急救援和通讯设备等。
全部条件 · 「登山团队应当具备下列条件：」
-/
def check_f134837770a5_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_f134837770a5_7 (x1 x2 x3 x4 x5 : Bool) :
    check_f134837770a5_7 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_f134837770a5_7, and_assoc]
example : (check_f134837770a5_7 true true true true true, check_f134837770a5_7 true true true true false, check_f134837770a5_7 false true true true true) =
    (true, false, false) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第二十七条　违反本条例规定，未经批准开展登山活动的，由自治区人民政府体育主管部门责令停止登山活动，不予确认登山成绩，对个人处五千元以上五万元以下罚款，对单位处十万元以上一百万元以下罚款；情节严重的，一年至五年内禁止在自治区行政区域内组织或者参与登山活动。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f134837770a5_27 := inBand 500000 5000000
theorem rule_f134837770a5_27 (fen : Nat) :
    check_f134837770a5_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f134837770a5_27 499999, check_f134837770a5_27 500000, check_f134837770a5_27 5000000, check_f134837770a5_27 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第二十八条　违反本条例规定，登山活动发起单位未提供科学考察取得的样品、资料的，由自治区人民政府科学技术主管部门没收样品、资料，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f134837770a5_28 := inBand 1000000 5000000
theorem rule_f134837770a5_28 (fen : Nat) :
    check_f134837770a5_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f134837770a5_28 999999, check_f134837770a5_28 1000000, check_f134837770a5_28 5000000, check_f134837770a5_28 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第二十九条　违反本条例规定，未将登山活动产生的垃圾自行带走或者带回指定地点的，由体育、生态环境主管部门按照职责分工责令改正，对登山活动发起单位处五万元以上二十万元以下罚款；情节严重的，处二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_f134837770a5_29 := inBand 5000000 20000000
theorem rule_f134837770a5_29 (fen : Nat) :
    check_f134837770a5_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_f134837770a5_29 4999999, check_f134837770a5_29 5000000, check_f134837770a5_29 20000000, check_f134837770a5_29 20000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第三十三条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_f134837770a5_33 := reached 20231101
theorem rule_f134837770a5_33 (d : Nat) (h : check_f134837770a5_33 d) (later : Nat) (le : d ≤ later) :
    check_f134837770a5_33 later := reached_later h le
example : ¬ check_f134837770a5_33 20231031 ∧ check_f134837770a5_33 20231101 := by
  unfold check_f134837770a5_33 reached
  decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第十五条　登记管理机关应当自收到申请之日起四十日内，按照申请在先的原则作出准予登记或者不予登记的决定，并通知探矿权申请人。
准予登记的，探矿权申请人应当自收到通知之日起三十日内，到登记管理机关缴纳探矿权使用费、国家和自治区出资勘查形成的探矿权价款，办理登记手续，领取勘查许可证，成为探矿权人。
探矿权使用费和探矿权价款符合国家规定的减缴、免缴条件的，经探矿权申请人申请，登记管理机关审查批准，可以减缴、免缴。
不予登记的，登记管理机关应当以书面形式向探矿权申请人说明理由。
日数余量 · 「自收到申请之日起四十日内」
-/
def check_94352a7cabee_15 := remaining .day 40
theorem rule_94352a7cabee_15 (used : Nat) :
    (∃ r : Int, check_94352a7cabee_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_94352a7cabee_15 .day 39, check_94352a7cabee_15 .day 40, check_94352a7cabee_15 .day 41, check_94352a7cabee_15 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第十八条　探矿权人应当自领取勘查许可证之日起，按照国家和自治区有关规定完成最低勘查投入。
因自然灾害等不可抗力的原因，致使勘查工作不能正常进行时，探矿权人应当自恢复正常勘查工作之日起三十日内，向登记管理机关提交申请核减相应的最低勘查投入的报告；登记管理机关应当自收到报告之日起三十日内予以批复。
日数余量 · 「自恢复正常勘查工作之日起三十日内」
-/
def check_94352a7cabee_18 := remaining .day 30
theorem rule_94352a7cabee_18 (used : Nat) :
    (∃ r : Int, check_94352a7cabee_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_94352a7cabee_18 .day 29, check_94352a7cabee_18 .day 30, check_94352a7cabee_18 .day 31, check_94352a7cabee_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第二十一条　有下列情形之一的，探矿权人应当在勘查许可证有效期内，向登记管理机关申请变更登记：
（一）扩大或者缩小勘查区块范围的；
（二）改变勘查工作对象的；
（三）依法批准转让探矿权的；
（四）探矿权人改变名称或者地址的。
任一情形 · 「有下列情形之一的，探矿权人应当在勘查许可证有效期内，向登记管理机关申请变更登记：」
-/
def check_94352a7cabee_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_94352a7cabee_21 (x1 x2 x3 x4 : Bool) :
    check_94352a7cabee_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_94352a7cabee_21, and_assoc]
example : (check_94352a7cabee_21 false false false false, check_94352a7cabee_21 false false false true, check_94352a7cabee_21 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第二十五条　开采矿产储量规模为中型以上的矿产资源，应当具备下列条件：
（一）经储量管理部门审批的详查以上的地质勘查报告；
（二）矿山建设项目的可行性研究报告；
（三）合理的采矿设计；
（四）确定的矿区范围；
（五）与所建矿山规模相适应的资金、设备和技术人员。
全部条件 · 「开采矿产储量规模为中型以上的矿产资源，应当具备下列条件：」
-/
def check_94352a7cabee_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_94352a7cabee_25 (x1 x2 x3 x4 x5 : Bool) :
    check_94352a7cabee_25 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_94352a7cabee_25, and_assoc]
example : (check_94352a7cabee_25 true true true true true, check_94352a7cabee_25 true true true true false, check_94352a7cabee_25 false true true true true) =
    (true, false, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第二十六条　开采矿产储量规模为小型的矿产资源，应当具备下列条件：
（一）经矿产储量管理部门审批的普查以上的地质勘查报告；
（二）合理的采矿设计；
（三）经过批准无争议的矿区范围；
（四）与所建矿山规模相适应的资金、设备和技术人员。
全部条件 · 「开采矿产储量规模为小型的矿产资源，应当具备下列条件：」
-/
def check_94352a7cabee_26 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_94352a7cabee_26 (x1 x2 x3 x4 : Bool) :
    check_94352a7cabee_26 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_94352a7cabee_26, and_assoc]
example : (check_94352a7cabee_26 true true true true, check_94352a7cabee_26 true true true false, check_94352a7cabee_26 false true true true) =
    (true, false, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第二十七条　开采零星分散矿产资源的，应当具备下列条件：
（一）具有地质勘查资格的单位提交的工作程度不低于矿点检查报告的地质资料；
（二）较合理的开采方案；
（三）经过批准无争议的矿区范围。
全部条件 · 「开采零星分散矿产资源的，应当具备下列条件：」
-/
def check_94352a7cabee_27 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_94352a7cabee_27 (x1 x2 x3 : Bool) :
    check_94352a7cabee_27 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_94352a7cabee_27, and_assoc]
example : (check_94352a7cabee_27 true true true, check_94352a7cabee_27 true true false, check_94352a7cabee_27 false true true) =
    (true, false, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第二十九条　登记管理机关应当自收到申请之日起40日内，作出准予登记或者不予登记的决定，并通知采矿权申请人。
准予登记的，采矿权申请人应当自收到通知之日起30日内，到登记管理机关缴纳采矿权使用费、国家和自治区出资勘查形成的采矿权价款，办理登记手续，领取采矿许可证，成为采矿权人。
不予登记的，登记管理机关应当自收到申请之日起40日内以书面形式向采矿权申请人说明理由。
日数余量 · 「自收到通知之日起30日内」
-/
def check_94352a7cabee_29 := remaining .day 30
theorem rule_94352a7cabee_29 (used : Nat) :
    (∃ r : Int, check_94352a7cabee_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_94352a7cabee_29 .day 29, check_94352a7cabee_29 .day 30, check_94352a7cabee_29 .day 31, check_94352a7cabee_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第三十二条　有下列情形之一的，采矿权人应当在采矿许可证有效期内，向登记管理机关申请变更登记：
（一）变更矿区范围的；
（二）变更主要开采矿种的；
（三）变更开采方式的；
（四）变更矿山企业名称或地址的；
（五）经依法批准转让采矿权的。
任一情形 · 「有下列情形之一的，采矿权人应当在采矿许可证有效期内，向登记管理机关申请变更登记：」
-/
def check_94352a7cabee_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_94352a7cabee_32 (x1 x2 x3 x4 x5 : Bool) :
    check_94352a7cabee_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_94352a7cabee_32, and_assoc]
example : (check_94352a7cabee_32 false false false false false, check_94352a7cabee_32 false false false false true, check_94352a7cabee_32 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第三十四条　转让探矿权，应当具备下列条件：
（一）探矿权人自领取勘查许可证之日起满二年，或者在勘查作业区内发现可供进一步勘查开采的矿产资源；
（二）探矿权人完成规定的最低勘查投入；
（三）探矿权属无争议；
（四）按照国家和自治区有关规定已经缴纳探矿权使用费和探矿权价款；
（五）国务院和自治区地质矿产主管部门规定的其他条件。
全部条件 · 「转让探矿权，应当具备下列条件：」
-/
def check_94352a7cabee_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_94352a7cabee_34 (x1 x2 x3 x4 x5 : Bool) :
    check_94352a7cabee_34 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_94352a7cabee_34, and_assoc]
example : (check_94352a7cabee_34 true true true true true, check_94352a7cabee_34 true true true true false, check_94352a7cabee_34 false true true true true) =
    (true, false, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第三十七条　审批管理机关应当自收到探矿权、采矿权转让申请之日起40日内，作出准予转让或者不予转让的决定，并书面通知转让人和受让人。准予转让的，转让合同自批准之日起生效。转让人和受让人应当自收到批准转让通知之日起60日内，到原登记管理机关办理变更登记手续。
转让国家和自治区出资勘查所形成的探矿权、采矿权的，必须由具有评估资格的机构对资产进行全面评估。
日数余量 · 「自收到探矿权、采矿权转让申请之日起40日内」
-/
def check_94352a7cabee_37 := remaining .day 40
theorem rule_94352a7cabee_37 (used : Nat) :
    (∃ r : Int, check_94352a7cabee_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_94352a7cabee_37 .day 39, check_94352a7cabee_37 .day 40, check_94352a7cabee_37 .day 41, check_94352a7cabee_37 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第三十九条　采矿权出租应当签订出租合同。双方当事人应当在签订合同之日起30日内持出租合同，经原登记管理机关审查，并报自治区人民政府地质矿产主管部门批准，出租合同自批准之日起生效。
采矿权出租合同，应明确规定双方当事人的权利、义务，其内容应符合国家有关法律、法规。
采矿权人不得将采矿权同时出租给两个以上的承租人。承租人不得转租。
日数余量 · 「30日内」
-/
def check_94352a7cabee_39 := remaining .day 30
theorem rule_94352a7cabee_39 (used : Nat) :
    (∃ r : Int, check_94352a7cabee_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_94352a7cabee_39 .day 29, check_94352a7cabee_39 .day 30, check_94352a7cabee_39 .day 31, check_94352a7cabee_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第四十条　采矿权抵押必须符合法律、法规和本条例第三十五条规定的条件。
采矿权抵押必须签订抵押合同，双方当事人应当在签订抵押合同之日起30日内，凭采矿许可证和抵押合同到原登记管理机关办理抵押登记，并报自治区人民政府地质矿产主管部门备案，抵押合同自登记之日起生效。
采矿权抵押时，其矿区范围内的采矿基础设施随之抵押。
日数余量 · 「30日内」
-/
def check_94352a7cabee_40 := remaining .day 30
theorem rule_94352a7cabee_40 (used : Nat) :
    (∃ r : Int, check_94352a7cabee_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_94352a7cabee_40 .day 29, check_94352a7cabee_40 .day 30, check_94352a7cabee_40 .day 31, check_94352a7cabee_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第四十一条　因抵押权的实现而发生采矿权转移的，应当按照采矿权转让的有关规定办理批准手续。
抵押合同发生变更、解除或终止，抵押双方当事人应当在合同变更、解除或终止之日起10日内，书面报告抵押登记机关。
日数余量 · 「10日内」
-/
def check_94352a7cabee_41 := remaining .day 10
theorem rule_94352a7cabee_41 (used : Nat) :
    (∃ r : Int, check_94352a7cabee_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_94352a7cabee_41 .day 9, check_94352a7cabee_41 .day 10, check_94352a7cabee_41 .day 11, check_94352a7cabee_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第六十三条　采矿权人采取破坏性采矿方法开采矿产资源的，尚不构成犯罪的，责令停止开采，没收所开采的矿产品和非法所得，并处以5万元以上10万元以下的罚款。可以吊销采矿许可证。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_94352a7cabee_63 := inBand 5000000 10000000
theorem rule_94352a7cabee_63 (fen : Nat) :
    check_94352a7cabee_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_94352a7cabee_63 4999999, check_94352a7cabee_63 5000000, check_94352a7cabee_63 10000000, check_94352a7cabee_63 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第六十四条　违反本条例第五十三条规定收购和销售矿产品的，责令停止购销行为，没收违法所得，可以并处一万元以上10万元以下的罚款。
未取得矿产品经营营业执照购销矿产品的，按照国家和自治区有关规定予以处罚。
罚款区间 · 「一万元以上10万元以下的罚款」
-/
def check_94352a7cabee_64 := inBand 1000000 10000000
theorem rule_94352a7cabee_64 (fen : Nat) :
    check_94352a7cabee_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_94352a7cabee_64 999999, check_94352a7cabee_64 1000000, check_94352a7cabee_64 10000000, check_94352a7cabee_64 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文
第三十条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_40f5add89353_30 := reached 20230201
theorem rule_40f5add89353_30 (d : Nat) (h : check_40f5add89353_30 d) (later : Nat) (le : d ≤ later) :
    check_40f5add89353_30 later := reached_later h le
example : ¬ check_40f5add89353_30 20230131 ∧ check_40f5add89353_30 20230201 := by
  unfold check_40f5add89353_30 reached
  decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第三十八条　企事业单位有下列情形之一的，由县级以上人民政府有关部门按照各自职责，责令限期改正并给予通报批评：
（一）不按规定建立职工代表大会制度的；
（二）不按规定召开职工代表大会会议的；
（三）应当提交职工代表大会审议、决定的事项而未提交的；
（四）以其他形式取代职工代表大会职权的；
（五）阻挠工会依法开展职工代表大会日常工作的；
（六）拒不执行职工代表大会决议、决定的。
任一情形 · 「企事业单位有下列情形之一的，由县级以上人民政府有关部门按照各自职责，责令限期改正并给予通报批评：」
-/
def check_573444d651a1_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_573444d651a1_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_573444d651a1_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_573444d651a1_38, and_assoc]
example : (check_573444d651a1_38 false false false false false false, check_573444d651a1_38 false false false false false true, check_573444d651a1_38 true false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第二十九条　行政执法监督机关发现被监督机关的行政执法行为存在违法或者不当情形的，应当登记立案。对不属于本机关管辖的，应当在七个工作日内移送有管辖权的机关受理。
被监督的行政执法行为可以通过行政复议、行政诉讼等法定程序审查的，行政执法监督机关不予登记立案。
工作日数余量 · 「七个工作日内」
-/
def check_d6e4d08b4c84_29 := remaining .workday 7
theorem rule_d6e4d08b4c84_29 (used : Nat) :
    (∃ r : Int, check_d6e4d08b4c84_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_d6e4d08b4c84_29 .workday 6, check_d6e4d08b4c84_29 .workday 7, check_d6e4d08b4c84_29 .workday 8, check_d6e4d08b4c84_29 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第三十条　行政执法监督机关应当自立案之日起七个工作日内向被监督机关发出立案通知书。被监督机关应当自接到立案通知书之日起十个工作日内提交作出该行政执法行为的书面说明、证据、依据和其他材料。
未查出被监督机关行政执法行为违法或者不当的，应当及时撤销立案并通知被监督机关。
工作日数余量 · 「自立案之日起七个工作日内」
-/
def check_d6e4d08b4c84_30 := remaining .workday 7
theorem rule_d6e4d08b4c84_30 (used : Nat) :
    (∃ r : Int, check_d6e4d08b4c84_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_d6e4d08b4c84_30 .workday 6, check_d6e4d08b4c84_30 .workday 7, check_d6e4d08b4c84_30 .workday 8, check_d6e4d08b4c84_30 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第三十一条　行政执法监督机关发现被监督机关有下列情形之一的，应当发出《行政执法监督通知书》，责令其改正：
（一）行政执法队伍管理、行政执法证件管理不规范的；
（二）行政执法决定不合法或者明显不当的；
（三）不履行或者不正确履行行政执法职责的；
（四）落实行政执法相关规定不规范的；
（五）不文明执法的；
（六）行政执法主体、执法权限、执法程序不合法的；
（七）其他违反法律、法规、规章规定的情形。
任一情形 · 「行政执法监督机关发现被监督机关有下列情形之一的，应当发出《行政执法监督通知书》，责令其改正：」
-/
def check_d6e4d08b4c84_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d6e4d08b4c84_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d6e4d08b4c84_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d6e4d08b4c84_31, and_assoc]
example : (check_d6e4d08b4c84_31 false false false false false false false, check_d6e4d08b4c84_31 false false false false false false true, check_d6e4d08b4c84_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第三十二条　被监督机关应当自收到《行政执法监督通知书》之日起三十日内整改落实，并向行政执法监督机关报送整改落实情况。
被监督机关对《行政执法监督通知书》有异议的，可以自收到《行政执法监督通知书》之日起十五日内，向行政执法监督机关申请复查。行政执法监督机关应当自收到申请之日起十五日内予以复查并答复。
日数余量 · 「自收到《行政执法监督通知书》之日起三十日内」
-/
def check_d6e4d08b4c84_32 := remaining .day 30
theorem rule_d6e4d08b4c84_32 (used : Nat) :
    (∃ r : Int, check_d6e4d08b4c84_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d6e4d08b4c84_32 .day 29, check_d6e4d08b4c84_32 .day 30, check_d6e4d08b4c84_32 .day 31, check_d6e4d08b4c84_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第三十七条　行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关依法确认无效：
（一）行政执法机关没有法定依据作出的；
（二）行政执法决定未加盖本行政执法机关有效印章的；
（三）行政执法决定不具有可执行内容的；
（四）重大行政执法决定未经法制审核或者审核未通过的；
（五）法律、法规、规章规定确认无效的其他情形。
任一情形 · 「行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关依法确认无效：」
-/
def check_d6e4d08b4c84_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d6e4d08b4c84_37 (x1 x2 x3 x4 x5 : Bool) :
    check_d6e4d08b4c84_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d6e4d08b4c84_37, and_assoc]
example : (check_d6e4d08b4c84_37 false false false false false, check_d6e4d08b4c84_37 false false false false true, check_d6e4d08b4c84_37 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第四十四条　行政执法监督机关实施行政执法监督时，发现地方性法规、政府规章和规范性文件有下列情形之一的，应当向地方性法规、政府规章和规范性文件的制定机关提出修改或者废止建议：
（一）与上位法相抵触的；
（二）与国家政策重大调整不相适应的；
（三）没有达到预期效果或者不适应经济社会发展要求的；
（四）其他原因需要修改或者废止的。
任一情形 · 「行政执法监督机关实施行政执法监督时，发现地方性法规、政府规章和规范性文件有下列情形之一的，应当向地方性法规、政府规章和规范性文件的制定机关提出修改或者废止建议：」
-/
def check_d6e4d08b4c84_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d6e4d08b4c84_44 (x1 x2 x3 x4 : Bool) :
    check_d6e4d08b4c84_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d6e4d08b4c84_44, and_assoc]
example : (check_d6e4d08b4c84_44 false false false false, check_d6e4d08b4c84_44 false false false true, check_d6e4d08b4c84_44 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第五十一条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_d6e4d08b4c84_51 := reached 20211001
theorem rule_d6e4d08b4c84_51 (d : Nat) (h : check_d6e4d08b4c84_51 d) (later : Nat) (le : d ≤ later) :
    check_d6e4d08b4c84_51 later := reached_later h le
example : ¬ check_d6e4d08b4c84_51 20210930 ∧ check_d6e4d08b4c84_51 20211001 := by
  unfold check_d6e4d08b4c84_51 reached
  decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文
第十六条　有下列情形之一，事迹突出的，应当确认为见义勇为：
（一）同正在危害国家安全、公共安全或者扰乱社会公共秩序的违法犯罪行为作斗争的；
（二）同正在侵害国家、集体财产或者他人人身、财产安全的违法犯罪行为作斗争的；
（三）主动协助公安机关、司法机关追捕、抓获通缉的罪犯或者犯罪嫌疑人的；
（四）抢险、救灾、救人，保护国家、集体财产或者他人人身、财产安全的；
（五）其他应当确认为见义勇为行为情形的。
任一情形 · 「有下列情形之一，事迹突出的，应当确认为见义勇为：」
-/
def check_9964549933cd_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9964549933cd_16 (x1 x2 x3 x4 x5 : Bool) :
    check_9964549933cd_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9964549933cd_16, and_assoc]
example : (check_9964549933cd_16 false false false false false, check_9964549933cd_16 false false false false true, check_9964549933cd_16 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文
第二十条　社会治安综合治理部门对拟确认为见义勇为的，应当自拟确认之日起十个工作日内向社会公示，公示期为十日。对公示期届满无异议的应当予以确认，并书面通知申报人、举荐人及有关单位；公示期间有异议的，社会治安综合治理部门应当重新核查，必要时可以组织评审委员会再次评审。
因涉及国家秘密、保护见义勇为人员人身安全等特殊情况需要保密的，可以不予公示。
工作日数余量 · 「自拟确认之日起十个工作日内」
-/
def check_9964549933cd_20 := remaining .workday 10
theorem rule_9964549933cd_20 (used : Nat) :
    (∃ r : Int, check_9964549933cd_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9964549933cd_20 .workday 9, check_9964549933cd_20 .workday 10, check_9964549933cd_20 .workday 11, check_9964549933cd_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文
第十七条　财政监督检查组应当在检查工作结束后10个工作日内形成财政监督检查报告，并送交被监督检查单位征求意见。
被监督检查单位应当自接到财政监督检查报告之日起5个工作日内，将其反馈意见书面送交检查组或者财政部门。
被监督检查单位对财政监督检查报告有异议的，检查组应当进行核查、取证；在规定期限内未提出书面意见的，视为无异议。
工作日数余量 · 「10个工作日内」
-/
def check_0ca0e597db78_17 := remaining .workday 10
theorem rule_0ca0e597db78_17 (used : Nat) :
    (∃ r : Int, check_0ca0e597db78_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_0ca0e597db78_17 .workday 9, check_0ca0e597db78_17 .workday 10, check_0ca0e597db78_17 .workday 11, check_0ca0e597db78_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文
第二十二条　财政部门作出的处理决定需要有关单位协助执行的，应当通知有关单位协助执行。
有关单位自接到协助执行通知书之日起30日内，将协助执行的情况告知财政部门。
日数余量 · 「自接到协助执行通知书之日起30日内」
-/
def check_0ca0e597db78_22 := remaining .day 30
theorem rule_0ca0e597db78_22 (used : Nat) :
    (∃ r : Int, check_0ca0e597db78_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ca0e597db78_22 .day 29, check_0ca0e597db78_22 .day 30, check_0ca0e597db78_22 .day 31, check_0ca0e597db78_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文
第二十四条　被检查单位有下列行为之一的，县级以上人民政府财政部门除在法定职权范围内依法进行处理、处罚外，应当向有关部门、单位提出追究责任人员责任的建议：
（一）隐瞒、截留、挪用财政收入的；
（二）虚报冒领、骗取财政拨款或者补贴的；
（三）超越权限擅自减免、不征、缓征、退付预算收入或者不按规定的预算级次入库及动用国库款项的；
（四）违反国有资产管理法规，造成国有资产损失的；
（五）违反规定将财政预算资金转为预算外资金的；
（六）擅自设立行政事业性收费、基金项目或扩大范围、提高标准的；
（七）挥霍浪费国家资金的；
（八）擅自提高补贴标准、扩大补贴范围、提高工资的；
（九）应当建账而不建账、编报虚假财务报表和其他违反会计法规的；
（十）利用职务上的便利，将公共财物非法占为己有的；
（十一）拖延、阻碍、拒绝提供与财政监督检查事项有关的资料，或者拒绝、阻碍财政监督检查的；
（十二）报复、陷害财政监督检查人员或举报人的。
任一情形 · 「被检查单位有下列行为之一的，县级以上人民政府财政部门除在法定职权范围内依法进行处理、处罚外，应当向有关部门、单位提出追究责任人员责任的建议：」
-/
def check_0ca0e597db78_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_0ca0e597db78_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_0ca0e597db78_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_0ca0e597db78_24, and_assoc]
example : (check_0ca0e597db78_24 false false false false false false false false false false false false, check_0ca0e597db78_24 false false false false false false false false false false false true, check_0ca0e597db78_24 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文
第二十六条　对违反本办法规定的单位和个人，有下列情形之一的,可以从轻、减轻或免予处罚：
（一）主动自查并及时纠正的；
（二）对财政监督检查机构查出的问题及时纠正的；
（三）数额较小，情节轻微的。
任一情形 · 「对违反本办法规定的单位和个人，有下列情形之一的,可以从轻、减轻或免予处罚：」
-/
def check_0ca0e597db78_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0ca0e597db78_26 (x1 x2 x3 : Bool) :
    check_0ca0e597db78_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0ca0e597db78_26, and_assoc]
example : (check_0ca0e597db78_26 false false false, check_0ca0e597db78_26 false false true, check_0ca0e597db78_26 true false false) =
    (false, true, true) := by decide

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文
第三十九条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_6c815ebee569_39 := reached 20260501
theorem rule_6c815ebee569_39 (d : Nat) (h : check_6c815ebee569_39 d) (later : Nat) (le : d ≤ later) :
    check_6c815ebee569_39 later := reached_later h le
example : ¬ check_6c815ebee569_39 20260430 ∧ check_6c815ebee569_39 20260501 := by
  unfold check_6c815ebee569_39 reached
  decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第五十四条　道路交通事故当事人对公安机关交通管理部门做出的交通事故认定有异议的，自接到公安机关交通管理部门送达的交通事故认定书之日起七个工作日内，可以向上一级公安机关交通管理部门提出书面复核申请。
公安机关交通管理部门收到申请人的书面复核申请后，应当在五日内做出是否予以受理的决定，并告知申请人；对已受理的复核申请，应当在三十日内做出复核结论，并书面告知申请人。
工作日数余量 · 「自接到公安机关交通管理部门送达的交通事故认定书之日起七个工作日内」
-/
def check_cd73cbb174f5_54 := remaining .workday 7
theorem rule_cd73cbb174f5_54 (used : Nat) :
    (∃ r : Int, check_cd73cbb174f5_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_cd73cbb174f5_54 .workday 6, check_cd73cbb174f5_54 .workday 7, check_cd73cbb174f5_54 .workday 8, check_cd73cbb174f5_54 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第六十四条　公安机关交通管理部门应当在三日内通过媒体、通讯、网络等途径，将交通监控技术设备记录的违法行为信息告知当事人。
日数余量 · 「三日内」
-/
def check_cd73cbb174f5_64 := remaining .day 3
theorem rule_cd73cbb174f5_64 (used : Nat) :
    (∃ r : Int, check_cd73cbb174f5_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_cd73cbb174f5_64 .day 2, check_cd73cbb174f5_64 .day 3, check_cd73cbb174f5_64 .day 4, check_cd73cbb174f5_64 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第六十七条　违反本条例第二十四条规定，影响交通安全的，由公安机关交通管理部门责令改正，并可处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cd73cbb174f5_67 := inBand 5000 20000
theorem rule_cd73cbb174f5_67 (fen : Nat) :
    check_cd73cbb174f5_67 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cd73cbb174f5_67 4999, check_cd73cbb174f5_67 5000, check_cd73cbb174f5_67 20000, check_cd73cbb174f5_67 20001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第六十八条　违反本条例第二十五条规定，校车超过核载人数搭载乘客的，处二百元以上四百元以下罚款。
罚款区间 · 「二百元以上四百元以下罚款」
-/
def check_cd73cbb174f5_68 := inBand 20000 40000
theorem rule_cd73cbb174f5_68 (fen : Nat) :
    check_cd73cbb174f5_68 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 20000 :=
  offset_iff 20000 40000 fen (by decide)
example : (check_cd73cbb174f5_68 19999, check_cd73cbb174f5_68 20000, check_cd73cbb174f5_68 40000, check_cd73cbb174f5_68 40001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第六十九条　电动自行车、人力三轮车、残疾人机动轮椅车无牌照上道路行驶或者自行车、人力三轮车加装动力装置的，处警告或者五元以上三十元以下罚款；拒绝接受罚款处罚的，可以扣留非机动车。
罚款区间 · 「五元以上三十元以下罚款」
-/
def check_cd73cbb174f5_69 := inBand 500 3000
theorem rule_cd73cbb174f5_69 (fen : Nat) :
    check_cd73cbb174f5_69 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2500 :=
  offset_iff 500 3000 fen (by decide)
example : (check_cd73cbb174f5_69 499, check_cd73cbb174f5_69 500, check_cd73cbb174f5_69 3000, check_cd73cbb174f5_69 3001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第七十一条　公路客运车辆载客超过额定乘员的，处二百元以上三百元以下罚款；超过额定乘员百分之二十或者违反规定载货的，处五百元以上一千二百元以下罚款。
货运机动车超过核定载质量的，处二百元以上三百元以下罚款；超过核定载质量百分之三十或者违反规定载客的，处五百元以上一千二百元以下罚款。
有前两款行为的，由公安机关交通管理部门扣留机动车至违法状态消除。
运输单位的车辆有本条第一款、第二款规定的情形，经处罚不改的，对直接负责的主管人员处二千元以上三千元以下罚款。
罚款区间 · 「二千元以上三千元以下罚款」
-/
def check_cd73cbb174f5_71 := inBand 200000 300000
theorem rule_cd73cbb174f5_71 (fen : Nat) :
    check_cd73cbb174f5_71 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 100000 :=
  offset_iff 200000 300000 fen (by decide)
example : (check_cd73cbb174f5_71 199999, check_cd73cbb174f5_71 200000, check_cd73cbb174f5_71 300000, check_cd73cbb174f5_71 300001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第七十二条　伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，由公安机关交通管理部门予以收缴，扣留该机动车，依法处十五日以下拘留，并处二千元以上五千元以下罚款；构成犯罪的，依法追究刑事责任。
伪造、变造或者使用伪造、变造的检验合格标志、保险标志的，由公安机关交通管理部门予以收缴，扣留该机动车，依法处十日以下拘留，并处一千元以上三千元以下罚款；构成犯罪的，依法追究刑事责任。
使用其他车辆的机动车登记证书、号牌、行驶证、检验合格标志、保险标志的，由公安机关交通管理部门予以收缴，扣留该机动车，处二千元以上五千元以下罚款。
当事人提供相应的合法证明或者补办相应手续的，应当及时退还机动车。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_cd73cbb174f5_72 := inBand 100000 300000
theorem rule_cd73cbb174f5_72 (fen : Nat) :
    check_cd73cbb174f5_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_cd73cbb174f5_72 99999, check_cd73cbb174f5_72 100000, check_cd73cbb174f5_72 300000, check_cd73cbb174f5_72 300001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第七十九条　机动车驾驶人违反本条例第三十九条规定的，处警告或者二十元以上一百二十元以下罚款。
罚款区间 · 「二十元以上一百二十元以下罚款」
-/
def check_cd73cbb174f5_79 := inBand 2000 12000
theorem rule_cd73cbb174f5_79 (fen : Nat) :
    check_cd73cbb174f5_79 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 10000 :=
  offset_iff 2000 12000 fen (by decide)
example : (check_cd73cbb174f5_79 1999, check_cd73cbb174f5_79 2000, check_cd73cbb174f5_79 12000, check_cd73cbb174f5_79 12001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第八十条　拖拉机驾驶人违反本条例第四十一条规定的，处警告或者五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_cd73cbb174f5_80 := inBand 5000 10000
theorem rule_cd73cbb174f5_80 (fen : Nat) :
    check_cd73cbb174f5_80 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_cd73cbb174f5_80 4999, check_cd73cbb174f5_80 5000, check_cd73cbb174f5_80 10000, check_cd73cbb174f5_80 10001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第八十一条　对违反本条例第四十二条和第四十三条关于机动车停车规定的，交通警察可以指出违法行为，并予以口头警告，令其立即驶离。
机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处二十元以上一百二十元以下罚款，并可以将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
罚款区间 · 「二十元以上一百二十元以下罚款」
-/
def check_cd73cbb174f5_81 := inBand 2000 12000
theorem rule_cd73cbb174f5_81 (fen : Nat) :
    check_cd73cbb174f5_81 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 10000 :=
  offset_iff 2000 12000 fen (by decide)
example : (check_cd73cbb174f5_81 1999, check_cd73cbb174f5_81 2000, check_cd73cbb174f5_81 12000, check_cd73cbb174f5_81 12001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第八十二条　城市客运车辆驾驶人搭载乘客违反本条例第四十三条第三款规定的，处五十元以上二百元以下罚款。
城市公共汽车在站外上下乘客的，处一百元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cd73cbb174f5_82 := inBand 5000 20000
theorem rule_cd73cbb174f5_82 (fen : Nat) :
    check_cd73cbb174f5_82 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cd73cbb174f5_82 4999, check_cd73cbb174f5_82 5000, check_cd73cbb174f5_82 20000, check_cd73cbb174f5_82 20001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第八十三条　驾驭畜力车的驾驭人有下列行为之一的，交通警察应当予以警告，或者处五元以上三十元以下罚款：
（一）驾驭未驯服的牲畜的；
（二）横过道路不下车牵引牲畜的；
（三）离开畜力车不拴系牲畜的；
（四）驾驭畜力车并行的。
任一情形 · 「驾驭畜力车的驾驭人有下列行为之一的，交通警察应当予以警告，或者处五元以上三十元以下罚款：」
-/
def check_cd73cbb174f5_83 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd73cbb174f5_83 (x1 x2 x3 x4 : Bool) :
    check_cd73cbb174f5_83 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd73cbb174f5_83, and_assoc]
example : (check_cd73cbb174f5_83 false false false false, check_cd73cbb174f5_83 false false false true, check_cd73cbb174f5_83 true false false false) =
    (false, true, true) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第八十四条　乘车人违反本条例第四十八条规定的，处警告或者五元以上三十元以下罚款。
罚款区间 · 「五元以上三十元以下罚款」
-/
def check_cd73cbb174f5_84 := inBand 500 3000
theorem rule_cd73cbb174f5_84 (fen : Nat) :
    check_cd73cbb174f5_84 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2500 :=
  offset_iff 500 3000 fen (by decide)
example : (check_cd73cbb174f5_84 499, check_cd73cbb174f5_84 500, check_cd73cbb174f5_84 3000, check_cd73cbb174f5_84 3001) =
    (false, true, true, false) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第八十八条　执行职务的交通警察认为应当对道路交通违法行为人给予暂扣或者吊销机动车驾驶证处罚的，可以先予扣留机动车驾驶证，并在二十四小时内将案件移交公安机关交通管理部门处理。
道路交通违法行为人应当在十五日内到公安机关交通管理部门接受处理。无正当理由逾期未接受处理的，吊销机动车驾驶证。
公安机关交通管理部门暂扣或者吊销机动车驾驶证的，应当出具行政处罚决定书。
日数余量 · 「十五日内」
-/
def check_cd73cbb174f5_88 := remaining .day 15
theorem rule_cd73cbb174f5_88 (used : Nat) :
    (∃ r : Int, check_cd73cbb174f5_88 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cd73cbb174f5_88 .day 14, check_cd73cbb174f5_88 .day 15, check_cd73cbb174f5_88 .day 16, check_cd73cbb174f5_88 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文
第四十七条　机动车维修经营者不得有下列行为：
（一）使用假冒、伪劣配件；
（二）擅自改装机动车；
（三）承修已报废的机动车；
（四）利用配件拼装机动车；
（五）编造维修理由误导消费；
（六）法律、法规禁止的其他行为。
禁止行为 · 「机动车维修经营者不得有下列行为：」
-/
def check_0ee86020247a_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0ee86020247a_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0ee86020247a_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0ee86020247a_47, and_assoc]
example : (check_0ee86020247a_47 false false false false false false, check_0ee86020247a_47 false false false false false true, check_0ee86020247a_47 true false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文
第六十二条　违反本条例规定，客运经营者有下列情形之一的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上二千元以下罚款：
（一）伪造、涂改、转让、租借客运标志牌；
（二）包车客运经营者不能提供包车合同。
任一情形 · 「违反本条例规定，客运经营者有下列情形之一的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上二千元以下罚款：」
-/
def check_0ee86020247a_62 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0ee86020247a_62 (x1 x2 : Bool) :
    check_0ee86020247a_62 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0ee86020247a_62]
example : (check_0ee86020247a_62 false false, check_0ee86020247a_62 false true, check_0ee86020247a_62 true false) =
    (false, true, true) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文
第六十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_0ee86020247a_66 := reached 20250301
theorem rule_0ee86020247a_66 (d : Nat) (h : check_0ee86020247a_66 d) (later : Nat) (le : d ≤ later) :
    check_0ee86020247a_66 later := reached_later h le
example : ¬ check_0ee86020247a_66 20250228 ∧ check_0ee86020247a_66 20250301 := by
  unfold check_0ee86020247a_66 reached
  decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第十六条　新建城镇居民楼应当在便于投递的位置设置与用户数相应的邮政信报箱（群）。邮政信报箱（群）建设纳入建筑工程统一规划，其制作和安装费用纳入建设项目总体预算；设计单位应当按照国家规定的标准进行设计；建设单位应当按照国家规定的标准设置信报箱（群），并与主体工程同时施工、验收；邮政信报箱（群）的验收资料，应当自工程竣工验收合格之日起15日内报邮政管理机构备案。未按照规定设置信报箱（群）的，由邮政管理机构责令建设单位限期设置，所需费用由建设单位承担。
已建成使用的城镇居民楼未设置邮政信报箱（群）的，产权人或者其委托的物业管理单位应当负责补建；逾期未补建的，由邮政管理机构指定其他单位设置邮政信报箱（群），所需费用由该居民楼的产权人或者其委托的物业管理单位承担。
产权人或者其委托的物业管理单位应当负责邮政信报箱（群）的维护和管理。
日数余量 · 「自工程竣工验收合格之日起15日内」
-/
def check_0d2d1d5d9e34_16 := remaining .day 15
theorem rule_0d2d1d5d9e34_16 (used : Nat) :
    (∃ r : Int, check_0d2d1d5d9e34_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0d2d1d5d9e34_16 .day 14, check_0d2d1d5d9e34_16 .day 15, check_0d2d1d5d9e34_16 .day 16, check_0d2d1d5d9e34_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第二十五条　任何单位或者个人不得有下列行为：
（一）未经批准仿印邮票和邮资图案；
（二）伪造、变造邮资凭证；
（三）私拆、隐匿、毁弃他人的邮件；
（四）擅自使用邮政专用名称，伪造或者冒用邮政专用标志、专用工具、专用品；
（五）损毁或者擅自迁移邮筒（箱）、邮政报刊亭、邮政信报箱、邮政编码牌等邮政设施，擅自开启和封闭邮筒（箱）、信报箱；
（六）非法拦截运邮车辆；
（七）法律、法规禁止的其他行为。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_0d2d1d5d9e34_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0d2d1d5d9e34_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0d2d1d5d9e34_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0d2d1d5d9e34_25, and_assoc]
example : (check_0d2d1d5d9e34_25 false false false false false false false, check_0d2d1d5d9e34_25 false false false false false false true, check_0d2d1d5d9e34_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第三十条　邮政企业应当建立和完善服务质量管理制度，设置用户监督信箱、公布监督电话号码，接受社会和用户对邮政企业服务质量的监督。
邮政企业对用户的投诉，应当自接到投诉之日起30日内将处理结果答复用户。
用户对处理结果有异议的，可以向邮政管理机构申诉。邮政管理机构应当自接到申诉之日起30日内作出答复。
日数余量 · 「自接到投诉之日起30日内」
-/
def check_0d2d1d5d9e34_30 := remaining .day 30
theorem rule_0d2d1d5d9e34_30 (used : Nat) :
    (∃ r : Int, check_0d2d1d5d9e34_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0d2d1d5d9e34_30 .day 29, check_0d2d1d5d9e34_30 .day 30, check_0d2d1d5d9e34_30 .day 31, check_0d2d1d5d9e34_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第五十九条　任何组织和个人有本条例第二十五条第一项、第二项、第三项、第五项、第六项行为之一，尚不构成犯罪的，依法给予治安管理处罚；有本条例第二十五条第四项行为的，由邮政管理机构责令改正，没收伪造的邮政专用品以及违法所得，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_0d2d1d5d9e34_59 := inBand 1000000 5000000
theorem rule_0d2d1d5d9e34_59 (fen : Nat) :
    check_0d2d1d5d9e34_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0d2d1d5d9e34_59 999999, check_0d2d1d5d9e34_59 1000000, check_0d2d1d5d9e34_59 5000000, check_0d2d1d5d9e34_59 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第六十条　邮政企业有本条例第三十一条第一项、第二项行为之一的，由邮政管理机构责令改正，可以处1万元以下的罚款；情节严重的，处2万元以上5万元以下的罚款；对直接负责的主管人员和其他直接责任人员依法给予处分。
邮政企业从业人员有本条例第三十一条第三项行为，故意延误投递邮件的，由邮政企业给予处分。
邮政企业、快递企业有本条例第三十一条第五项行为的，由价格主管部门依照《中华人民共和国价格法》的规定处罚。
罚款区间 · 「2万元以上5万元以下的罚款」
-/
def check_0d2d1d5d9e34_60 := inBand 2000000 5000000
theorem rule_0d2d1d5d9e34_60 (fen : Nat) :
    check_0d2d1d5d9e34_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0d2d1d5d9e34_60 1999999, check_0d2d1d5d9e34_60 2000000, check_0d2d1d5d9e34_60 5000000, check_0d2d1d5d9e34_60 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文
第二十九条　禁止下列扰乱邮电通信秩序的行为：
(一)伪造、冒用邮电专用标志、邮电标志服、邮电日戳、邮袋等邮电专用品；
(二)未经监制，生产、销售通信使用的信封；
(三)擅自在公用通信网内接装通信终端设备或影响公用通信网安全运行的设施、设备；
(四)盗用他人电话帐号、号码，盗接他人电话线路；
(五)擅自将住宅电话、办公电话改为公用电话经营市内、长途电话等业务，或其他擅自扩大、改变邮电通信设施、设备的用途；
(六)非法复制、销售、使用重号的无线移动电话等通信附属设备；
(七)其他扰乱邮电通信秩序的行为。
禁止行为 · 「禁止下列扰乱邮电通信秩序的行为：」
-/
def check_c351da1cef2c_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c351da1cef2c_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c351da1cef2c_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c351da1cef2c_29, and_assoc]
example : (check_c351da1cef2c_29 false false false false false false false, check_c351da1cef2c_29 false false false false false false true, check_c351da1cef2c_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文
第三十七条　禁止下列危害邮电通信设施安全的行为：
(一)擅自移动、损坏、拆除邮电通信设施，盗窃邮电通信器材；
(二)向投币式公用电话机、磁卡电话机、信筒(箱)、自动出售设备等邮电通信设施内抛塞易燃易爆物品、可渍物、可秽物以及其他杂物；
(三)在通信电杆、拉线、塔架、标桩等附属设施上攀登、搭挂物品、拴系牲口或其他物品；
(四)在架空通信线路、地下通信电缆、市话管道以及电杆、拉线、塔架等邮电通信设施的地面安全防护范围内爆破、取土、钻探、种树、搭建房屋及其他建筑、堆放易燃易爆物品、倾倒垃圾及腐蚀性废液废渣；
(五)其他危害邮电通信设施安全的行为。
禁止行为 · 「禁止下列危害邮电通信设施安全的行为：」
-/
def check_c351da1cef2c_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c351da1cef2c_37 (x1 x2 x3 x4 x5 : Bool) :
    check_c351da1cef2c_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c351da1cef2c_37, and_assoc]
example : (check_c351da1cef2c_37 false false false false false, check_c351da1cef2c_37 false false false false true, check_c351da1cef2c_37 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文
第四十四条　禁止下列妨害邮电通信工作正常进行的行为：
(一)拦截或强行搭乘邮车，盗窃、哄抢邮件、电报；
(二)非法检查、扣压邮件、电报或邮电专用车辆，扣留邮运车辆驾驶员和邮件押运员；
(三)阻碍邮电工作人员执行公务或殴打、辱骂、伤害执行公务的邮电工作人员；
(四)在邮电局(所)和邮筒(箱)、公用电话亭等邮电通信设施周围设摊、堆积杂物，阻塞通道；
(五)其他妨害邮电通信工作的行为。
禁止行为 · 「禁止下列妨害邮电通信工作正常进行的行为：」
-/
def check_c351da1cef2c_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c351da1cef2c_44 (x1 x2 x3 x4 x5 : Bool) :
    check_c351da1cef2c_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c351da1cef2c_44, and_assoc]
example : (check_c351da1cef2c_44 false false false false false, check_c351da1cef2c_44 false false false false true, check_c351da1cef2c_44 true false false false false) =
    (false, true, true) := by decide

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文
第二十六条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令停止违法行为，处5万元以上10万元以下的罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任：
（一）无资质或者超越资质许可范围从事雷电防护装置检测的；
（二）雷电防护装置设计依法应经当地气象主管机构审核，未经审核或者审核未通过，擅自施工的；
（三）雷电防护装置依法应经当地气象主管机构竣工验收，未经竣工验收或者竣工验收不合格，擅自投入使用的。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_67c3ed3cee5e_26 := inBand 5000000 10000000
theorem rule_67c3ed3cee5e_26 (fen : Nat) :
    check_67c3ed3cee5e_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_67c3ed3cee5e_26 4999999, check_67c3ed3cee5e_26 5000000, check_67c3ed3cee5e_26 10000000, check_67c3ed3cee5e_26 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文
第十五条　县级以上人民代表大会财政经济委员会应当在收到本级预算草案初步方案之日起十日内进行初步审查，提出初步审查意见，及时印送本级人民政府财政部门研究处理。本级人民政府财政部门应当结合初步审查意见对预算草案和报告作进一步修改完善，并在收到初步审查意见七日内反馈处理情况。
前款规定的初步审查意见以及本级人民政府财政部门反馈的处理情况报告，应当印发本级人民代表大会代表。
日数余量 · 「十日内」
-/
def check_fff913ea8e78_15 := remaining .day 10
theorem rule_fff913ea8e78_15 (used : Nat) :
    (∃ r : Int, check_fff913ea8e78_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fff913ea8e78_15 .day 9, check_fff913ea8e78_15 .day 10, check_fff913ea8e78_15 .day 11, check_fff913ea8e78_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文
第二十九条　县级以上人民政府财政部门在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人民代表大会财政经济委员会进行初步审查。
县级以上人民代表大会财政经济委员会应当在收到预算调整初步方案之日起十日内提出初步审查意见，反馈本级人民政府财政部门处理。本级人民政府财政部门应当在收到初步审查意见七日内反馈处理情况。
前款规定的初步审查意见以及本级人民政府财政部门反馈的处理情况报告，应当印发本级人民代表大会常务委员会组成人员。
日数余量 · 「十日内」
-/
def check_fff913ea8e78_29 := remaining .day 10
theorem rule_fff913ea8e78_29 (used : Nat) :
    (∃ r : Int, check_fff913ea8e78_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fff913ea8e78_29 .day 9, check_fff913ea8e78_29 .day 10, check_fff913ea8e78_29 .day 11, check_fff913ea8e78_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文
第四十六条　县级以上人民代表大会常务委员会办事机构在本级人民代表大会常务委员会会议结束后十日内，整理常务委员会组成人员对审计工作报告、审计查出问题整改情况报告的审议意见，按照相关规定交由本级人民政府研究处理。本级人民政府应当在规定期限内向本级人民代表大会常务委员会提出研究处理情况报告。本级人民代表大会常务委员会办事机构应当跟踪督查审议意见的落实情况。
日数余量 · 「十日内」
-/
def check_fff913ea8e78_46 := remaining .day 10
theorem rule_fff913ea8e78_46 (used : Nat) :
    (∃ r : Int, check_fff913ea8e78_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fff913ea8e78_46 .day 9, check_fff913ea8e78_46 .day 10, check_fff913ea8e78_46 .day 11, check_fff913ea8e78_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文
第五十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_fff913ea8e78_53 := reached 20210101
theorem rule_fff913ea8e78_53 (d : Nat) (h : check_fff913ea8e78_53 d) (later : Nat) (le : d ≤ later) :
    check_fff913ea8e78_53 later := reached_later h le
example : ¬ check_fff913ea8e78_53 20201231 ∧ check_fff913ea8e78_53 20210101 := by
  unfold check_fff913ea8e78_53 reached
  decide

end LocalLaw.Supplement
