import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十七条（节选）　禁止违反法定权限、条件和程序，超范围、超数额、超时限对市场主体财产和经营者个人财产实施查封、扣押、冻结等强制措施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5e52353b555_37 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反法定权限、条件和程序，超范围、超数额、超时限对市场主体财产和经营者个人财产实施查封、扣押、冻结等强制措施", .ban⟩
theorem rule_f5e52353b555_37 (e : Evidence) :
    review check_f5e52353b555_37 e = outcome check_f5e52353b555_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5e52353b555_37.context = .yes ∧ e.party check_f5e52353b555_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5e52353b555_37.action = .yes ∧ qualification check_f5e52353b555_37 e = .yes :=
  review_iff check_f5e52353b555_37 e
example : tests check_f5e52353b555_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
