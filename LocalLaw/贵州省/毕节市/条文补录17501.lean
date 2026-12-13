import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第四十五条（节选）　饮用水水源直接管理单位应当履行下列职责，加强饮用水水源保护：（一）对饮用水水源及周边进行日常巡查；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c65d18a93cf7_45 : Rule :=
  ⟨"饮用水水源直接管理单位应当履行下列职责，加强饮用水水源保护", .role, ["对饮用水水源及周边进行日常巡查"]⟩
theorem rule_c65d18a93cf7_45 (e : Evidence) :
    review check_c65d18a93cf7_45 1 e = positive check_c65d18a93cf7_45.mode ↔
    e.scope check_c65d18a93cf7_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c65d18a93cf7_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c65d18a93cf7_45 1 e
set_option maxRecDepth 4096 in
example : tests check_c65d18a93cf7_45 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c65d18a93cf7_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
