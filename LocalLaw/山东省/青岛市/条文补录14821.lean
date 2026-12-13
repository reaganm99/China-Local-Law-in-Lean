import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第五条（节选）　居民不得饲养烈性犬。
适用语境与禁止行为
-/
def check_6c7afb5ef876_5 : Rule :=
  ⟨"居民", "居民", "", "饲养烈性犬", .ban⟩
theorem rule_6c7afb5ef876_5 (e : Evidence) :
    review check_6c7afb5ef876_5 e = outcome check_6c7afb5ef876_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c7afb5ef876_5.context = .yes ∧ e.party check_6c7afb5ef876_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c7afb5ef876_5.action = .yes ∧ qualification check_6c7afb5ef876_5 e = .yes :=
  review_iff check_6c7afb5ef876_5 e
example : tests check_6c7afb5ef876_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三条（节选）　轨道交通应当遵循统一规划、优先发展、安全便捷、规范服务的原则。
适用语境与履行义务
-/
def check_b80a31a8a63a_3 : Rule :=
  ⟨"轨道交通", "轨道交通", "", "遵循统一规划、优先发展、安全便捷、规范服务的原则", .duty⟩
theorem rule_b80a31a8a63a_3 (e : Evidence) :
    review check_b80a31a8a63a_3 e = outcome check_b80a31a8a63a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b80a31a8a63a_3.context = .yes ∧ e.party check_b80a31a8a63a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b80a31a8a63a_3.action = .yes ∧ qualification check_b80a31a8a63a_3 e = .yes :=
  review_iff check_b80a31a8a63a_3 e
example : tests check_b80a31a8a63a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十八条（节选）　轨道交通单位工程完工后，轨道交通经营单位应当组织单位工程验收。
适用语境与履行义务
-/
def check_b80a31a8a63a_18 : Rule :=
  ⟨"轨道交通单位工程完工后", "轨道交通经营单位", "", "组织单位工程验收", .duty⟩
theorem rule_b80a31a8a63a_18 (e : Evidence) :
    review check_b80a31a8a63a_18 e = outcome check_b80a31a8a63a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b80a31a8a63a_18.context = .yes ∧ e.party check_b80a31a8a63a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b80a31a8a63a_18.action = .yes ∧ qualification check_b80a31a8a63a_18 e = .yes :=
  review_iff check_b80a31a8a63a_18 e
example : tests check_b80a31a8a63a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第四十九条（节选）　待查清原因、消除妨碍后，在确保运营安全的情况下，轨道交通经营单位应当及时恢复正常运行。
限定方式与履行义务
-/
def check_b80a31a8a63a_49 : Rule :=
  ⟨"待查清原因、消除妨碍后，在确保运营安全的情况下", "轨道交通经营单位", "及时", "恢复正常运行", .duty⟩
theorem rule_b80a31a8a63a_49 (e : Evidence) :
    review check_b80a31a8a63a_49 e = outcome check_b80a31a8a63a_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_b80a31a8a63a_49.context = .yes ∧ e.party check_b80a31a8a63a_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b80a31a8a63a_49.action = .yes ∧ qualification check_b80a31a8a63a_49 e = .yes :=
  review_iff check_b80a31a8a63a_49 e
example : tests check_b80a31a8a63a_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
