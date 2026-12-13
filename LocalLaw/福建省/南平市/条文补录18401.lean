import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第六十条（节选）　有关专门委员会或者常务委员会有关工作机构可以对报送备案的规章进行主动审查，
首项明确行为的选择办理
-/
def check_650a97aa7304_60 : Rule :=
  ⟨"本条适用范围与共同条件", "有关专门委员会或者常务委员会有关工作机构", "", "对报送备案的规章进行主动审查", .choice⟩
theorem rule_650a97aa7304_60 (e : Evidence) :
    review check_650a97aa7304_60 e = outcome check_650a97aa7304_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_650a97aa7304_60.context = .yes ∧ e.party check_650a97aa7304_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_650a97aa7304_60.action = .yes ∧ qualification check_650a97aa7304_60 e = .yes :=
  review_iff check_650a97aa7304_60 e
example : tests check_650a97aa7304_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第十四条（节选）　保护管理责任人有权依法合理使用革命旧址，
首项明确行为的行使权利
-/
def check_d39b0398f916_14 : Rule :=
  ⟨"本条适用范围与共同条件", "保护管理责任人", "依法", "合理使用革命旧址", .right⟩
theorem rule_d39b0398f916_14 (e : Evidence) :
    review check_d39b0398f916_14 e = outcome check_d39b0398f916_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d39b0398f916_14.context = .yes ∧ e.party check_d39b0398f916_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d39b0398f916_14.action = .yes ∧ qualification check_d39b0398f916_14 e = .yes :=
  review_iff check_d39b0398f916_14 e
example : tests check_d39b0398f916_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

end LocalLaw.Supplement
