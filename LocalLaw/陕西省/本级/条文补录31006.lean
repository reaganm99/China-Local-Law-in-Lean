import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十一条（节选）　在紧急防汛期，防汛指挥机构根据防汛抗洪的需要，有权在其管辖范围内调用物资、设备、交通运输工具和人力，决定采取取土占地、砍伐林木、清除阻水障碍物和其他必要的紧急措施；
同一事项的主体范围与行使权利
-/
def check_0fe6b905fee2_31 : Rule :=
  ⟨"在紧急防汛期，防汛指挥机构根据防汛抗洪的需要", "依原条核实的行为主体或事项", "", "在其管辖范围内调用物资、设备、交通运输工具和人力，决定采取取土占地、砍伐林木、清除阻水障碍物和其他必要的紧急措施", .right⟩
theorem rule_0fe6b905fee2_31 (e : Evidence) :
    review check_0fe6b905fee2_31 e = outcome check_0fe6b905fee2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fe6b905fee2_31.context = .yes ∧ e.party check_0fe6b905fee2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fe6b905fee2_31.action = .yes ∧ qualification check_0fe6b905fee2_31 e = .yes :=
  review_iff check_0fe6b905fee2_31 e
example : tests check_0fe6b905fee2_31 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
