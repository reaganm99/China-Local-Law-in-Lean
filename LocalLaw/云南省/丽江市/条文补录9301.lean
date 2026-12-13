import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十条（节选）　提倡下列文明旅游行为：（一）尊重当地风俗习惯、民族文化和宗教信仰；（二）爱护文物古迹、风景名胜等旅游资源；（三）服从景区景点管理，遵守旅游活动中的安全警示规定。
按项核对政策支持
-/
def check_7e89b130f6b0_10 : Rule :=
  ⟨"提倡下列文明旅游行为：", .support, ["尊重当地风俗习惯、民族文化和宗教信仰", "爱护文物古迹、风景名胜等旅游资源", "服从景区景点管理，遵守旅游活动中的安全警示规定"]⟩
theorem rule_7e89b130f6b0_10 (i : Nat) (e : Evidence) :
    review check_7e89b130f6b0_10 i e = positive check_7e89b130f6b0_10.mode ↔
    e.scope check_7e89b130f6b0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e89b130f6b0_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7e89b130f6b0_10 i e
example : tests check_7e89b130f6b0_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
