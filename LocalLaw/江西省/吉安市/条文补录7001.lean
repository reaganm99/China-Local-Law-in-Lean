import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第五十条（节选）　在水库水质保护区范围内进行旅游开发、水产养殖等开发利用活动，造成水库水环境污染和自然资源破坏的，开发利用者应当承担整治恢复责任。
条件与规范方向核对
-/
def check_63b72d68c5c6_50 : Rule :=
  ⟨"在水库水质保护区范围内进行旅游开发、水产养殖等开发利用活动，造成水库水环境污染和自然资源破坏", .condition, "开发利用者", .duty, "承担整治恢复责任"⟩
theorem rule_63b72d68c5c6_50 (e : Evidence) :
    (review check_63b72d68c5c6_50 e = .missing ∨ review check_63b72d68c5c6_50 e = .prohibited) ↔
    conflict check_63b72d68c5c6_50 e := conflict_iff check_63b72d68c5c6_50 e
example : tests check_63b72d68c5c6_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
