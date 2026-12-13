import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第五十三条（节选）　违反本条例规定，有下列行为之一的,由城市供水行政主管部门给予警告,并处三万元的罚款:（一）城市供水专业经营单位未按照规定开展水质检测工作的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b2664fadfd5f_53 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的,由城市供水行政主管部门给予警告,并处三万元的罚款", .includeItem, ["城市供水专业经营单位未按照规定开展水质检测工作的"]⟩
theorem rule_b2664fadfd5f_53 (e : Evidence) :
    review check_b2664fadfd5f_53 1 e = positive check_b2664fadfd5f_53.mode ↔
    e.scope check_b2664fadfd5f_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2664fadfd5f_53 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b2664fadfd5f_53 1 e
set_option maxRecDepth 4096 in
example : tests check_b2664fadfd5f_53 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b2664fadfd5f_53 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
