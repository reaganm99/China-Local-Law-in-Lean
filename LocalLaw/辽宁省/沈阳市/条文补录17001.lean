import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十三条（节选）　市和区、县（市）人民政府及其有关部门应当根据保护饮用水水源的实际需要，在穿越饮用水水源保护区及其相邻的公路、航道、铁路、输油及输气管道上，采取必要的安全防护措施，防止运输危险化学物品的车辆、船舶和管道发生事故污染饮用水水体。
同一主体整组行为的履行义务
-/
def check_f52b376657da_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区、县（市）人民政府及其有关部门", "", "根据保护饮用水水源的实际需要，在穿越饮用水水源保护区及其相邻的公路、航道、铁路、输油及输气管道上，采取必要的安全防护措施，防止运输危险化学物品的车辆、船舶和管道发生事故污染饮用水水体", .duty⟩
theorem rule_f52b376657da_23 (e : Evidence) :
    review check_f52b376657da_23 e = outcome check_f52b376657da_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52b376657da_23.context = .yes ∧ e.party check_f52b376657da_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52b376657da_23.action = .yes ∧ qualification check_f52b376657da_23 e = .yes :=
  review_iff check_f52b376657da_23 e
example : tests check_f52b376657da_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
