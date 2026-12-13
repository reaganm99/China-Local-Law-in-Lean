import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十七条（节选）　在河道管理范围内从事开采矿产资源、建设地下工程或者考古发掘活动，不得影响河道和堤防工程安全。
适用语境与禁止行为
-/
def check_18b4a453138b_37 : Rule :=
  ⟨"在河道管理范围内从事开采矿产资源、建设地下工程或者考古发掘活动", "在河道管理范围内从事开采矿产资源、建设地下工程或者考古发掘活动", "", "影响河道和堤防工程安全", .ban⟩
theorem rule_18b4a453138b_37 (e : Evidence) :
    review check_18b4a453138b_37 e = outcome check_18b4a453138b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b4a453138b_37.context = .yes ∧ e.party check_18b4a453138b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b4a453138b_37.action = .yes ∧ qualification check_18b4a453138b_37 e = .yes :=
  review_iff check_18b4a453138b_37 e
example : tests check_18b4a453138b_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
