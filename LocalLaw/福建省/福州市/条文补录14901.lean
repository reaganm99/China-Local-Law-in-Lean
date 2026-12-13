import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十八条（节选）　休闲船舶、靠泊休闲船舶的码头或者设施的所有人、经营人或者管理人应当制定应急预案，开展应急演练，采取措施保证乘客安全。
明示主体的整句履行义务
-/
def check_229fb5a4feb6_28 : Rule :=
  ⟨"休闲船舶、靠泊休闲船舶的码头或者设施的所有人、经营人或者管理人", "休闲船舶、靠泊休闲船舶的码头或者设施的所有人、经营人或者管理人", "", "制定应急预案，开展应急演练，采取措施保证乘客安全", .duty⟩
theorem rule_229fb5a4feb6_28 (e : Evidence) :
    review check_229fb5a4feb6_28 e = outcome check_229fb5a4feb6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_229fb5a4feb6_28.context = .yes ∧ e.party check_229fb5a4feb6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_229fb5a4feb6_28.action = .yes ∧ qualification check_229fb5a4feb6_28 e = .yes :=
  review_iff check_229fb5a4feb6_28 e
example : tests check_229fb5a4feb6_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当落实消防工作责任制，对本级人民政府有关部门履行消防安全职责的情况进行监督检查。
明示主体的整句履行义务
-/
def check_31bbeea1599a_42 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "落实消防工作责任制，对本级人民政府有关部门履行消防安全职责的情况进行监督检查", .duty⟩
theorem rule_31bbeea1599a_42 (e : Evidence) :
    review check_31bbeea1599a_42 e = outcome check_31bbeea1599a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bbeea1599a_42.context = .yes ∧ e.party check_31bbeea1599a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bbeea1599a_42.action = .yes ∧ qualification check_31bbeea1599a_42 e = .yes :=
  review_iff check_31bbeea1599a_42 e
example : tests check_31bbeea1599a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第三条（节选）　市、县(市)区人民政府应当组织有关部门开展爱国卫生运动和结核病预防知识以及防治措施的卫生健康教育。
明示主体的整句履行义务
-/
def check_e0c2c02e092c_3 : Rule :=
  ⟨"市、县(市)区人民政府", "市、县(市)区人民政府", "", "组织有关部门开展爱国卫生运动和结核病预防知识以及防治措施的卫生健康教育", .duty⟩
theorem rule_e0c2c02e092c_3 (e : Evidence) :
    review check_e0c2c02e092c_3 e = outcome check_e0c2c02e092c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0c2c02e092c_3.context = .yes ∧ e.party check_e0c2c02e092c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0c2c02e092c_3.action = .yes ∧ qualification check_e0c2c02e092c_3 e = .yes :=
  review_iff check_e0c2c02e092c_3 e
example : tests check_e0c2c02e092c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
