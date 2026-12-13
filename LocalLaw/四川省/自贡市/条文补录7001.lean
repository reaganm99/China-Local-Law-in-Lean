import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第三十九条（节选）　常务委员会分组会议审议或者联组会议审议地方性法规案时，提案人应当派员听取意见，回答询问。
事项发生阶段核对
-/
def check_ae10cae5e257_39 : Rule :=
  ⟨"常务委员会分组会议审议或者联组会议审议地方性法规案", .during, "提案人", .duty, "派员听取意见，回答询问"⟩
theorem rule_ae10cae5e257_39 (e : Evidence) :
    (review check_ae10cae5e257_39 e = .missing ∨ review check_ae10cae5e257_39 e = .prohibited) ↔
    conflict check_ae10cae5e257_39 e := conflict_iff check_ae10cae5e257_39 e
example : tests check_ae10cae5e257_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
