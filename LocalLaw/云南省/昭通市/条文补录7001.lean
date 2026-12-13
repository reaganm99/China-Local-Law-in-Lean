import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第十五条（节选）　市人民政府拟提出的地方性法规案，涉及主管部门之间职责界限不明确，或者意见分歧较大的，市人民政府应当负责协调，形成统一意见或者作出决定后再依法提出地方性法规案。
条件与规范方向核对
-/
def check_c0867edde735_15 : Rule :=
  ⟨"市人民政府拟提出的地方性法规案，涉及主管部门之间职责界限不明确，或者意见分歧较大", .condition, "市人民政府", .duty, "负责协调，形成统一意见或者作出决定后再依法提出地方性法规案"⟩
theorem rule_c0867edde735_15 (e : Evidence) :
    (review check_c0867edde735_15 e = .missing ∨ review check_c0867edde735_15 e = .prohibited) ↔
    conflict check_c0867edde735_15 e := conflict_iff check_c0867edde735_15 e
example : tests check_c0867edde735_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
