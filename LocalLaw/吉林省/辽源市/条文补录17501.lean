import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第三十条（节选）　本条例所称生活垃圾分为可回收物、有害垃圾、厨余垃圾、其他垃圾四类：（一）可回收物，是指适宜回收、可循环利用的生活垃圾，包括废弃的纸类、塑料、金属、玻璃、织物、家具、电器电子产品等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1b2583f55ed4_30 : Rule :=
  ⟨"本条例所称生活垃圾分为可回收物、有害垃圾、厨余垃圾、其他垃圾四类", .includeItem, ["可回收物，是指适宜回收、可循环利用的生活垃圾，包括废弃的纸类、塑料、金属、玻璃、织物、家具、电器电子产品等"]⟩
theorem rule_1b2583f55ed4_30 (e : Evidence) :
    review check_1b2583f55ed4_30 1 e = positive check_1b2583f55ed4_30.mode ↔
    e.scope check_1b2583f55ed4_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b2583f55ed4_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1b2583f55ed4_30 1 e
set_option maxRecDepth 4096 in
example : tests check_1b2583f55ed4_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1b2583f55ed4_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十五条（节选）　在煤矿文化遗产保护范围内，从事下列活动，应当事先提出保证煤矿文化遗产安全的方案，经市人民政府文化主管部门审核，报市人民政府批准：（一）开展保护煤矿文化遗产以外的工程建设；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_734a06b70d45_15 : Rule :=
  ⟨"在煤矿文化遗产保护范围内，从事下列活动，应当事先提出保证煤矿文化遗产安全的方案，经市人民政府文化主管部门审核，报市人民政府批准", .duty, ["开展保护煤矿文化遗产以外的工程建设"]⟩
theorem rule_734a06b70d45_15 (e : Evidence) :
    review check_734a06b70d45_15 1 e = positive check_734a06b70d45_15.mode ↔
    e.scope check_734a06b70d45_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_734a06b70d45_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_734a06b70d45_15 1 e
set_option maxRecDepth 4096 in
example : tests check_734a06b70d45_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_734a06b70d45_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
