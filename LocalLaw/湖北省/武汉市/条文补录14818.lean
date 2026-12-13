import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十五条（节选）　有关国家机关对涉嫌违法的企业财产采取查封、扣押、冻结等措施，应当依照法定权限和程序进行。
适用语境与履行义务
-/
def check_eea03cf3f952_25 : Rule :=
  ⟨"有关国家机关对涉嫌违法的企业财产采取查封、扣押、冻结等措施", "有关国家机关对涉嫌违法的企业财产采取查封、扣押、冻结等措施", "", "依照法定权限和程序进行", .duty⟩
theorem rule_eea03cf3f952_25 (e : Evidence) :
    review check_eea03cf3f952_25 e = outcome check_eea03cf3f952_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_eea03cf3f952_25.context = .yes ∧ e.party check_eea03cf3f952_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eea03cf3f952_25.action = .yes ∧ qualification check_eea03cf3f952_25 e = .yes :=
  review_iff check_eea03cf3f952_25 e
example : tests check_eea03cf3f952_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
