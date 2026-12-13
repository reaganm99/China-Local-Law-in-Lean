import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第三十一条（节选）　本条例下列用语的含义：（一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5e4999fb96d6_31 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值"]⟩
theorem rule_5e4999fb96d6_31 (e : Evidence) :
    review check_5e4999fb96d6_31 1 e = positive check_5e4999fb96d6_31.mode ↔
    e.scope check_5e4999fb96d6_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5e4999fb96d6_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5e4999fb96d6_31 1 e
set_option maxRecDepth 4096 in
example : tests check_5e4999fb96d6_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5e4999fb96d6_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
