import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三十八条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法工委可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事项发生阶段核对
-/
def check_dfa8fd5d6c45_38 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告", .before, "法工委", .option, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_dfa8fd5d6c45_38 (e : Evidence) :
    (review check_dfa8fd5d6c45_38 e = .missing ∨ review check_dfa8fd5d6c45_38 e = .prohibited) ↔
    conflict check_dfa8fd5d6c45_38 e := conflict_iff check_dfa8fd5d6c45_38 e
example : tests check_dfa8fd5d6c45_38 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .permitted, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
