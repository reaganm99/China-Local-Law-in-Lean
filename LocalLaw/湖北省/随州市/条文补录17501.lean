import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十五条（节选）　公民应当维护医疗文明，遵守下列行为规范：（一）遵守医疗机构从业人员行为规范，尊重患者的知情权、同意权、隐私权，不歧视患者，不对患者实施过度医疗；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_33408a3b4faf_15 : Rule :=
  ⟨"公民应当维护医疗文明，遵守下列行为规范", .duty, ["遵守医疗机构从业人员行为规范，尊重患者的知情权、同意权、隐私权，不歧视患者，不对患者实施过度医疗"]⟩
theorem rule_33408a3b4faf_15 (e : Evidence) :
    review check_33408a3b4faf_15 1 e = positive check_33408a3b4faf_15.mode ↔
    e.scope check_33408a3b4faf_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33408a3b4faf_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_33408a3b4faf_15 1 e
set_option maxRecDepth 4096 in
example : tests check_33408a3b4faf_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_33408a3b4faf_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
