import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第三十三条（节选）　常务委员会分组会议或者联组会议审议法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_a74a7de74706_33 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_a74a7de74706_33 (e : Evidence) :
    (review check_a74a7de74706_33 e = .missing ∨ review check_a74a7de74706_33 e = .prohibited) ↔
    conflict check_a74a7de74706_33 e := conflict_iff check_a74a7de74706_33 e
example : tests check_a74a7de74706_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
