import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第二条（节选）　妇女在政治的、经济的、文化的、社会的和家庭的生活等各方面享有同男子平等的权利。
明文权利的行使记录
-/
def check_59500a935225_2 : Rule :=
  ⟨"妇女在政治的、经济的、文化的、社会的和家庭的生活等各方面", "本分句依上下文确定的适用主体", "", "同男子平等", .right⟩
theorem rule_59500a935225_2 (e : Evidence) :
    review check_59500a935225_2 e = outcome check_59500a935225_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_59500a935225_2.context = .yes ∧ e.party check_59500a935225_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59500a935225_2.action = .yes ∧ qualification check_59500a935225_2 e = .yes :=
  review_iff check_59500a935225_2 e
example : tests check_59500a935225_2 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十八条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_a0a3e8b3a550_18 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_a0a3e8b3a550_18 (e : Evidence) :
    review check_a0a3e8b3a550_18 e = outcome check_a0a3e8b3a550_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0a3e8b3a550_18.context = .yes ∧ e.party check_a0a3e8b3a550_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0a3e8b3a550_18.action = .yes ∧ qualification check_a0a3e8b3a550_18 e = .yes :=
  review_iff check_a0a3e8b3a550_18 e
example : tests check_a0a3e8b3a550_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十二条（节选）　旅游者在购买旅游产品或者接受旅游服务时，享有人格尊严、民族风俗习惯和宗教信仰受尊重的权利，
明文权利的行使记录
-/
def check_eaf6eb99cbef_12 : Rule :=
  ⟨"旅游者在购买旅游产品或者接受旅游服务时，", "本分句依上下文确定的适用主体", "", "人格尊严、民族风俗习惯和宗教信仰受尊重", .right⟩
theorem rule_eaf6eb99cbef_12 (e : Evidence) :
    review check_eaf6eb99cbef_12 e = outcome check_eaf6eb99cbef_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_eaf6eb99cbef_12.context = .yes ∧ e.party check_eaf6eb99cbef_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eaf6eb99cbef_12.action = .yes ∧ qualification check_eaf6eb99cbef_12 e = .yes :=
  review_iff check_eaf6eb99cbef_12 e
example : tests check_eaf6eb99cbef_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十五条（节选）　旅游者享有获得有关旅游消费和旅游者权益保护方面的知识的权利。
明文权利的行使记录
-/
def check_eaf6eb99cbef_15 : Rule :=
  ⟨"旅游者", "本分句依上下文确定的适用主体", "", "获得有关旅游消费和旅游者权益保护方面的知识", .right⟩
theorem rule_eaf6eb99cbef_15 (e : Evidence) :
    review check_eaf6eb99cbef_15 e = outcome check_eaf6eb99cbef_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_eaf6eb99cbef_15.context = .yes ∧ e.party check_eaf6eb99cbef_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eaf6eb99cbef_15.action = .yes ∧ qualification check_eaf6eb99cbef_15 e = .yes :=
  review_iff check_eaf6eb99cbef_15 e
example : tests check_eaf6eb99cbef_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第九条（节选）　公民、法人和其他组织都有保护湿地资源的义务，
明文义务的履行记录
-/
def check_017f367cf7cb_9 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "保护湿地资源", .duty⟩
theorem rule_017f367cf7cb_9 (e : Evidence) :
    review check_017f367cf7cb_9 e = outcome check_017f367cf7cb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_017f367cf7cb_9.context = .yes ∧ e.party check_017f367cf7cb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_017f367cf7cb_9.action = .yes ∧ qualification check_017f367cf7cb_9 e = .yes :=
  review_iff check_017f367cf7cb_9 e
example : tests check_017f367cf7cb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
