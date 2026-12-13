import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十条（节选）　国有林场内，禁止下列行为：（一）倾倒和堆置废弃物，排放有毒有害物质或者超标排放污水，倾倒建筑、工业、医疗、生活等垃圾;
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d2f6205bd09d_20 : Rule :=
  ⟨"国有林场内，禁止下列行为：", .ban, ["倾倒和堆置废弃物，排放有毒有害物质或者超标排放污水，倾倒建筑、工业、医疗、生活等垃圾;"]⟩
theorem rule_d2f6205bd09d_20 (e : Evidence) :
    review check_d2f6205bd09d_20 1 e = positive check_d2f6205bd09d_20.mode ↔
    e.scope check_d2f6205bd09d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2f6205bd09d_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d2f6205bd09d_20 1 e
set_option maxRecDepth 4096 in
example : tests check_d2f6205bd09d_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d2f6205bd09d_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
