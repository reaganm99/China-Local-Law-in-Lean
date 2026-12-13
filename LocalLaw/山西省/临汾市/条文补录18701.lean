import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十条（节选）　在岩溶泉域保护范围内，应当遵守下列规定：（一）控制岩溶地下水开采；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0f08edf5771_10 : Rule :=
  ⟨"在岩溶泉域保护范围内，应当遵守下列规定：", .duty, ["控制岩溶地下水开采；"]⟩
theorem rule_d0f08edf5771_10 (e : Evidence) :
    review check_d0f08edf5771_10 1 e = positive check_d0f08edf5771_10.mode ↔
    e.scope check_d0f08edf5771_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0f08edf5771_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0f08edf5771_10 1 e
set_option maxRecDepth 4096 in
example : tests check_d0f08edf5771_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0f08edf5771_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十一条（节选）　在岩溶泉域重点保护区内，不得从事下列行为：（一）擅自打井、挖泉、截流、引水；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0f08edf5771_11 : Rule :=
  ⟨"在岩溶泉域重点保护区内，不得从事下列行为：", .ban, ["擅自打井、挖泉、截流、引水；"]⟩
theorem rule_d0f08edf5771_11 (e : Evidence) :
    review check_d0f08edf5771_11 1 e = positive check_d0f08edf5771_11.mode ↔
    e.scope check_d0f08edf5771_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0f08edf5771_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0f08edf5771_11 1 e
set_option maxRecDepth 4096 in
example : tests check_d0f08edf5771_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0f08edf5771_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
