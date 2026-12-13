import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第十八条（节选）　公安机关交通管理部门可以根据道路交通流量、停车供需状况等情况，在不影响行人、车辆安全通行的前提下，在城市道路范围内施划道路停车泊位，按照规定设置明显标识，标明停车时段等，并向社会公示。
明示主体的整句选择办理
-/
def check_7678dc79ca7b_18 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据道路交通流量、停车供需状况等情况，在不影响行人、车辆安全通行的前提下，在城市道路范围内施划道路停车泊位，按照规定设置明显标识，标明停车时段等，并向社会公示", .choice⟩
theorem rule_7678dc79ca7b_18 (e : Evidence) :
    review check_7678dc79ca7b_18 e = outcome check_7678dc79ca7b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7678dc79ca7b_18.context = .yes ∧ e.party check_7678dc79ca7b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7678dc79ca7b_18.action = .yes ∧ qualification check_7678dc79ca7b_18 e = .yes :=
  review_iff check_7678dc79ca7b_18 e
example : tests check_7678dc79ca7b_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
