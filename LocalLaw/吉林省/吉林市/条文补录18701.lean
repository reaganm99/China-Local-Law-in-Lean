import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第二十六条（节选）　市、县（市）区和开发区工业节能主管部门应当委托具有相应资质的机构对具有下列情形的重点用能单位强制进行能源审计：（一）用能结构发生重大变化的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0939d49d0a2d_26 : Rule :=
  ⟨"市、县（市）区和开发区工业节能主管部门应当委托具有相应资质的机构对具有下列情形的重点用能单位强制进行能源审计：", .includeItem, ["用能结构发生重大变化的；"]⟩
theorem rule_0939d49d0a2d_26 (e : Evidence) :
    review check_0939d49d0a2d_26 1 e = positive check_0939d49d0a2d_26.mode ↔
    e.scope check_0939d49d0a2d_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0939d49d0a2d_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0939d49d0a2d_26 1 e
set_option maxRecDepth 4096 in
example : tests check_0939d49d0a2d_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0939d49d0a2d_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第二十一条（节选）　违反本条例有下列行为之一者，责令限期改正，并可视情节，由其所在单位、上级主管机关或行政监察部门给予部门负责人或直接责任者行政处分。（一）违反第五条规定，未按规定制定防洪规划的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_79a6d7b4b86b_21 : Rule :=
  ⟨"违反本条例有下列行为之一者，责令限期改正，并可视情节，由其所在单位、上级主管机关或行政监察部门给予部门负责人或直接责任者行政处分。", .includeItem, ["违反第五条规定，未按规定制定防洪规划的；"]⟩
theorem rule_79a6d7b4b86b_21 (e : Evidence) :
    review check_79a6d7b4b86b_21 1 e = positive check_79a6d7b4b86b_21.mode ↔
    e.scope check_79a6d7b4b86b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79a6d7b4b86b_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_79a6d7b4b86b_21 1 e
set_option maxRecDepth 4096 in
example : tests check_79a6d7b4b86b_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_79a6d7b4b86b_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
