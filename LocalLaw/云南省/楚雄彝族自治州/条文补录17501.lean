import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十二条（节选）　倡导、鼓励下列社会互助文明行为：（一）见义勇为、救死扶伤、扶弱济困、紧急救助；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5982e5ac7c04_12 : Rule :=
  ⟨"倡导、鼓励下列社会互助文明行为", .support, ["见义勇为、救死扶伤、扶弱济困、紧急救助"]⟩
theorem rule_5982e5ac7c04_12 (e : Evidence) :
    review check_5982e5ac7c04_12 1 e = positive check_5982e5ac7c04_12.mode ↔
    e.scope check_5982e5ac7c04_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5982e5ac7c04_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5982e5ac7c04_12 1 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5982e5ac7c04_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十三条（节选）　倡导、鼓励下列公共场所文明行为：（一）等候服务时有序排队，言行举止文明，遵守文明引导标识规范；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5982e5ac7c04_13 : Rule :=
  ⟨"倡导、鼓励下列公共场所文明行为", .support, ["等候服务时有序排队，言行举止文明，遵守文明引导标识规范"]⟩
theorem rule_5982e5ac7c04_13 (e : Evidence) :
    review check_5982e5ac7c04_13 1 e = positive check_5982e5ac7c04_13.mode ↔
    e.scope check_5982e5ac7c04_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5982e5ac7c04_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5982e5ac7c04_13 1 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5982e5ac7c04_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十条（节选）　倡导、鼓励下列网络文明行为：（一）积极传播正能量，争做楚雄好网民；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5982e5ac7c04_20 : Rule :=
  ⟨"倡导、鼓励下列网络文明行为", .support, ["积极传播正能量，争做楚雄好网民"]⟩
theorem rule_5982e5ac7c04_20 (e : Evidence) :
    review check_5982e5ac7c04_20 1 e = positive check_5982e5ac7c04_20.mode ↔
    e.scope check_5982e5ac7c04_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5982e5ac7c04_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5982e5ac7c04_20 1 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5982e5ac7c04_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
