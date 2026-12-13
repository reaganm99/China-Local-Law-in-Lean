import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十九条（节选）　农村村民一户只能拥有一处宅基地，其宅基地的面积不得超过省规定的标准。
适用语境与禁止行为
-/
def check_410b59294965_29 : Rule :=
  ⟨"农村村民一户只能拥有一处宅基地", "其宅基地的面积", "", "超过省规定的标准", .ban⟩
theorem rule_410b59294965_29 (e : Evidence) :
    review check_410b59294965_29 e = outcome check_410b59294965_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_410b59294965_29.context = .yes ∧ e.party check_410b59294965_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_410b59294965_29.action = .yes ∧ qualification check_410b59294965_29 e = .yes :=
  review_iff check_410b59294965_29 e
example : tests check_410b59294965_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第五条（节选）　农村集体经济组织、村（居）民委员会、村民小组应当督促耕地使用者合理利用耕地，及时制止、举报非法占用、损害或者撂荒耕地等行为。
适用语境与履行义务
-/
def check_c8a1bde6f8be_5 : Rule :=
  ⟨"农村集体经济组织、村（居）民委员会、村民小组", "农村集体经济组织、村（居）民委员会、村民小组", "", "督促耕地使用者合理利用耕地，及时制止、举报非法占用、损害或者撂荒耕地等行为", .duty⟩
theorem rule_c8a1bde6f8be_5 (e : Evidence) :
    review check_c8a1bde6f8be_5 e = outcome check_c8a1bde6f8be_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8a1bde6f8be_5.context = .yes ∧ e.party check_c8a1bde6f8be_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8a1bde6f8be_5.action = .yes ∧ qualification check_c8a1bde6f8be_5 e = .yes :=
  review_iff check_c8a1bde6f8be_5 e
example : tests check_c8a1bde6f8be_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第七条（节选）　永久基本农田利用应当严格遵守国家法律、法规的相关规定。
适用语境与履行义务
-/
def check_c8a1bde6f8be_7 : Rule :=
  ⟨"永久基本农田利用", "永久基本农田利用", "", "严格遵守国家法律、法规的相关规定", .duty⟩
theorem rule_c8a1bde6f8be_7 (e : Evidence) :
    review check_c8a1bde6f8be_7 e = outcome check_c8a1bde6f8be_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8a1bde6f8be_7.context = .yes ∧ e.party check_c8a1bde6f8be_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8a1bde6f8be_7.action = .yes ∧ qualification check_c8a1bde6f8be_7 e = .yes :=
  review_iff check_c8a1bde6f8be_7 e
example : tests check_c8a1bde6f8be_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
