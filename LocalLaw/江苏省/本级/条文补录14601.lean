import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三十二条（节选）　人民检察院应当加强对知识产权刑事、民事、行政诉讼的法律监督工作，积极探索涉知识产权民事、行政公益诉讼工作，依法支持受损害的组织或者个人提起诉讼。
适用语境与履行义务
-/
def check_62f02681b3e1_32 : Rule :=
  ⟨"人民检察院", "人民检察院", "", "加强对知识产权刑事、民事、行政诉讼的法律监督工作，积极探索涉知识产权民事、行政公益诉讼工作，依法支持受损害的组织或者个人提起诉讼", .duty⟩
theorem rule_62f02681b3e1_32 (e : Evidence) :
    review check_62f02681b3e1_32 e = outcome check_62f02681b3e1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_62f02681b3e1_32.context = .yes ∧ e.party check_62f02681b3e1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62f02681b3e1_32.action = .yes ∧ qualification check_62f02681b3e1_32 e = .yes :=
  review_iff check_62f02681b3e1_32 e
example : tests check_62f02681b3e1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
