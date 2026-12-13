import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十五条（节选）　公民应当维护医疗文明，遵守下列规范：（一）医务人员应当尊重患者，恪守医德，尊重患者的知情权、同意权和隐私权，为患者保守医疗秘密和健康隐私，维护患者合法权益；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_67b52c40a270_15 : Rule :=
  ⟨"公民应当维护医疗文明，遵守下列规范", .duty, ["医务人员应当尊重患者，恪守医德，尊重患者的知情权、同意权和隐私权，为患者保守医疗秘密和健康隐私，维护患者合法权益"]⟩
theorem rule_67b52c40a270_15 (e : Evidence) :
    review check_67b52c40a270_15 1 e = positive check_67b52c40a270_15.mode ↔
    e.scope check_67b52c40a270_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67b52c40a270_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_67b52c40a270_15 1 e
set_option maxRecDepth 4096 in
example : tests check_67b52c40a270_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_67b52c40a270_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十七条（节选）　支持和鼓励下列文明行为：（一）采取适当的、与自身能力相适应方式见义勇为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_67b52c40a270_17 : Rule :=
  ⟨"支持和鼓励下列文明行为", .support, ["采取适当的、与自身能力相适应方式见义勇为"]⟩
theorem rule_67b52c40a270_17 (e : Evidence) :
    review check_67b52c40a270_17 1 e = positive check_67b52c40a270_17.mode ↔
    e.scope check_67b52c40a270_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67b52c40a270_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_67b52c40a270_17 1 e
set_option maxRecDepth 4096 in
example : tests check_67b52c40a270_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_67b52c40a270_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
