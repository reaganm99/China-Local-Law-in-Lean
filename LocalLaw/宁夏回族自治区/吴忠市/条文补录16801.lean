import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本规定。
独立分句的直接适用与事项核对
-/
def check_de56739a2c3a_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本规定", false⟩
theorem rule_de56739a2c3a_2 (e : Evidence) :
    review check_de56739a2c3a_2 e = expected check_de56739a2c3a_2 ↔ applies check_de56739a2c3a_2 e :=
  conclusion_iff check_de56739a2c3a_2 e
example : tests check_de56739a2c3a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
