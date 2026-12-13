import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第十一条（节选）　禁止在官厅水库湿地范围内从事下列活动：（一）擅自占用、围垦、填埋或者排干湿地；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9c9a72f5d49e_11 : Rule :=
  ⟨"禁止在官厅水库湿地范围内从事下列活动：", .ban, ["擅自占用、围垦、填埋或者排干湿地；"]⟩
theorem rule_9c9a72f5d49e_11 (e : Evidence) :
    review check_9c9a72f5d49e_11 1 e = positive check_9c9a72f5d49e_11.mode ↔
    e.scope check_9c9a72f5d49e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c9a72f5d49e_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9c9a72f5d49e_11 1 e
set_option maxRecDepth 4096 in
example : tests check_9c9a72f5d49e_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9c9a72f5d49e_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
