import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第五条（节选）　在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面以及法律规定的其他事项范围内，自治州人民代表大会及其常务委员会可以从以下方面制定地方性法规：（一）为执行上位法的规定，需要根据自治州的实际情况作出具体规定的事项；（二）属于自治州的地方性事务需要制定地方性法规的事项；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律、行政法规，省尚未制定地方性法规的，根据自治州的具体情况和实际，需要先行制定地方性法规的其他事项。
按项核对可选方式
-/
def check_236d998a8ac7_5 : Rule :=
  ⟨"在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面以及法律规定的其他事项范围内，自治州人民代表大会及其常务委员会可以从以下方面制定地方性法规：", .option, ["为执行上位法的规定，需要根据自治州的实际情况作出具体规定的事项", "属于自治州的地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律、行政法规，省尚未制定地方性法规的，根据自治州的具体情况和实际，需要先行制定地方性法规的其他事项"]⟩
theorem rule_236d998a8ac7_5 (i : Nat) (e : Evidence) :
    review check_236d998a8ac7_5 i e = positive check_236d998a8ac7_5.mode ↔
    e.scope check_236d998a8ac7_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_236d998a8ac7_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_236d998a8ac7_5 i e
example : tests check_236d998a8ac7_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
