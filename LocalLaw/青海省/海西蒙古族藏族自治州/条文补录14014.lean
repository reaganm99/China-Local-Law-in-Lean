import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十六条（节选）　因紧急抢险、抢修等原因，未能事先办理道路挖掘审批手续的，应当在挖掘道路二十四小时内补办审批手续。
条件与规范方向核对
-/
def check_0a398d4df8c8_26 : Rule :=
  ⟨"因紧急抢险、抢修等原因，未能事先办理道路挖掘审批手续", .condition, "", .duty, "在挖掘道路二十四小时内补办审批手续"⟩
theorem rule_0a398d4df8c8_26 (e : Evidence) :
    (review check_0a398d4df8c8_26 e = .missing ∨ review check_0a398d4df8c8_26 e = .prohibited) ↔
    conflict check_0a398d4df8c8_26 e := conflict_iff check_0a398d4df8c8_26 e
example : tests check_0a398d4df8c8_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
