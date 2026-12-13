import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十一条（节选）　森林草原防灭火指挥机构，林业和草原、应急管理行政主管部门，国有林场、国有牧场和国有林保护机构，应当配备防灭火专用车辆和专用应急通讯设备。
同一主体整组行为的履行义务
-/
def check_16a9b8ecc40f_41 : Rule :=
  ⟨"森林草原防灭火指挥机构，林业和草原、应急管理行政主管部门", "国有林场、国有牧场和国有林保护机构", "", "配备防灭火专用车辆和专用应急通讯设备", .duty⟩
theorem rule_16a9b8ecc40f_41 (e : Evidence) :
    review check_16a9b8ecc40f_41 e = outcome check_16a9b8ecc40f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_41.context = .yes ∧ e.party check_16a9b8ecc40f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_41.action = .yes ∧ qualification check_16a9b8ecc40f_41 e = .yes :=
  review_iff check_16a9b8ecc40f_41 e
example : tests check_16a9b8ecc40f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
