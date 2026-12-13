import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十六条（节选）　在河道管理范围内进行下列活动，必须报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：（一）取土、淘金、弃置砂石或者淤泥；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_64c74ade5b74_26 : Rule :=
  ⟨"在河道管理范围内进行下列活动，必须报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准", .includeItem, ["取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_64c74ade5b74_26 (e : Evidence) :
    review check_64c74ade5b74_26 1 e = positive check_64c74ade5b74_26.mode ↔
    e.scope check_64c74ade5b74_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64c74ade5b74_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_64c74ade5b74_26 1 e
set_option maxRecDepth 4096 in
example : tests check_64c74ade5b74_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_64c74ade5b74_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
