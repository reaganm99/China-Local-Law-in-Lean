import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十条（节选）　房屋修缮资金，依据房屋所有权性质不同，分别进行筹措。
分句前提与独立行权核查
-/
def check_0b7d940cc60a_20 : Rule :=
  ⟨"房屋修缮资金，依据房屋所", "本分句依上下文确定的适用主体", "", "性质不同", .right⟩
theorem rule_0b7d940cc60a_20 (e : Evidence) :
    review check_0b7d940cc60a_20 e = outcome check_0b7d940cc60a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7d940cc60a_20.context = .yes ∧ e.party check_0b7d940cc60a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7d940cc60a_20.action = .yes ∧ qualification check_0b7d940cc60a_20 e = .yes :=
  review_iff check_0b7d940cc60a_20 e
example : tests check_0b7d940cc60a_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
