import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十五条（节选）　禁止从事下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_39f63e2f1184_35 : Rule :=
  ⟨"禁止从事下列破坏湿地及其生态功能的行为", .ban, ["开（围）垦、排干自然湿地，永久性截断自然湿地水源"]⟩
theorem rule_39f63e2f1184_35 (e : Evidence) :
    review check_39f63e2f1184_35 1 e = positive check_39f63e2f1184_35.mode ↔
    e.scope check_39f63e2f1184_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39f63e2f1184_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_39f63e2f1184_35 1 e
set_option maxRecDepth 4096 in
example : tests check_39f63e2f1184_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_39f63e2f1184_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第八条（节选）　本市科学技术进步的重点发展领域为：（一）电子与信息技术；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_22c06a0b0122_8 : Rule :=
  ⟨"本市科学技术进步的重点发展领域为", .includeItem, ["电子与信息技术"]⟩
theorem rule_22c06a0b0122_8 (e : Evidence) :
    review check_22c06a0b0122_8 1 e = positive check_22c06a0b0122_8.mode ↔
    e.scope check_22c06a0b0122_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_22c06a0b0122_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_22c06a0b0122_8 1 e
set_option maxRecDepth 4096 in
example : tests check_22c06a0b0122_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_22c06a0b0122_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
