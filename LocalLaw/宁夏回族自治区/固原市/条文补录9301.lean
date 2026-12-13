import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第十九条（节选）　红色文化遗址按照下列规定确定保护责任人：（一）红色文化遗址所依存的建筑物为国有的，管理人或者使用人为保护责任人；（二）红色文化遗址所依存的建筑物为非国有的，所有人或者使用人为保护责任人；（三）红色文化遗址的所有人或者使用人不明确的，县（区）人民政府文化行政主管部门为保护责任人。
按项核对办理规定
-/
def check_131dc940e8c6_19 : Rule :=
  ⟨"红色文化遗址按照下列规定确定保护责任人：", .standard, ["红色文化遗址所依存的建筑物为国有的，管理人或者使用人为保护责任人", "红色文化遗址所依存的建筑物为非国有的，所有人或者使用人为保护责任人", "红色文化遗址的所有人或者使用人不明确的，县（区）人民政府文化行政主管部门为保护责任人"]⟩
theorem rule_131dc940e8c6_19 (i : Nat) (e : Evidence) :
    review check_131dc940e8c6_19 i e = positive check_131dc940e8c6_19.mode ↔
    e.scope check_131dc940e8c6_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_131dc940e8c6_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_131dc940e8c6_19 i e
example : tests check_131dc940e8c6_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
