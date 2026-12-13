import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十八条（节选）　市、区人民政府应当加强浑江流域水生态功能的保护与修复，建设沿江沿河植被缓冲带、隔离带等水生态保护与修复工程，有计划地实行退耕还河、还林、还草、还湿，拓展水生态空间，维护水生态健康，提高水体自然净化和修复能力。
明示主体的整句履行义务
-/
def check_d69535dbb2d1_28 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "加强浑江流域水生态功能的保护与修复，建设沿江沿河植被缓冲带、隔离带等水生态保护与修复工程，有计划地实行退耕还河、还林、还草、还湿，拓展水生态空间，维护水生态健康，提高水体自然净化和修复能力", .duty⟩
theorem rule_d69535dbb2d1_28 (e : Evidence) :
    review check_d69535dbb2d1_28 e = outcome check_d69535dbb2d1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d69535dbb2d1_28.context = .yes ∧ e.party check_d69535dbb2d1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d69535dbb2d1_28.action = .yes ∧ qualification check_d69535dbb2d1_28 e = .yes :=
  review_iff check_d69535dbb2d1_28 e
example : tests check_d69535dbb2d1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
