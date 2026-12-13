import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第十三条（节选）　禁止生产、销售未经国家机动车产品主管部门许可生产的摩托车、动力装置驱动（含电力驱动）的三轮车、四轮车。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_25e421d70eb8_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、销售未经国家机动车产品主管部门许可生产的摩托车、动力装置驱动（含电力驱动）的三轮车、四轮车", .ban⟩
theorem rule_25e421d70eb8_13 (e : Evidence) :
    review check_25e421d70eb8_13 e = outcome check_25e421d70eb8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_25e421d70eb8_13.context = .yes ∧ e.party check_25e421d70eb8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25e421d70eb8_13.action = .yes ∧ qualification check_25e421d70eb8_13 e = .yes :=
  review_iff check_25e421d70eb8_13 e
example : tests check_25e421d70eb8_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
