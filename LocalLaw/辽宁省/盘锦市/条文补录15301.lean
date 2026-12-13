import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十三条（节选）　气象预报风速达到六级以上，不得进行土方挖填、转运和建筑拆除等易产生扬尘的作业。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd7a6bbd4b11_33 : Rule :=
  ⟨"气象预报风速达到六级以上，", "本分句依上下文确定的适用主体", "", "进行土方挖填、转运和建筑拆除等易产生扬尘的作业", .ban⟩
theorem rule_cd7a6bbd4b11_33 (e : Evidence) :
    review check_cd7a6bbd4b11_33 e = outcome check_cd7a6bbd4b11_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd7a6bbd4b11_33.context = .yes ∧ e.party check_cd7a6bbd4b11_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd7a6bbd4b11_33.action = .yes ∧ qualification check_cd7a6bbd4b11_33 e = .yes :=
  review_iff check_cd7a6bbd4b11_33 e
example : tests check_cd7a6bbd4b11_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第十八条（节选）　市、县（区）民政部门应当建立和完善惠民殡葬制度，免除低保对象、低收入家庭、特困供养人员等困难群体和见义勇为牺牲人员、人体器官捐献者、查实不了身源的无主（名）遗体的基本殡葬服务费用，逐步扩大基本殡葬服务项目范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dad7e0fe9aa0_18 : Rule :=
  ⟨"市、县（区）民政部门", "市、县（区）民政部门", "", "建立和完善惠民殡葬制度，免除低保对象、低收入家庭、特困供养人员等困难群体和见义勇为牺牲人员、人体器官捐献者、查实不了身源的无主（名）遗体的基本殡葬服务费用，逐步扩大基本殡葬服务项目范围", .duty⟩
theorem rule_dad7e0fe9aa0_18 (e : Evidence) :
    review check_dad7e0fe9aa0_18 e = outcome check_dad7e0fe9aa0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_dad7e0fe9aa0_18.context = .yes ∧ e.party check_dad7e0fe9aa0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dad7e0fe9aa0_18.action = .yes ∧ qualification check_dad7e0fe9aa0_18 e = .yes :=
  review_iff check_dad7e0fe9aa0_18 e
example : tests check_dad7e0fe9aa0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十三条（节选）　市、县（区）气象主管机构应当会同农业农村部门推进智慧农业气象服务基地及业务平台建设，发展农业气象灾害风险预警技术，提升农业生产全过程气象灾害精细化预警能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f91d40d7d95_13 : Rule :=
  ⟨"市、县（区）气象主管机构", "市、县（区）气象主管机构", "", "会同农业农村部门推进智慧农业气象服务基地及业务平台建设，发展农业气象灾害风险预警技术，提升农业生产全过程气象灾害精细化预警能力", .duty⟩
theorem rule_5f91d40d7d95_13 (e : Evidence) :
    review check_5f91d40d7d95_13 e = outcome check_5f91d40d7d95_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f91d40d7d95_13.context = .yes ∧ e.party check_5f91d40d7d95_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f91d40d7d95_13.action = .yes ∧ qualification check_5f91d40d7d95_13 e = .yes :=
  review_iff check_5f91d40d7d95_13 e
example : tests check_5f91d40d7d95_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十六条（节选）　市、县（区）气象主管机构应当加强对雷电灾害防御工作的管理，并会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施安装的雷电防护装置的检测工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f91d40d7d95_16 : Rule :=
  ⟨"市、县（区）气象主管机构", "市、县（区）气象主管机构", "", "加强对雷电灾害防御工作的管理，并会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施安装的雷电防护装置的检测工作", .duty⟩
theorem rule_5f91d40d7d95_16 (e : Evidence) :
    review check_5f91d40d7d95_16 e = outcome check_5f91d40d7d95_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f91d40d7d95_16.context = .yes ∧ e.party check_5f91d40d7d95_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f91d40d7d95_16.action = .yes ∧ qualification check_5f91d40d7d95_16 e = .yes :=
  review_iff check_5f91d40d7d95_16 e
example : tests check_5f91d40d7d95_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
