import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第三十四条（节选）　禁止在指定区域外，进行打陀螺、甩鞭等可能损坏公共设施、危害他人人身安全的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b51ae05c5074_34 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在指定区域外，进行打陀螺、甩鞭等可能损坏公共设施、危害他人人身安全的活动", .ban⟩
theorem rule_b51ae05c5074_34 (e : Evidence) :
    review check_b51ae05c5074_34 e = outcome check_b51ae05c5074_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b51ae05c5074_34.context = .yes ∧ e.party check_b51ae05c5074_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b51ae05c5074_34.action = .yes ∧ qualification check_b51ae05c5074_34 e = .yes :=
  review_iff check_b51ae05c5074_34 e
example : tests check_b51ae05c5074_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
