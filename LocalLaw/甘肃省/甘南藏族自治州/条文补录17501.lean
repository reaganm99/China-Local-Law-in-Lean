import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十七条（节选）　在供热管网及其附属设施外缘安全范围内，任何单位和个人不得从事下列活动：（一）建造建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8b75c0677101_27 : Rule :=
  ⟨"在供热管网及其附属设施外缘安全范围内，任何单位和个人不得从事下列活动", .ban, ["建造建筑物、构筑物"]⟩
theorem rule_8b75c0677101_27 (e : Evidence) :
    review check_8b75c0677101_27 1 e = positive check_8b75c0677101_27.mode ↔
    e.scope check_8b75c0677101_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b75c0677101_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8b75c0677101_27 1 e
set_option maxRecDepth 4096 in
example : tests check_8b75c0677101_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8b75c0677101_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
