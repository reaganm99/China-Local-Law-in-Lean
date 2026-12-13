import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十一条（节选）　公民应当文明出行，遵守下列规定：（一）乘坐公共交通工具文明等候，有序上下，不干扰驾驶员安全驾驶，不抢占座位，主动为老、幼、病、残、孕及携带婴儿的乘客让座，不在公交车内饮食、嬉戏、打闹；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_67eb48eeb82e_11 : Rule :=
  ⟨"公民应当文明出行，遵守下列规定", .duty, ["乘坐公共交通工具文明等候，有序上下，不干扰驾驶员安全驾驶，不抢占座位，主动为老、幼、病、残、孕及携带婴儿的乘客让座，不在公交车内饮食、嬉戏、打闹"]⟩
theorem rule_67eb48eeb82e_11 (e : Evidence) :
    review check_67eb48eeb82e_11 1 e = positive check_67eb48eeb82e_11.mode ↔
    e.scope check_67eb48eeb82e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67eb48eeb82e_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_67eb48eeb82e_11 1 e
set_option maxRecDepth 4096 in
example : tests check_67eb48eeb82e_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_67eb48eeb82e_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
