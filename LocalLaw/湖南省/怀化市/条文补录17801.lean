import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第十六条（节选）　本条例施行前停车设施已经投入开放使用的，经营者应当在本条例施行之日起三个月内，参照前款规定办理备案手续。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30470bf9a6cb_16 : Rule :=
  ⟨"本条例施行前停车设施已经投入开放使用的", "经营者", "", "在本条例施行之日起三个月内，参照前款规定办理备案手续", .duty⟩
theorem rule_30470bf9a6cb_16 (e : Evidence) :
    review check_30470bf9a6cb_16 e = outcome check_30470bf9a6cb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_30470bf9a6cb_16.context = .yes ∧ e.party check_30470bf9a6cb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30470bf9a6cb_16.action = .yes ∧ qualification check_30470bf9a6cb_16 e = .yes :=
  review_iff check_30470bf9a6cb_16 e
example : tests check_30470bf9a6cb_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
