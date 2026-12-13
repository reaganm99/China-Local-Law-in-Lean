import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第二十三条（节选）　化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当将废物存放在专门场所，采取防水、防渗漏、防流失的措施，并建设地下水水质监测井进行监测，防止污染信江饮用水水质。
同一主体整组行为的履行义务
-/
def check_b61346a612a5_23 : Rule :=
  ⟨"本条适用范围与共同条件", "化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位", "", "将废物存放在专门场所，采取防水、防渗漏、防流失的措施，并建设地下水水质监测井进行监测，防止污染信江饮用水水质", .duty⟩
theorem rule_b61346a612a5_23 (e : Evidence) :
    review check_b61346a612a5_23 e = outcome check_b61346a612a5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b61346a612a5_23.context = .yes ∧ e.party check_b61346a612a5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b61346a612a5_23.action = .yes ∧ qualification check_b61346a612a5_23 e = .yes :=
  review_iff check_b61346a612a5_23 e
example : tests check_b61346a612a5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
