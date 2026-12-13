import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第十九条（节选）　养犬登记证、智能犬牌损毁或者遗失的，养犬人应当到原登记机构申请补办。
条件与规范方向核对
-/
def check_8c3326efec32_19 : Rule :=
  ⟨"养犬登记证、智能犬牌损毁或者遗失", .condition, "养犬人", .duty, "到原登记机构申请补办"⟩
theorem rule_8c3326efec32_19 (e : Evidence) :
    (review check_8c3326efec32_19 e = .missing ∨ review check_8c3326efec32_19 e = .prohibited) ↔
    conflict check_8c3326efec32_19 e := conflict_iff check_8c3326efec32_19 e
example : tests check_8c3326efec32_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
