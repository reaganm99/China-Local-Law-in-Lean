import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第二十九条（节选）　旅游经营者不得使用高音广播喇叭或者采用其他发出高噪声的方式，招徕旅游者或者推销产品、服务。
适用语境与禁止行为
-/
def check_21f5f5333ce7_29 : Rule :=
  ⟨"旅游经营者", "旅游经营者", "", "使用高音广播喇叭或者采用其他发出高噪声的方式，招徕旅游者或者推销产品、服务", .ban⟩
theorem rule_21f5f5333ce7_29 (e : Evidence) :
    review check_21f5f5333ce7_29 e = outcome check_21f5f5333ce7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_21f5f5333ce7_29.context = .yes ∧ e.party check_21f5f5333ce7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21f5f5333ce7_29.action = .yes ∧ qualification check_21f5f5333ce7_29 e = .yes :=
  review_iff check_21f5f5333ce7_29 e
example : tests check_21f5f5333ce7_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
