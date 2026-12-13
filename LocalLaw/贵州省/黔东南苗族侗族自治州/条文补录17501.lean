import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十六条（节选）　河道管理范围内进行下列活动，应当报经县级人民政府水行政主管部门批准；涉及其他部门的，由县级人民政府水行政主管部门会同有关部门批准：（一）取土、淘金；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5a1b3fc336a1_26 : Rule :=
  ⟨"河道管理范围内进行下列活动，应当报经县级人民政府水行政主管部门批准；涉及其他部门的，由县级人民政府水行政主管部门会同有关部门批准", .duty, ["取土、淘金"]⟩
theorem rule_5a1b3fc336a1_26 (e : Evidence) :
    review check_5a1b3fc336a1_26 1 e = positive check_5a1b3fc336a1_26.mode ↔
    e.scope check_5a1b3fc336a1_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a1b3fc336a1_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5a1b3fc336a1_26 1 e
set_option maxRecDepth 4096 in
example : tests check_5a1b3fc336a1_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5a1b3fc336a1_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
