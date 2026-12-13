import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第三十二条（节选）　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作向政府工作部门提出意见和建议，对违反本条例规定的不文明行为予以投诉、举报。
适用语境与行使权利
-/
def check_d817394c7037_32 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "通过电话、信函、电子邮件等方式对文明行为促进工作向政府工作部门提出意见和建议，对违反本条例规定的不文明行为予以投诉、举报", .right⟩
theorem rule_d817394c7037_32 (e : Evidence) :
    review check_d817394c7037_32 e = outcome check_d817394c7037_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d817394c7037_32.context = .yes ∧ e.party check_d817394c7037_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d817394c7037_32.action = .yes ∧ qualification check_d817394c7037_32 e = .yes :=
  review_iff check_d817394c7037_32 e
example : tests check_d817394c7037_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
