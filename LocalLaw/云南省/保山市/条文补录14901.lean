import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当在政策体系、设施布局、人才培养等方面推动医养康养相结合，统筹推进医疗卫生服务与养老服务融合发展，建立健全老年健康服务体系，保障老年人基本健康养老服务需求。
明示主体的整句履行义务
-/
def check_a71f237d9f2d_27 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "在政策体系、设施布局、人才培养等方面推动医养康养相结合，统筹推进医疗卫生服务与养老服务融合发展，建立健全老年健康服务体系，保障老年人基本健康养老服务需求", .duty⟩
theorem rule_a71f237d9f2d_27 (e : Evidence) :
    review check_a71f237d9f2d_27 e = outcome check_a71f237d9f2d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a71f237d9f2d_27.context = .yes ∧ e.party check_a71f237d9f2d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a71f237d9f2d_27.action = .yes ∧ qualification check_a71f237d9f2d_27 e = .yes :=
  review_iff check_a71f237d9f2d_27 e
example : tests check_a71f237d9f2d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
