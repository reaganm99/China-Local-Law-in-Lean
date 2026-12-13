import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第八条（节选）　市政工程设施受国家法律的保护，任何单位和个人都有依法使用的权利和保护的义务，并有权对损害市政工程设施的行为进行制止、检举、投诉。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18b1a9e58074_8 : Rule :=
  ⟨"市政工程设施受国家法律的保护，任何单位和个人都有依法使用的权利和保护的义务，并", "本分句依上下文确定的适用主体", "", "对损害市政工程设施的行为进行制止、检举、投诉", .right⟩
theorem rule_18b1a9e58074_8 (e : Evidence) :
    review check_18b1a9e58074_8 e = outcome check_18b1a9e58074_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b1a9e58074_8.context = .yes ∧ e.party check_18b1a9e58074_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b1a9e58074_8.action = .yes ∧ qualification check_18b1a9e58074_8 e = .yes :=
  review_iff check_18b1a9e58074_8 e
example : tests check_18b1a9e58074_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
