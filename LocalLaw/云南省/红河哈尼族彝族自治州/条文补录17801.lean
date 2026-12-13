import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第八条（节选）　任何组织或者个人发现不利于留守儿童身心健康或者侵犯留守儿童合法权益的情形，有权劝阻、制止或者向公安、民政、教育体育等有关部门检举控告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_641f3b59ba48_8 : Rule :=
  ⟨"任何组织或者个人发现不利于留守儿童身心健康或者侵犯留守儿童合法权益的情形，", "本分句依上下文确定的适用主体", "", "劝阻、制止或者向公安、民政、教育体育等有关部门检举控告", .right⟩
theorem rule_641f3b59ba48_8 (e : Evidence) :
    review check_641f3b59ba48_8 e = outcome check_641f3b59ba48_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_8.context = .yes ∧ e.party check_641f3b59ba48_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_8.action = .yes ∧ qualification check_641f3b59ba48_8 e = .yes :=
  review_iff check_641f3b59ba48_8 e
example : tests check_641f3b59ba48_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
