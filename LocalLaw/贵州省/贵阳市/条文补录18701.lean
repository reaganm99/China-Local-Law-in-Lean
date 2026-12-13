import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第三条（节选）　本办法所称的市政设施是指：（一）城市道路的干道、支道、小街小巷、人行道、公共广场、公共停车场、路肩及其附属设施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4af20b95db40_3 : Rule :=
  ⟨"本办法所称的市政设施是指：", .includeItem, ["城市道路的干道、支道、小街小巷、人行道、公共广场、公共停车场、路肩及其附属设施；"]⟩
theorem rule_4af20b95db40_3 (e : Evidence) :
    review check_4af20b95db40_3 1 e = positive check_4af20b95db40_3.mode ↔
    e.scope check_4af20b95db40_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4af20b95db40_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4af20b95db40_3 1 e
set_option maxRecDepth 4096 in
example : tests check_4af20b95db40_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4af20b95db40_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
