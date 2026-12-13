import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第十四条（节选）　未明确使用单位的住宅电梯不得投入使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4863eca0bb04_14 : Rule :=
  ⟨"未明确使用单位的住宅电梯", "本分句依上下文确定的适用主体", "", "投入使用", .ban⟩
theorem rule_4863eca0bb04_14 (e : Evidence) :
    review check_4863eca0bb04_14 e = outcome check_4863eca0bb04_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4863eca0bb04_14.context = .yes ∧ e.party check_4863eca0bb04_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4863eca0bb04_14.action = .yes ∧ qualification check_4863eca0bb04_14 e = .yes :=
  review_iff check_4863eca0bb04_14 e
example : tests check_4863eca0bb04_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第十五条（节选）　严禁从自然山林或者乡镇农村移植非生产绿地内胸径二十厘米以上的树木用于城市绿化建设。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_118ab32d3244_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "从自然山林或者乡镇农村移植非生产绿地内胸径二十厘米以上的树木用于城市绿化建设", .ban⟩
theorem rule_118ab32d3244_15 (e : Evidence) :
    review check_118ab32d3244_15 e = outcome check_118ab32d3244_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_118ab32d3244_15.context = .yes ∧ e.party check_118ab32d3244_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_118ab32d3244_15.action = .yes ∧ qualification check_118ab32d3244_15 e = .yes :=
  review_iff check_118ab32d3244_15 e
example : tests check_118ab32d3244_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
