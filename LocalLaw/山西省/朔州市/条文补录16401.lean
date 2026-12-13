import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十三条（节选）　农村自建房确需改变使用用途的,房屋所有权人应当对房屋质量安全是否符合用途改变后的要求进行技术鉴定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_32cec86be6e9_23 : Rule :=
  ⟨"本条适用范围与共同条件", "农村自建房确需改变使用用途的,房屋所有权人", "", "对房屋质量安全是否符合用途改变后的要求进行技术鉴定", .duty⟩
theorem rule_32cec86be6e9_23 (e : Evidence) :
    review check_32cec86be6e9_23 e = outcome check_32cec86be6e9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_32cec86be6e9_23.context = .yes ∧ e.party check_32cec86be6e9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32cec86be6e9_23.action = .yes ∧ qualification check_32cec86be6e9_23 e = .yes :=
  review_iff check_32cec86be6e9_23 e
example : tests check_32cec86be6e9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十八条（节选）　常务委员会法制工作委员会，应当会同市人民代表大会有关专门委员会和常务委员会有关工作机构，对各方面提出的立法计划建议进行论证，提出是否列入年度立法计划的报告，提请常务委员会主任会议（以下简称主任会议）讨论决定，并向社会公布。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c616770fb9e7_18 : Rule :=
  ⟨"常务委员会法制工作委员会，", "本分句依上下文确定的适用主体", "", "会同市人民代表大会有关专门委员会和常务委员会有关工作机构，对各方面提出的立法计划建议进行论证，提出是否列入年度立法计划的报告，提请常务委员会主任会议（以下简称主任会议）讨论决定，并向社会公布", .duty⟩
theorem rule_c616770fb9e7_18 (e : Evidence) :
    review check_c616770fb9e7_18 e = outcome check_c616770fb9e7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c616770fb9e7_18.context = .yes ∧ e.party check_c616770fb9e7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c616770fb9e7_18.action = .yes ∧ qualification check_c616770fb9e7_18 e = .yes :=
  review_iff check_c616770fb9e7_18 e
example : tests check_c616770fb9e7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十三条（节选）　提出地方性法规案（以下简称法规案）的机关，在提出法规案前，对法规草案中重大问题的不同意见，应当负责做好协调工作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c616770fb9e7_23 : Rule :=
  ⟨"提出地方性法规案（以下简称法规案）的机关，在提出法规案前，对法规草案中重大问题的不同意见，", "本分句依上下文确定的适用主体", "", "负责做好协调工作", .duty⟩
theorem rule_c616770fb9e7_23 (e : Evidence) :
    review check_c616770fb9e7_23 e = outcome check_c616770fb9e7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c616770fb9e7_23.context = .yes ∧ e.party check_c616770fb9e7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c616770fb9e7_23.action = .yes ∧ qualification check_c616770fb9e7_23 e = .yes :=
  review_iff check_c616770fb9e7_23 e
example : tests check_c616770fb9e7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
