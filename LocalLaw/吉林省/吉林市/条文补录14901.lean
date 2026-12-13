import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第十四条（节选）　市、区（开发区）政府应当在年度财政预算中，对市政设施的管理、维修养护及应急处置资金予以保障。
明示主体的整句履行义务
-/
def check_0ecadfda04d0_14 : Rule :=
  ⟨"市、区（开发区）政府", "市、区（开发区）政府", "", "在年度财政预算中，对市政设施的管理、维修养护及应急处置资金予以保障", .duty⟩
theorem rule_0ecadfda04d0_14 (e : Evidence) :
    review check_0ecadfda04d0_14 e = outcome check_0ecadfda04d0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ecadfda04d0_14.context = .yes ∧ e.party check_0ecadfda04d0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ecadfda04d0_14.action = .yes ∧ qualification check_0ecadfda04d0_14 e = .yes :=
  review_iff check_0ecadfda04d0_14 e
example : tests check_0ecadfda04d0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
