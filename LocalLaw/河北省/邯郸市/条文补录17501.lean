import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第四十六条（节选）　学校及其教职工不履行安全管理职责，有下列情形之一的，由学校主管部门对学校负责人和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例有关规定，造成重大事故的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a968ed3179a0_46 : Rule :=
  ⟨"学校及其教职工不履行安全管理职责，有下列情形之一的，由学校主管部门对学校负责人和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本条例有关规定，造成重大事故的"]⟩
theorem rule_a968ed3179a0_46 (e : Evidence) :
    review check_a968ed3179a0_46 1 e = positive check_a968ed3179a0_46.mode ↔
    e.scope check_a968ed3179a0_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a968ed3179a0_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a968ed3179a0_46 1 e
set_option maxRecDepth 4096 in
example : tests check_a968ed3179a0_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a968ed3179a0_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
