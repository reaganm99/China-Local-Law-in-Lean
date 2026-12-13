import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十七条（节选）　市、卫河流域县级司法机关应当与毗邻的同级司法机关协同，建立健全卫河保护工作的司法协作机制，共同预防和惩治破坏流域生态保护和灾害防治等各类违法犯罪活动。
适用语境与履行义务
-/
def check_856b8d6d6417_17 : Rule :=
  ⟨"市、卫河流域县级司法机关", "市、卫河流域县级司法机关", "", "与毗邻的同级司法机关协同，建立健全卫河保护工作的司法协作机制，共同预防和惩治破坏流域生态保护和灾害防治等各类违法犯罪活动", .duty⟩
theorem rule_856b8d6d6417_17 (e : Evidence) :
    review check_856b8d6d6417_17 e = outcome check_856b8d6d6417_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_856b8d6d6417_17.context = .yes ∧ e.party check_856b8d6d6417_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_856b8d6d6417_17.action = .yes ∧ qualification check_856b8d6d6417_17 e = .yes :=
  review_iff check_856b8d6d6417_17 e
example : tests check_856b8d6d6417_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
