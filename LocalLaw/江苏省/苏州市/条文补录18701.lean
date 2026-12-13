import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第二十七条（节选）　在城市桥涵安全保护区域，禁止下列行为：（一）在桥面上停车（交通管制等特殊情况除外）、试刹车；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8cac99031325_27 : Rule :=
  ⟨"在城市桥涵安全保护区域，禁止下列行为：", .ban, ["在桥面上停车（交通管制等特殊情况除外）、试刹车；"]⟩
theorem rule_8cac99031325_27 (e : Evidence) :
    review check_8cac99031325_27 1 e = positive check_8cac99031325_27.mode ↔
    e.scope check_8cac99031325_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cac99031325_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8cac99031325_27 1 e
set_option maxRecDepth 4096 in
example : tests check_8cac99031325_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8cac99031325_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
