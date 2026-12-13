import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第二十七条（节选）　禁止在养老服务机构内建造威胁老年人安全的建筑物和构筑物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_05e5cb713eb2_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在养老服务机构内建造威胁老年人安全的建筑物和构筑物", .ban⟩
theorem rule_05e5cb713eb2_27 (e : Evidence) :
    review check_05e5cb713eb2_27 e = outcome check_05e5cb713eb2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_05e5cb713eb2_27.context = .yes ∧ e.party check_05e5cb713eb2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05e5cb713eb2_27.action = .yes ∧ qualification check_05e5cb713eb2_27 e = .yes :=
  review_iff check_05e5cb713eb2_27 e
example : tests check_05e5cb713eb2_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十四条（节选）　必要时，可以在集中式饮用水水源保护区外围划定一定的区域作为准保护区。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d30f74bd1776_14 : Rule :=
  ⟨"必要时，", "本分句依上下文确定的适用主体", "", "在集中式饮用水水源保护区外围划定一定的区域作为准保护区", .choice⟩
theorem rule_d30f74bd1776_14 (e : Evidence) :
    review check_d30f74bd1776_14 e = outcome check_d30f74bd1776_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30f74bd1776_14.context = .yes ∧ e.party check_d30f74bd1776_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30f74bd1776_14.action = .yes ∧ qualification check_d30f74bd1776_14 e = .yes :=
  review_iff check_d30f74bd1776_14 e
example : tests check_d30f74bd1776_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
