import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十九条（节选）　违反国家规定造成漳河流域生态环境损害的，国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿相关损失和费用。
条件与规范方向核对
-/
def check_c4f8107887d8_49 : Rule :=
  ⟨"违反国家规定造成漳河流域生态环境损害", .condition, "国家规定的机关或者法律规定的组织", .right, "请求侵权人承担修复责任、赔偿相关损失和费用"⟩
theorem rule_c4f8107887d8_49 (e : Evidence) :
    (review check_c4f8107887d8_49 e = .missing ∨ review check_c4f8107887d8_49 e = .prohibited) ↔
    conflict check_c4f8107887d8_49 e := conflict_iff check_c4f8107887d8_49 e
example : tests check_c4f8107887d8_49 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
