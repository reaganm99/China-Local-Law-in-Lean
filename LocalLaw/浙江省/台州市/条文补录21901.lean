import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三十七条（节选）　市、县（市、区）人民政府依法推进养老服务人员队伍建设：（一）为长期在家照顾特殊困难老年人的赡养人、扶养人或者专门服务人员提供护理培训，建立健全养老护理从业人员培训体系；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_173307afd12c_37 : Rule :=
  ⟨"市、县（市、区）人民政府依法推进养老服务人员队伍建设", .includeItem, ["为长期在家照顾特殊困难老年人的赡养人、扶养人或者专门服务人员提供护理培训，建立健全养老护理从业人员培训体系"]⟩
theorem rule_173307afd12c_37 (e : Evidence) :
    review check_173307afd12c_37 1 e = positive check_173307afd12c_37.mode ↔
    e.scope check_173307afd12c_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_173307afd12c_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_173307afd12c_37 1 e
set_option maxRecDepth 4096 in
example : tests check_173307afd12c_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_173307afd12c_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
