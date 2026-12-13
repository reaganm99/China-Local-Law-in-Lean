import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十五条（节选）　村民委员会可以采取下列措施开展议事协商：（一）充分利用村综治中心受理群众诉求；（二）编制议事清单，并向村民公布；（三）通过村民信箱、议事热线、“云综治”群众端微信小程序等途径畅通村民议事渠道；（四）建立村民诉求分流承办机制，明确责任人和办理时限，并听取参与议事的村民对办结情况的评价和意见反馈；（五）建立村民议事台账，记录村民议事的主要内容、商议过程、办理情况和评议结果。
按项核对可选方式
-/
def check_cbceb2a9c5d9_15 : Rule :=
  ⟨"村民委员会可以采取下列措施开展议事协商：", .option, ["充分利用村综治中心受理群众诉求", "编制议事清单，并向村民公布", "通过村民信箱、议事热线、“云综治”群众端微信小程序等途径畅通村民议事渠道", "建立村民诉求分流承办机制，明确责任人和办理时限，并听取参与议事的村民对办结情况的评价和意见反馈", "建立村民议事台账，记录村民议事的主要内容、商议过程、办理情况和评议结果"]⟩
theorem rule_cbceb2a9c5d9_15 (i : Nat) (e : Evidence) :
    review check_cbceb2a9c5d9_15 i e = positive check_cbceb2a9c5d9_15.mode ↔
    e.scope check_cbceb2a9c5d9_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbceb2a9c5d9_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cbceb2a9c5d9_15 i e
example : tests check_cbceb2a9c5d9_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
