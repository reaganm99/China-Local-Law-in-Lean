import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十六条（节选）　自治州各级人民法院、人民检察院的判决书、起诉书等各类法律文书，视当事人情况应当同时或者分别使用藏文、国家通用文字。
适用语境与履行义务
-/
def check_13bff76714e9_16 : Rule :=
  ⟨"自治州各级人民法院、人民检察院的判决书、起诉书等各类法律文书", "视当事人情况", "", "同时或者分别使用藏文、国家通用文字", .duty⟩
theorem rule_13bff76714e9_16 (e : Evidence) :
    review check_13bff76714e9_16 e = outcome check_13bff76714e9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_13bff76714e9_16.context = .yes ∧ e.party check_13bff76714e9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13bff76714e9_16.action = .yes ∧ qualification check_13bff76714e9_16 e = .yes :=
  review_iff check_13bff76714e9_16 e
example : tests check_13bff76714e9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
