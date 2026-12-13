import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第十三条（节选）　非公有制经济组织工会应当依法维护职工的合法权益：（一）代表职工与非公有制经济组织就维护职工合法权益的有关问题，建立平等协商和调解制度；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ff41234132fb_13 : Rule :=
  ⟨"非公有制经济组织工会应当依法维护职工的合法权益", .duty, ["代表职工与非公有制经济组织就维护职工合法权益的有关问题，建立平等协商和调解制度"]⟩
theorem rule_ff41234132fb_13 (e : Evidence) :
    review check_ff41234132fb_13 1 e = positive check_ff41234132fb_13.mode ↔
    e.scope check_ff41234132fb_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff41234132fb_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ff41234132fb_13 1 e
set_option maxRecDepth 4096 in
example : tests check_ff41234132fb_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ff41234132fb_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
