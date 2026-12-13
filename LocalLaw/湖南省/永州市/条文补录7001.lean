import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第十六条（节选）　内容涉及到有关主体之间职责界限不明确，或者意见分歧较大的，应当形成统一意见。
条件与规范方向核对
-/
def check_bb2df585d2b3_16 : Rule :=
  ⟨"内容涉及到有关主体之间职责界限不明确，或者意见分歧较大", .condition, "", .duty, "形成统一意见"⟩
theorem rule_bb2df585d2b3_16 (e : Evidence) :
    (review check_bb2df585d2b3_16 e = .missing ∨ review check_bb2df585d2b3_16 e = .prohibited) ↔
    conflict check_bb2df585d2b3_16 e := conflict_iff check_bb2df585d2b3_16 e
example : tests check_bb2df585d2b3_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
