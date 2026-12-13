import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第三十条（节选）　负有养犬管理职责的国家机关及其工作人员有下列行为之一的，由有权单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违反本条例规定办理或者不办理养犬登记的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_09e3fa417a65_30 : Rule :=
  ⟨"负有养犬管理职责的国家机关及其工作人员有下列行为之一的，由有权单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["违反本条例规定办理或者不办理养犬登记的"]⟩
theorem rule_09e3fa417a65_30 (e : Evidence) :
    review check_09e3fa417a65_30 1 e = positive check_09e3fa417a65_30.mode ↔
    e.scope check_09e3fa417a65_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_09e3fa417a65_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_09e3fa417a65_30 1 e
set_option maxRecDepth 4096 in
example : tests check_09e3fa417a65_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_09e3fa417a65_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
