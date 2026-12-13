import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第四十一条（节选）　毗邻历史建筑的新建、改建、扩建建（构）筑物，应当实行下列高度和距离控制，保证历史建筑的合理空间。
分句前提与独立义务核查
-/
def check_7677cf8e5ebb_41 : Rule :=
  ⟨"毗邻历史建筑的新建、改建、扩建建（构）筑物，", "本分句依上下文确定的适用主体", "", "实行下列高度和距离控制", .duty⟩
theorem rule_7677cf8e5ebb_41 (e : Evidence) :
    review check_7677cf8e5ebb_41 e = outcome check_7677cf8e5ebb_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_7677cf8e5ebb_41.context = .yes ∧ e.party check_7677cf8e5ebb_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7677cf8e5ebb_41.action = .yes ∧ qualification check_7677cf8e5ebb_41 e = .yes :=
  review_iff check_7677cf8e5ebb_41 e
example : tests check_7677cf8e5ebb_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
