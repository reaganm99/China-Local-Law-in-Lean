import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文节选
第六条（节选）　企务公开的主要形式：（一）向职工大会或职工代表大会报告；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ed16f8c80978_6 : Rule :=
  ⟨"企务公开的主要形式", .includeItem, ["向职工大会或职工代表大会报告"]⟩
theorem rule_ed16f8c80978_6 (e : Evidence) :
    review check_ed16f8c80978_6 1 e = positive check_ed16f8c80978_6.mode ↔
    e.scope check_ed16f8c80978_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ed16f8c80978_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ed16f8c80978_6 1 e
set_option maxRecDepth 4096 in
example : tests check_ed16f8c80978_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ed16f8c80978_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
