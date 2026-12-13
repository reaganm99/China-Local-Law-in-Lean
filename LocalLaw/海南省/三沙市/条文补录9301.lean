import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第十九条（节选）　市人民代表大会可以就下列事项制定地方性法规：（一）本市行政区域特别重大事项；（二）法律规定由市级人民代表大会通过制定地方性法规规定的事项；（三）需要以地方性法规规范市人民代表大会自身活动的事项；（四）应当由市人民代表大会规定的其他事项。
按项核对地方立法事项
-/
def check_31c058ae6067_19 : Rule :=
  ⟨"市人民代表大会可以就下列事项制定地方性法规：", .legislation, ["本市行政区域特别重大事项", "法律规定由市级人民代表大会通过制定地方性法规规定的事项", "需要以地方性法规规范市人民代表大会自身活动的事项", "应当由市人民代表大会规定的其他事项"]⟩
theorem rule_31c058ae6067_19 (i : Nat) (e : Evidence) :
    review check_31c058ae6067_19 i e = positive check_31c058ae6067_19.mode ↔
    e.scope check_31c058ae6067_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31c058ae6067_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31c058ae6067_19 i e
example : tests check_31c058ae6067_19 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
