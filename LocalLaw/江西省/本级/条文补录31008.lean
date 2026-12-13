import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十一条（节选）　前款规定的防洪工程和其他水工程、水电站未取得有关水行政主管部门签署的符合防洪规划要求的规划同意书的，建设单位不得开工建设。
整句前提与禁止行为
-/
def check_b5d1a5ca8b9e_11 : Rule :=
  ⟨"前款规定的防洪工程和其他水工程、水电站未取得有关水行政主管部门签署的符合防洪规划要求的规划同意书的", "建设单位", "", "开工建设", .ban⟩
theorem rule_b5d1a5ca8b9e_11 (e : Evidence) :
    review check_b5d1a5ca8b9e_11 e = outcome check_b5d1a5ca8b9e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5d1a5ca8b9e_11.context = .yes ∧ e.party check_b5d1a5ca8b9e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5d1a5ca8b9e_11.action = .yes ∧ qualification check_b5d1a5ca8b9e_11 e = .yes :=
  review_iff check_b5d1a5ca8b9e_11 e
example : tests check_b5d1a5ca8b9e_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十八条（节选）　各级人民政府及其防汛指挥机构应当为参加抗洪抢险的部队提供后勤保障。
整句前提与履行义务
-/
def check_b5d1a5ca8b9e_38 : Rule :=
  ⟨"各级人民政府及其防汛指挥机构", "各级人民政府及其防汛指挥机构", "", "为参加抗洪抢险的部队提供后勤保障", .duty⟩
theorem rule_b5d1a5ca8b9e_38 (e : Evidence) :
    review check_b5d1a5ca8b9e_38 e = outcome check_b5d1a5ca8b9e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5d1a5ca8b9e_38.context = .yes ∧ e.party check_b5d1a5ca8b9e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5d1a5ca8b9e_38.action = .yes ∧ qualification check_b5d1a5ca8b9e_38 e = .yes :=
  review_iff check_b5d1a5ca8b9e_38 e
example : tests check_b5d1a5ca8b9e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
