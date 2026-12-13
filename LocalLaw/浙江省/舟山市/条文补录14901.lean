import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十七条（节选）　市、县(区)人民政府应当统筹推进居家养老服务与医疗卫生、康复护理的融合发展,建立健全老年健康服务体系,完善基层医疗卫生服务网络,为老年人提供多样化、多层次的医疗卫生和康复护理服务。
明示主体的整句履行义务
-/
def check_85b183fcd6e9_37 : Rule :=
  ⟨"市、县(区)人民政府", "市、县(区)人民政府", "", "统筹推进居家养老服务与医疗卫生、康复护理的融合发展,建立健全老年健康服务体系,完善基层医疗卫生服务网络,为老年人提供多样化、多层次的医疗卫生和康复护理服务", .duty⟩
theorem rule_85b183fcd6e9_37 (e : Evidence) :
    review check_85b183fcd6e9_37 e = outcome check_85b183fcd6e9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_85b183fcd6e9_37.context = .yes ∧ e.party check_85b183fcd6e9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85b183fcd6e9_37.action = .yes ∧ qualification check_85b183fcd6e9_37 e = .yes :=
  review_iff check_85b183fcd6e9_37 e
example : tests check_85b183fcd6e9_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
