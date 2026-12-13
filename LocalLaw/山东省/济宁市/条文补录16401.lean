import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第二十四条（节选）　在城市规划区新建绿化工程时应当选用不易产生飞絮的绿化树木，并制定计划逐步更换现有易产生飞絮的绿化树木。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_66b0fbec1776_24 : Rule :=
  ⟨"在城市规划区新建绿化工程时", "本分句依上下文确定的适用主体", "", "选用不易产生飞絮的绿化树木，并制定计划逐步更换现有易产生飞絮的绿化树木", .duty⟩
theorem rule_66b0fbec1776_24 (e : Evidence) :
    review check_66b0fbec1776_24 e = outcome check_66b0fbec1776_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_66b0fbec1776_24.context = .yes ∧ e.party check_66b0fbec1776_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66b0fbec1776_24.action = .yes ∧ qualification check_66b0fbec1776_24 e = .yes :=
  review_iff check_66b0fbec1776_24 e
example : tests check_66b0fbec1776_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十六条（节选）　医疗机构及医务人员应当对遗体进行符合伦理原则的医学处理，维护捐献者的尊严。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cc49fe915bac_26 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗机构及医务人员", "", "对遗体进行符合伦理原则的医学处理，维护捐献者的尊严", .duty⟩
theorem rule_cc49fe915bac_26 (e : Evidence) :
    review check_cc49fe915bac_26 e = outcome check_cc49fe915bac_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc49fe915bac_26.context = .yes ∧ e.party check_cc49fe915bac_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc49fe915bac_26.action = .yes ∧ qualification check_cc49fe915bac_26 e = .yes :=
  review_iff check_cc49fe915bac_26 e
example : tests check_cc49fe915bac_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
