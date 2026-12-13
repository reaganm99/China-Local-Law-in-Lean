import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十四条（节选）　承租人可以将承租的公有房屋与他人互换使用，不受产权和地域的限制。
同一主体整组行为的选择办理
-/
def check_412aa4014a8c_24 : Rule :=
  ⟨"本条适用范围与共同条件", "承租人", "", "将承租的公有房屋与他人互换使用，不受产权和地域的限制", .choice⟩
theorem rule_412aa4014a8c_24 (e : Evidence) :
    review check_412aa4014a8c_24 e = outcome check_412aa4014a8c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_412aa4014a8c_24.context = .yes ∧ e.party check_412aa4014a8c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_412aa4014a8c_24.action = .yes ∧ qualification check_412aa4014a8c_24 e = .yes :=
  review_iff check_412aa4014a8c_24 e
example : tests check_412aa4014a8c_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二十二条（节选）　民政部门应当协助有关单位，共同做好急救伤病员有无负担能力的鉴别工作。
同一主体整组行为的履行义务
-/
def check_1fed1a9eb02e_22 : Rule :=
  ⟨"本条适用范围与共同条件", "民政部门", "", "协助有关单位，共同做好急救伤病员有无负担能力的鉴别工作", .duty⟩
theorem rule_1fed1a9eb02e_22 (e : Evidence) :
    review check_1fed1a9eb02e_22 e = outcome check_1fed1a9eb02e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fed1a9eb02e_22.context = .yes ∧ e.party check_1fed1a9eb02e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fed1a9eb02e_22.action = .yes ∧ qualification check_1fed1a9eb02e_22 e = .yes :=
  review_iff check_1fed1a9eb02e_22 e
example : tests check_1fed1a9eb02e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
