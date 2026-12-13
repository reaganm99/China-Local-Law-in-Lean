import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十条（节选）　樟江流域内县级人民政府应当加强饮用水水源保护，在饮用水水源保护区设置界碑、界桩、警示标志和必要的隔离设施。
明示主体的整句履行义务
-/
def check_8afa5423811a_30 : Rule :=
  ⟨"樟江流域内县级人民政府", "樟江流域内县级人民政府", "", "加强饮用水水源保护，在饮用水水源保护区设置界碑、界桩、警示标志和必要的隔离设施", .duty⟩
theorem rule_8afa5423811a_30 (e : Evidence) :
    review check_8afa5423811a_30 e = outcome check_8afa5423811a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8afa5423811a_30.context = .yes ∧ e.party check_8afa5423811a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8afa5423811a_30.action = .yes ∧ qualification check_8afa5423811a_30 e = .yes :=
  review_iff check_8afa5423811a_30 e
example : tests check_8afa5423811a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十二条（节选）　樟江流域内县级人民政府应当制定流域水污染事故应急预案。
明示主体的整句履行义务
-/
def check_8afa5423811a_32 : Rule :=
  ⟨"樟江流域内县级人民政府", "樟江流域内县级人民政府", "", "制定流域水污染事故应急预案", .duty⟩
theorem rule_8afa5423811a_32 (e : Evidence) :
    review check_8afa5423811a_32 e = outcome check_8afa5423811a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8afa5423811a_32.context = .yes ∧ e.party check_8afa5423811a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8afa5423811a_32.action = .yes ∧ qualification check_8afa5423811a_32 e = .yes :=
  review_iff check_8afa5423811a_32 e
example : tests check_8afa5423811a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
