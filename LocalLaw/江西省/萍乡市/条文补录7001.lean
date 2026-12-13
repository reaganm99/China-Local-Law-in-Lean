import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第三十四条（节选）　常务委员会分组会议或者联组会议审议法规案时，提案人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_918c4982f5e0_34 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议法规案", .during, "提案人", .duty, "到会听取意见，回答询问"⟩
theorem rule_918c4982f5e0_34 (e : Evidence) :
    (review check_918c4982f5e0_34 e = .missing ∨ review check_918c4982f5e0_34 e = .prohibited) ↔
    conflict check_918c4982f5e0_34 e := conflict_iff check_918c4982f5e0_34 e
example : tests check_918c4982f5e0_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
