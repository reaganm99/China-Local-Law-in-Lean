import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第三十二条（节选）　鼓励、支持、引导单位和个人在符合相关保护要求的基础上，通过以下方式依法合理利用古建筑：（一）开办博物馆、陈列馆、图书馆、美术馆、纪念馆；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d8df5b731ae0_32 : Rule :=
  ⟨"鼓励、支持、引导单位和个人在符合相关保护要求的基础上，通过以下方式依法合理利用古建筑", .support, ["开办博物馆、陈列馆、图书馆、美术馆、纪念馆"]⟩
theorem rule_d8df5b731ae0_32 (e : Evidence) :
    review check_d8df5b731ae0_32 1 e = positive check_d8df5b731ae0_32.mode ↔
    e.scope check_d8df5b731ae0_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d8df5b731ae0_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d8df5b731ae0_32 1 e
set_option maxRecDepth 4096 in
example : tests check_d8df5b731ae0_32 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d8df5b731ae0_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十条（节选）　城市管理行政主管部门依据国家有关规定集中行使下列行政处罚权：（一）住房城乡建设领域法律法规规章规定的全部行政处罚权；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9ddf1a8e5ec8_40 : Rule :=
  ⟨"城市管理行政主管部门依据国家有关规定集中行使下列行政处罚权", .includeItem, ["住房城乡建设领域法律法规规章规定的全部行政处罚权"]⟩
theorem rule_9ddf1a8e5ec8_40 (e : Evidence) :
    review check_9ddf1a8e5ec8_40 1 e = positive check_9ddf1a8e5ec8_40.mode ↔
    e.scope check_9ddf1a8e5ec8_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ddf1a8e5ec8_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9ddf1a8e5ec8_40 1 e
set_option maxRecDepth 4096 in
example : tests check_9ddf1a8e5ec8_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9ddf1a8e5ec8_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十一条（节选）　倡导下列文明行为：（一）文明用餐，拒绝浪费，聚餐使用公筷公勺；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_13d2d2e04aa2_11 : Rule :=
  ⟨"倡导下列文明行为", .support, ["文明用餐，拒绝浪费，聚餐使用公筷公勺"]⟩
theorem rule_13d2d2e04aa2_11 (e : Evidence) :
    review check_13d2d2e04aa2_11 1 e = positive check_13d2d2e04aa2_11.mode ↔
    e.scope check_13d2d2e04aa2_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13d2d2e04aa2_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_13d2d2e04aa2_11 1 e
set_option maxRecDepth 4096 in
example : tests check_13d2d2e04aa2_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_13d2d2e04aa2_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十二条（节选）　鼓励下列文明行为：（一）扶贫、济困、助老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_13d2d2e04aa2_12 : Rule :=
  ⟨"鼓励下列文明行为", .support, ["扶贫、济困、助老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动"]⟩
theorem rule_13d2d2e04aa2_12 (e : Evidence) :
    review check_13d2d2e04aa2_12 1 e = positive check_13d2d2e04aa2_12.mode ↔
    e.scope check_13d2d2e04aa2_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13d2d2e04aa2_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_13d2d2e04aa2_12 1 e
set_option maxRecDepth 4096 in
example : tests check_13d2d2e04aa2_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_13d2d2e04aa2_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
