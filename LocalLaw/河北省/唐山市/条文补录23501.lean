import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第八条（节选）　（三）违法排放污染物造成或者可能造成严重污染的，可以对排放污染物的设施设备依法实施查封、扣押。
同一事项的主体范围与选择办理
-/
def check_f9474c35c808_8 : Rule :=
  ⟨"（三）违法排放污染物造成或者可能造成严重污染的", "依原条核实的行为主体或事项", "", "对排放污染物的设施设备依法实施查封、扣押", .choice⟩
theorem rule_f9474c35c808_8 (e : Evidence) :
    review check_f9474c35c808_8 e = outcome check_f9474c35c808_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9474c35c808_8.context = .yes ∧ e.party check_f9474c35c808_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9474c35c808_8.action = .yes ∧ qualification check_f9474c35c808_8 e = .yes :=
  review_iff check_f9474c35c808_8 e
example : tests check_f9474c35c808_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第十四条（节选）　清东陵陵区内的国有土地使用权、集体土地所有权，由有批准权的人民政府依法确认。
同一事项的主体范围与行使权利
-/
def check_6b15441ca0f6_14 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "清东陵陵区内的国有土地使用权、集体土地所", "", "，由有批准权的人民政府依法确认", .right⟩
theorem rule_6b15441ca0f6_14 (e : Evidence) :
    review check_6b15441ca0f6_14 e = outcome check_6b15441ca0f6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b15441ca0f6_14.context = .yes ∧ e.party check_6b15441ca0f6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b15441ca0f6_14.action = .yes ∧ qualification check_6b15441ca0f6_14 e = .yes :=
  review_iff check_6b15441ca0f6_14 e
example : tests check_6b15441ca0f6_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
