import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十条（节选）　对不具备通邮条件的，邮政企业应当将邮件投递到用户指定的代收点或者信报箱。
条件与规范方向核对
-/
def check_e6384622f691_20 : Rule :=
  ⟨"对不具备通邮条件", .condition, "邮政企业", .duty, "将邮件投递到用户指定的代收点或者信报箱"⟩
theorem rule_e6384622f691_20 (e : Evidence) :
    (review check_e6384622f691_20 e = .missing ∨ review check_e6384622f691_20 e = .prohibited) ↔
    conflict check_e6384622f691_20 e := conflict_iff check_e6384622f691_20 e
example : tests check_e6384622f691_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十六条（节选）　由此给用户造成损失的，应当承担相应的赔偿责任。
条件与规范方向核对
-/
def check_e6384622f691_36 : Rule :=
  ⟨"由此给用户造成损失", .condition, "", .duty, "承担相应的赔偿责任"⟩
theorem rule_e6384622f691_36 (e : Evidence) :
    (review check_e6384622f691_36 e = .missing ∨ review check_e6384622f691_36 e = .prohibited) ↔
    conflict check_e6384622f691_36 e := conflict_iff check_e6384622f691_36 e
example : tests check_e6384622f691_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
