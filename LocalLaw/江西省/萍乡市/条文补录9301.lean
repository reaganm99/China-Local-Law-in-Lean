import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第九条（节选）　在家庭邻里间，倡导下列文明行为：（一）家庭成员间相互扶持，平等相待，和睦相处；（二）尊敬长辈，赡养老人；（三）关爱未成年人健康成长，培育文明行为习惯；（四）邻里间团结互助，不干扰他人正常生活。
按项核对政策支持
-/
def check_2555d66fe92e_9 : Rule :=
  ⟨"在家庭邻里间，倡导下列文明行为：", .support, ["家庭成员间相互扶持，平等相待，和睦相处", "尊敬长辈，赡养老人", "关爱未成年人健康成长，培育文明行为习惯", "邻里间团结互助，不干扰他人正常生活"]⟩
theorem rule_2555d66fe92e_9 (i : Nat) (e : Evidence) :
    review check_2555d66fe92e_9 i e = positive check_2555d66fe92e_9.mode ↔
    e.scope check_2555d66fe92e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2555d66fe92e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2555d66fe92e_9 i e
example : tests check_2555d66fe92e_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
