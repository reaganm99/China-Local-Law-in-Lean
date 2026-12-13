import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第十三条（节选）　市、旗县级人民政府和重点防控单位应当建立专职或者兼职应急救援队伍，开展救援技能培训，配备必要的应急救援器材、机械、设备和物资，提高应急救援能力。
同一主体整组行为的履行义务
-/
def check_aaaf00b61ab1_13 : Rule :=
  ⟨"本条适用范围与共同条件", "市、旗县级人民政府和重点防控单位", "", "建立专职或者兼职应急救援队伍，开展救援技能培训，配备必要的应急救援器材、机械、设备和物资，提高应急救援能力", .duty⟩
theorem rule_aaaf00b61ab1_13 (e : Evidence) :
    review check_aaaf00b61ab1_13 e = outcome check_aaaf00b61ab1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaaf00b61ab1_13.context = .yes ∧ e.party check_aaaf00b61ab1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaaf00b61ab1_13.action = .yes ∧ qualification check_aaaf00b61ab1_13 e = .yes :=
  review_iff check_aaaf00b61ab1_13 e
example : tests check_aaaf00b61ab1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
