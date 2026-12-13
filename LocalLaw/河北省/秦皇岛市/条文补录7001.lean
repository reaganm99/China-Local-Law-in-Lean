import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第二十八条（节选）　有公共收益的，工作经费可以在收益中列支。
条件与规范方向核对
-/
def check_a896823fe225_28 : Rule :=
  ⟨"有公共收益", .condition, "工作经费", .option, "在收益中列支"⟩
theorem rule_a896823fe225_28 (e : Evidence) :
    (review check_a896823fe225_28 e = .missing ∨ review check_a896823fe225_28 e = .prohibited) ↔
    conflict check_a896823fe225_28 e := conflict_iff check_a896823fe225_28 e
example : tests check_a896823fe225_28 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
