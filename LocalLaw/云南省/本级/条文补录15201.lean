import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十四条（节选）　国民经济和社会发展规划纲要、计划的调整方案应当在常务委员会举行全体会议审查的45日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_3160e2171dd0_24 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划的调整方案", "国民经济和社会发展规划纲要、计划的调整方案", "", "在常务委员会举行全体会议审查的45日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_3160e2171dd0_24 (e : Evidence) :
    review check_3160e2171dd0_24 e = outcome check_3160e2171dd0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3160e2171dd0_24.context = .yes ∧ e.party check_3160e2171dd0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3160e2171dd0_24.action = .yes ∧ qualification check_3160e2171dd0_24 e = .yes :=
  review_iff check_3160e2171dd0_24 e
example : tests check_3160e2171dd0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十条（节选）　不符合基本条件的议案，大会秘书处和代表工作机构可以建议提案人进行修改、完善，或者改作代表建议、批评和意见提出。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_b8a7c30951b7_40 : Rule :=
  ⟨"不符合基本条件的议案", "大会秘书处和代表工作机构", "", "建议提案人进行修改、完善，或者改作代表建议、批评和意见提出", .choice⟩
theorem rule_b8a7c30951b7_40 (e : Evidence) :
    review check_b8a7c30951b7_40 e = outcome check_b8a7c30951b7_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8a7c30951b7_40.context = .yes ∧ e.party check_b8a7c30951b7_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8a7c30951b7_40.action = .yes ∧ qualification check_b8a7c30951b7_40 e = .yes :=
  review_iff check_b8a7c30951b7_40 e
example : tests check_b8a7c30951b7_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第二十七条（节选）　民族自治地方参照有关规定可以在农村和乡镇企业中开展职称评定工作。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_7a5747c9611a_27 : Rule :=
  ⟨"民族自治地方参照有关规定", "民族自治地方参照有关规定", "", "在农村和乡镇企业中开展职称评定工作", .choice⟩
theorem rule_7a5747c9611a_27 (e : Evidence) :
    review check_7a5747c9611a_27 e = outcome check_7a5747c9611a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a5747c9611a_27.context = .yes ∧ e.party check_7a5747c9611a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a5747c9611a_27.action = .yes ∧ qualification check_7a5747c9611a_27 e = .yes :=
  review_iff check_7a5747c9611a_27 e
example : tests check_7a5747c9611a_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
