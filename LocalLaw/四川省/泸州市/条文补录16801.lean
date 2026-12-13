import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和报批地方性法规，市人民政府规章的备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_27c17fb32b75_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和报批地方性法规，市人民政府规章的备案审查", .direct, "本条例", false⟩
theorem rule_27c17fb32b75_2 (e : Evidence) :
    review check_27c17fb32b75_2 e = expected check_27c17fb32b75_2 ↔ applies check_27c17fb32b75_2 e :=
  conclusion_iff check_27c17fb32b75_2 e
example : tests check_27c17fb32b75_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
