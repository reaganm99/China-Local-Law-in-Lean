import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十九条（节选）　重点管理区禁止开办犬只养殖场；
同一事项的主体范围与禁止行为
-/
def check_6bfb76cfe082_39 : Rule :=
  ⟨"重点管理区", "依原条核实的行为主体或事项", "", "开办犬只养殖场", .ban⟩
theorem rule_6bfb76cfe082_39 (e : Evidence) :
    review check_6bfb76cfe082_39 e = outcome check_6bfb76cfe082_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_39.context = .yes ∧ e.party check_6bfb76cfe082_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_39.action = .yes ∧ qualification check_6bfb76cfe082_39 e = .yes :=
  review_iff check_6bfb76cfe082_39 e
example : tests check_6bfb76cfe082_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第七条（节选）　清西陵陵区内的国有土地使用权、集体土地所有权，由有批准权的人民政府依法确认。
同一事项的主体范围与行使权利
-/
def check_4166e0b9b397_7 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "清西陵陵区内的国有土地使用权、集体土地所", "", "，由有批准权的人民政府依法确认", .right⟩
theorem rule_4166e0b9b397_7 (e : Evidence) :
    review check_4166e0b9b397_7 e = outcome check_4166e0b9b397_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4166e0b9b397_7.context = .yes ∧ e.party check_4166e0b9b397_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4166e0b9b397_7.action = .yes ∧ qualification check_4166e0b9b397_7 e = .yes :=
  review_iff check_4166e0b9b397_7 e
example : tests check_4166e0b9b397_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
