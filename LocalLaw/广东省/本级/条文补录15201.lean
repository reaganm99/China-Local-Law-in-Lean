import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十八条（节选）　国民经济和社会发展规划纲要、计划的调整方案应当在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_b244498400a5_28 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划的调整方案", "国民经济和社会发展规划纲要、计划的调整方案", "", "在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_b244498400a5_28 (e : Evidence) :
    review check_b244498400a5_28 e = outcome check_b244498400a5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b244498400a5_28.context = .yes ∧ e.party check_b244498400a5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b244498400a5_28.action = .yes ∧ qualification check_b244498400a5_28 e = .yes :=
  review_iff check_b244498400a5_28 e
example : tests check_b244498400a5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持安全发展，坚持安全第一、预防为主、综合治理的方针，强化和落实生产经营单位的主体责任，建立生产经营单位负责、职工参与、政府监管、行业自律和社会监督的机制。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_030df7071791_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持安全发展，坚持安全第一、预防为主、综合治理的方针，强化和落实生产经营单位的主体责任，建立生产经营单位负责、职工参与、政府监管、行业自律和社会监督的机制", .duty⟩
theorem rule_030df7071791_3 (e : Evidence) :
    review check_030df7071791_3 e = outcome check_030df7071791_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_030df7071791_3.context = .yes ∧ e.party check_030df7071791_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_030df7071791_3.action = .yes ∧ qualification check_030df7071791_3 e = .yes :=
  review_iff check_030df7071791_3 e
example : tests check_030df7071791_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
