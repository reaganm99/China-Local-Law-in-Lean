import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第五十四条（节选）　国家机关、国有企业事业单位及其工作人员在湘江保护工作中，有下列情形之一的，依法对相关责任人员给予处分或者处理，并可以向社会公开。（一）负有监督管理职责的部门主要责任人违法批准禁止性建设项目、违法作出行政许可、不履行或者怠于履行法定职责的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1c72648fcff6_54 : Rule :=
  ⟨"国家机关、国有企业事业单位及其工作人员在湘江保护工作中，有下列情形之一的，依法对相关责任人员给予处分或者处理，并可以向社会公开。", .includeItem, ["负有监督管理职责的部门主要责任人违法批准禁止性建设项目、违法作出行政许可、不履行或者怠于履行法定职责的；"]⟩
theorem rule_1c72648fcff6_54 (e : Evidence) :
    review check_1c72648fcff6_54 1 e = positive check_1c72648fcff6_54.mode ↔
    e.scope check_1c72648fcff6_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c72648fcff6_54 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1c72648fcff6_54 1 e
set_option maxRecDepth 4096 in
example : tests check_1c72648fcff6_54 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1c72648fcff6_54 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
