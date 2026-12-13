import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十六条（节选）　倡导、规范下列网络文明行为：（一）文明上网，诚信用网，理性表达；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_52b1ad72c27d_16 : Rule :=
  ⟨"倡导、规范下列网络文明行为", .support, ["文明上网，诚信用网，理性表达"]⟩
theorem rule_52b1ad72c27d_16 (e : Evidence) :
    review check_52b1ad72c27d_16 1 e = positive check_52b1ad72c27d_16.mode ↔
    e.scope check_52b1ad72c27d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52b1ad72c27d_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_52b1ad72c27d_16 1 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_52b1ad72c27d_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十七条（节选）　倡导、鼓励下列社会互助文明行为：（一）见义勇为、救死扶伤、扶弱济困、紧急救助；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_52b1ad72c27d_17 : Rule :=
  ⟨"倡导、鼓励下列社会互助文明行为", .support, ["见义勇为、救死扶伤、扶弱济困、紧急救助"]⟩
theorem rule_52b1ad72c27d_17 (e : Evidence) :
    review check_52b1ad72c27d_17 1 e = positive check_52b1ad72c27d_17.mode ↔
    e.scope check_52b1ad72c27d_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52b1ad72c27d_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_52b1ad72c27d_17 1 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_52b1ad72c27d_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
