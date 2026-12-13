import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第三十条（节选）　起草的地方性法规草案涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，提案人在提请审议前应当做好协调工作。
条件与规范方向核对
-/
def check_6afa2c987780_30 : Rule :=
  ⟨"起草的地方性法规草案涉及两个以上部门行政管理权限或者其他重大问题有分歧意见", .condition, "提案人在提请审议前", .duty, "做好协调工作"⟩
theorem rule_6afa2c987780_30 (e : Evidence) :
    (review check_6afa2c987780_30 e = .missing ∨ review check_6afa2c987780_30 e = .prohibited) ↔
    conflict check_6afa2c987780_30 e := conflict_iff check_6afa2c987780_30 e
example : tests check_6afa2c987780_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
