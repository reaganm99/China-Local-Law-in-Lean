import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十二条（节选）　审计机关拟作出的审计决定有较大金额罚款的，应当告知被审计单位有听证权利。
条件与规范方向核对
-/
def check_b8b5bce993c6_42 : Rule :=
  ⟨"审计机关拟作出的审计决定有较大金额罚款", .condition, "", .duty, "告知被审计单位有听证权利"⟩
theorem rule_b8b5bce993c6_42 (e : Evidence) :
    (review check_b8b5bce993c6_42 e = .missing ∨ review check_b8b5bce993c6_42 e = .prohibited) ↔
    conflict check_b8b5bce993c6_42 e := conflict_iff check_b8b5bce993c6_42 e
example : tests check_b8b5bce993c6_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
