import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十四条（节选）　起草的地方性法规草案涉及两个以上部门权限的，提案人在提请审议前应当做好协调工作。
条件与规范方向核对
-/
def check_11d725c005da_34 : Rule :=
  ⟨"起草的地方性法规草案涉及两个以上部门权限", .condition, "提案人在提请审议前", .duty, "做好协调工作"⟩
theorem rule_11d725c005da_34 (e : Evidence) :
    (review check_11d725c005da_34 e = .missing ∨ review check_11d725c005da_34 e = .prohibited) ↔
    conflict check_11d725c005da_34 e := conflict_iff check_11d725c005da_34 e
example : tests check_11d725c005da_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
