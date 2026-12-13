import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十四条（节选）　市急救中心应当履行下列医疗急救职责：\（一）负责本市医疗急救的指挥调度；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_02613bc8e383_14 : Rule :=
  ⟨"市急救中心应当履行下列医疗急救职责：", .duty, ["负责本市医疗急救的指挥调度；"]⟩
theorem rule_02613bc8e383_14 (e : Evidence) :
    review check_02613bc8e383_14 1 e = positive check_02613bc8e383_14.mode ↔
    e.scope check_02613bc8e383_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_02613bc8e383_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_02613bc8e383_14 1 e
set_option maxRecDepth 4096 in
example : tests check_02613bc8e383_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_02613bc8e383_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第四十六条（节选）　任何单位或者个人不得擅自从事下列可能危害综合管廊安全的活动：（一）倾倒污水或者排放腐蚀性液体、气体；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_95e8e9156565_46 : Rule :=
  ⟨"任何单位或者个人不得擅自从事下列可能危害综合管廊安全的活动：", .ban, ["倾倒污水或者排放腐蚀性液体、气体；"]⟩
theorem rule_95e8e9156565_46 (e : Evidence) :
    review check_95e8e9156565_46 1 e = positive check_95e8e9156565_46.mode ↔
    e.scope check_95e8e9156565_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95e8e9156565_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_95e8e9156565_46 1 e
set_option maxRecDepth 4096 in
example : tests check_95e8e9156565_46 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_95e8e9156565_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第三条（节选）　本办法所称的户外广告设施是指：（一）利用公共、自有或者他人所有的建筑物、构筑物、场地及其空间设置的招牌、路牌、站牌、广告牌、指示牌、电子显示牌（屏）、牌匾、灯箱、霓虹灯、宣传栏、画廊、实物造型等；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ade98f2ce3fb_3 : Rule :=
  ⟨"本办法所称的户外广告设施是指：", .includeItem, ["利用公共、自有或者他人所有的建筑物、构筑物、场地及其空间设置的招牌、路牌、站牌、广告牌、指示牌、电子显示牌（屏）、牌匾、灯箱、霓虹灯、宣传栏、画廊、实物造型等；"]⟩
theorem rule_ade98f2ce3fb_3 (e : Evidence) :
    review check_ade98f2ce3fb_3 1 e = positive check_ade98f2ce3fb_3.mode ↔
    e.scope check_ade98f2ce3fb_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ade98f2ce3fb_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ade98f2ce3fb_3 1 e
set_option maxRecDepth 4096 in
example : tests check_ade98f2ce3fb_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ade98f2ce3fb_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
