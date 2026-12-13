import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十三条（节选）　国民经济和社会发展规划纲要、计划的调整方案应当在常务委员会举行全体会议审查的三十日前，交经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_f38deb8c9401_23 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划的调整方案", "国民经济和社会发展规划纲要、计划的调整方案", "", "在常务委员会举行全体会议审查的三十日前，交经济委员会进行初步审查", .duty⟩
theorem rule_f38deb8c9401_23 (e : Evidence) :
    review check_f38deb8c9401_23 e = outcome check_f38deb8c9401_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f38deb8c9401_23.context = .yes ∧ e.party check_f38deb8c9401_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f38deb8c9401_23.action = .yes ∧ qualification check_f38deb8c9401_23 e = .yes :=
  review_iff check_f38deb8c9401_23 e
example : tests check_f38deb8c9401_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第九条（节选）　任何单位和个人对违反河道管理法律法规的行为可以进行举报。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_01dab53e3469_9 : Rule :=
  ⟨"任何单位和个人对违反河道管理法律法规的行为", "任何单位和个人对违反河道管理法律法规的行为", "", "进行举报", .choice⟩
theorem rule_01dab53e3469_9 (e : Evidence) :
    review check_01dab53e3469_9 e = outcome check_01dab53e3469_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dab53e3469_9.context = .yes ∧ e.party check_01dab53e3469_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dab53e3469_9.action = .yes ∧ qualification check_01dab53e3469_9 e = .yes :=
  review_iff check_01dab53e3469_9 e
example : tests check_01dab53e3469_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
