import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第六条（节选）　社区居（村）民委员会在街道办事处、乡（镇）人民政府指导下开展具体工作，监督物业服务人依法履行义务，有权就业主反映的物业管理事项向业主大会、业主委员会、物业服务人进行询问，调解物业纠纷。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e50ab69a8e7_6 : Rule :=
  ⟨"社区居（村）民委员会在街道办事处、乡（镇）人民政府指导下开展具体工作，监督物业服务人依法履行义务，", "本分句依上下文确定的适用主体", "", "就业主反映的物业管理事项向业主大会、业主委员会、物业服务人进行询问，调解物业纠纷", .right⟩
theorem rule_0e50ab69a8e7_6 (e : Evidence) :
    review check_0e50ab69a8e7_6 e = outcome check_0e50ab69a8e7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e50ab69a8e7_6.context = .yes ∧ e.party check_0e50ab69a8e7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e50ab69a8e7_6.action = .yes ∧ qualification check_0e50ab69a8e7_6 e = .yes :=
  review_iff check_0e50ab69a8e7_6 e
example : tests check_0e50ab69a8e7_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
