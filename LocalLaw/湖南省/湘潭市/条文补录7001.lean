import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第四条（节选）　中等职业学校、特殊教育学校、专门学校成立校园膳食监督家长委员会确有困难的，应当成立由家长、教师、学生、学校管理人员组成的校园膳食监督委员会，享有校园膳食监督家长委员会相同权利。
条件与规范方向核对
-/
def check_c987b08b0e09_4 : Rule :=
  ⟨"中等职业学校、特殊教育学校、专门学校成立校园膳食监督家长委员会确有困难", .condition, "", .duty, "成立由家长、教师、学生、学校管理人员组成的校园膳食监督委员会，享有校园膳食监督家长委员会相同权利"⟩
theorem rule_c987b08b0e09_4 (e : Evidence) :
    (review check_c987b08b0e09_4 e = .missing ∨ review check_c987b08b0e09_4 e = .prohibited) ↔
    conflict check_c987b08b0e09_4 e := conflict_iff check_c987b08b0e09_4 e
example : tests check_c987b08b0e09_4 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
