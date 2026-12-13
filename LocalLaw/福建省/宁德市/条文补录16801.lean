import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第二条（节选）　宁德市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会审查市人民政府报请备案的政府规章，适用本条例。
独立分句的直接适用与事项核对
-/
def check_be098a8d2e5b_2 : Rule :=
  ⟨none, "宁德市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会审查市人民政府报请备案的政府规章", .direct, "本条例", false⟩
theorem rule_be098a8d2e5b_2 (e : Evidence) :
    review check_be098a8d2e5b_2 e = expected check_be098a8d2e5b_2 ↔ applies check_be098a8d2e5b_2 e :=
  conclusion_iff check_be098a8d2e5b_2 e
example : tests check_be098a8d2e5b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
