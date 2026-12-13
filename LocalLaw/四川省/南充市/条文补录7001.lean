import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第五十八条（节选）　单独表决的条款未获常务委员会全体组成人员过半数通过的，该法规草案表决稿应当暂不付表决，交法制委员会和有关的专门委员会进一步审议。
条件与规范方向核对
-/
def check_d463517bf8b4_58 : Rule :=
  ⟨"单独表决的条款未获常务委员会全体组成人员过半数通过", .condition, "该法规草案表决稿", .duty, "暂不付表决，交法制委员会和有关的专门委员会进一步审议"⟩
theorem rule_d463517bf8b4_58 (e : Evidence) :
    (review check_d463517bf8b4_58 e = .missing ∨ review check_d463517bf8b4_58 e = .prohibited) ↔
    conflict check_d463517bf8b4_58 e := conflict_iff check_d463517bf8b4_58 e
example : tests check_d463517bf8b4_58 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
