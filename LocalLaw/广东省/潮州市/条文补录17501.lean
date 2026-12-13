import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第十五条（节选）　在维护医疗秩序方面，自觉遵守下列规定：（一）遵守医疗机构有关就诊、治疗、检查的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_16a035487d98_15 : Rule :=
  ⟨"在维护医疗秩序方面，自觉遵守下列规定", .standard, ["遵守医疗机构有关就诊、治疗、检查的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静"]⟩
theorem rule_16a035487d98_15 (e : Evidence) :
    review check_16a035487d98_15 1 e = positive check_16a035487d98_15.mode ↔
    e.scope check_16a035487d98_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16a035487d98_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_16a035487d98_15 1 e
set_option maxRecDepth 4096 in
example : tests check_16a035487d98_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_16a035487d98_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
