import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十六条（节选）　中国人民解放军、警察部队和民兵在自治区执行防汛抗洪任务时，各级人民政府和防汛指挥机构应当为其提供便利条件，做好有关的后勤保障工作。
整句前提与履行义务
-/
def check_0f110ce352aa_36 : Rule :=
  ⟨"中国人民解放军、警察部队和民兵在自治区执行防汛抗洪任务时", "各级人民政府和防汛指挥机构", "", "为其提供便利条件，做好有关的后勤保障工作", .duty⟩
theorem rule_0f110ce352aa_36 (e : Evidence) :
    review check_0f110ce352aa_36 e = outcome check_0f110ce352aa_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f110ce352aa_36.context = .yes ∧ e.party check_0f110ce352aa_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f110ce352aa_36.action = .yes ∧ qualification check_0f110ce352aa_36 e = .yes :=
  review_iff check_0f110ce352aa_36 e
example : tests check_0f110ce352aa_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
