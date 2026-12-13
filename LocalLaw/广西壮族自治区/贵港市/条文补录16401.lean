import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第十三条（节选）　禁止在生态园内新建宾馆、招待所、别墅、度假村、培训中心、疗养院等与生态保护无关的建筑。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75bb43cd6416_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在生态园内新建宾馆、招待所、别墅、度假村、培训中心、疗养院等与生态保护无关的建筑", .ban⟩
theorem rule_75bb43cd6416_13 (e : Evidence) :
    review check_75bb43cd6416_13 e = outcome check_75bb43cd6416_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_75bb43cd6416_13.context = .yes ∧ e.party check_75bb43cd6416_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75bb43cd6416_13.action = .yes ∧ qualification check_75bb43cd6416_13 e = .yes :=
  review_iff check_75bb43cd6416_13 e
example : tests check_75bb43cd6416_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十一条（节选）　禁止偷挖、交易野生保护植物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9010004980d3_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "偷挖、交易野生保护植物", .ban⟩
theorem rule_9010004980d3_21 (e : Evidence) :
    review check_9010004980d3_21 e = outcome check_9010004980d3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9010004980d3_21.context = .yes ∧ e.party check_9010004980d3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9010004980d3_21.action = .yes ∧ qualification check_9010004980d3_21 e = .yes :=
  review_iff check_9010004980d3_21 e
example : tests check_9010004980d3_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
