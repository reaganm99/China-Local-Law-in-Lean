import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十五条（节选）　参加集会、游行、示威的人员必须遵守下列规定：（一）不得进行违法犯罪活动或者煽动、唆使他人进行违法犯罪活动；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_75a7336ad78d_25 : Rule :=
  ⟨"参加集会、游行、示威的人员必须遵守下列规定", .includeItem, ["不得进行违法犯罪活动或者煽动、唆使他人进行违法犯罪活动"]⟩
theorem rule_75a7336ad78d_25 (e : Evidence) :
    review check_75a7336ad78d_25 1 e = positive check_75a7336ad78d_25.mode ↔
    e.scope check_75a7336ad78d_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_75a7336ad78d_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_75a7336ad78d_25 1 e
set_option maxRecDepth 4096 in
example : tests check_75a7336ad78d_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_75a7336ad78d_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二十六条（节选）　在龙门景区内，禁止下列行为：（一）在禁止登山的区域内登山；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6b80aebe99ad_26 : Rule :=
  ⟨"在龙门景区内，禁止下列行为", .includeItem, ["在禁止登山的区域内登山"]⟩
theorem rule_6b80aebe99ad_26 (e : Evidence) :
    review check_6b80aebe99ad_26 1 e = positive check_6b80aebe99ad_26.mode ↔
    e.scope check_6b80aebe99ad_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b80aebe99ad_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6b80aebe99ad_26 1 e
set_option maxRecDepth 4096 in
example : tests check_6b80aebe99ad_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6b80aebe99ad_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
