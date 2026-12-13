import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十三条（节选）　国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_b7c33371cae0_23 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案", "国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案", "", "在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_b7c33371cae0_23 (e : Evidence) :
    review check_b7c33371cae0_23 e = outcome check_b7c33371cae0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7c33371cae0_23.context = .yes ∧ e.party check_b7c33371cae0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7c33371cae0_23.action = .yes ∧ qualification check_b7c33371cae0_23 e = .yes :=
  review_iff check_b7c33371cae0_23 e
example : tests check_b7c33371cae0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第三十条（节选）　对不能履行教师职责、丧失教师资格的教师，县（市、区）人民政府教育行政部门应当予以辞退。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_2a9cad52974b_30 : Rule :=
  ⟨"对不能履行教师职责、丧失教师资格的教师", "县（市、区）人民政府教育行政部门", "", "予以辞退", .duty⟩
theorem rule_2a9cad52974b_30 (e : Evidence) :
    review check_2a9cad52974b_30 e = outcome check_2a9cad52974b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a9cad52974b_30.context = .yes ∧ e.party check_2a9cad52974b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a9cad52974b_30.action = .yes ∧ qualification check_2a9cad52974b_30 e = .yes :=
  review_iff check_2a9cad52974b_30 e
example : tests check_2a9cad52974b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二十四条（节选）　符合法律、行政法规规定的农村集体经营性建设用地，土地所有权人可以通过出让、出租等方式，交由单位或者个人在一定年限内有偿使用。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_d2a70db78af1_24 : Rule :=
  ⟨"符合法律、行政法规规定的农村集体经营性建设用地", "土地所有权人", "", "通过出让、出租等方式，交由单位或者个人在一定年限内有偿使用", .choice⟩
theorem rule_d2a70db78af1_24 (e : Evidence) :
    review check_d2a70db78af1_24 e = outcome check_d2a70db78af1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2a70db78af1_24.context = .yes ∧ e.party check_d2a70db78af1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2a70db78af1_24.action = .yes ∧ qualification check_d2a70db78af1_24 e = .yes :=
  review_iff check_d2a70db78af1_24 e
example : tests check_d2a70db78af1_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
