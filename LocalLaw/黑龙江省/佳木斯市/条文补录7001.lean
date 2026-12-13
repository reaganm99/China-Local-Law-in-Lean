import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文节选
第十五条（节选）　违反本条例规定，造成湿地生态环境损害的，国家规定的机关或者法律规定的组织有权依法要求违法行为人承担修复责任、赔偿损失和有关费用。
条件与规范方向核对
-/
def check_238ce48a37bd_15 : Rule :=
  ⟨"违反本条例规定，造成湿地生态环境损害", .condition, "国家规定的机关或者法律规定的组织", .right, "依法要求违法行为人承担修复责任、赔偿损失和有关费用"⟩
theorem rule_238ce48a37bd_15 (e : Evidence) :
    (review check_238ce48a37bd_15 e = .missing ∨ review check_238ce48a37bd_15 e = .prohibited) ↔
    conflict check_238ce48a37bd_15 e := conflict_iff check_238ce48a37bd_15 e
example : tests check_238ce48a37bd_15 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
