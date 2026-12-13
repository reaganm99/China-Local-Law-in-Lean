import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第二十五条（节选）　单位饲养的犬只和一般管理区内个人饲养的烈性犬应当圈养或者拴养。
适用语境与履行义务
-/
def check_16c8fa65eeb1_25 : Rule :=
  ⟨"单位饲养的犬只和一般管理区内个人饲养的烈性犬", "单位饲养的犬只和一般管理区内个人饲养的烈性犬", "", "圈养或者拴养", .duty⟩
theorem rule_16c8fa65eeb1_25 (e : Evidence) :
    review check_16c8fa65eeb1_25 e = outcome check_16c8fa65eeb1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c8fa65eeb1_25.context = .yes ∧ e.party check_16c8fa65eeb1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c8fa65eeb1_25.action = .yes ∧ qualification check_16c8fa65eeb1_25 e = .yes :=
  review_iff check_16c8fa65eeb1_25 e
example : tests check_16c8fa65eeb1_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第二十一条（节选）　学龄前儿童应当在成年人陪同下乘用电梯。
适用语境与履行义务
-/
def check_27f5de6fba15_21 : Rule :=
  ⟨"学龄前儿童", "学龄前儿童", "", "在成年人陪同下乘用电梯", .duty⟩
theorem rule_27f5de6fba15_21 (e : Evidence) :
    review check_27f5de6fba15_21 e = outcome check_27f5de6fba15_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_27f5de6fba15_21.context = .yes ∧ e.party check_27f5de6fba15_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27f5de6fba15_21.action = .yes ∧ qualification check_27f5de6fba15_21 e = .yes :=
  review_iff check_27f5de6fba15_21 e
example : tests check_27f5de6fba15_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
