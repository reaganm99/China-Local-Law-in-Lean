import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第二十六条（节选）　鼓励建立文明行为积分奖励制度，将公民受到表彰、参加慈善公益、志愿服务等文明行为进行积分奖励，并可以录入个人信用信息档案。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_25db63ff0069_26 : Rule :=
  ⟨"鼓励建立文明行为积分奖励制度，将公民受到表彰、参加慈善公益、志愿服务等文明行为进行积分奖励，并", "本分句依上下文确定的适用主体", "", "录入个人信用信息档案", .choice⟩
theorem rule_25db63ff0069_26 (e : Evidence) :
    review check_25db63ff0069_26 e = outcome check_25db63ff0069_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_25db63ff0069_26.context = .yes ∧ e.party check_25db63ff0069_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25db63ff0069_26.action = .yes ∧ qualification check_25db63ff0069_26 e = .yes :=
  review_iff check_25db63ff0069_26 e
example : tests check_25db63ff0069_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
