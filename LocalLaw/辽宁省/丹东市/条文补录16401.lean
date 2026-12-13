import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第四十八条（节选）　造成共用供热设施损坏的，除责令赔偿损失外，可处赔偿费五倍的罚款，但最高不得超过二万元；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_428261599381_48 : Rule :=
  ⟨"造成共用供热设施损坏的，除责令赔偿损失外，可处赔偿费五倍的罚款，但最高", "本分句依上下文确定的适用主体", "", "超过二万元", .ban⟩
theorem rule_428261599381_48 (e : Evidence) :
    review check_428261599381_48 e = outcome check_428261599381_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_428261599381_48.context = .yes ∧ e.party check_428261599381_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428261599381_48.action = .yes ∧ qualification check_428261599381_48 e = .yes :=
  review_iff check_428261599381_48 e
example : tests check_428261599381_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十四条（节选）　单位、组织在同等条件下可以优先录用或者聘用道德模范、文明市民、见义勇为人员、优秀志愿者等先进人物。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2de90f02b8fc_24 : Rule :=
  ⟨"单位、组织在同等条件下", "本分句依上下文确定的适用主体", "", "优先录用或者聘用道德模范、文明市民、见义勇为人员、优秀志愿者等先进人物", .choice⟩
theorem rule_2de90f02b8fc_24 (e : Evidence) :
    review check_2de90f02b8fc_24 e = outcome check_2de90f02b8fc_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2de90f02b8fc_24.context = .yes ∧ e.party check_2de90f02b8fc_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2de90f02b8fc_24.action = .yes ∧ qualification check_2de90f02b8fc_24 e = .yes :=
  review_iff check_2de90f02b8fc_24 e
example : tests check_2de90f02b8fc_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
