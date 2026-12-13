import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第二条（节选）　市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止地方性法规及其相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3315e9bdf69c_2 : Rule :=
  ⟨none, "市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止地方性法规及其相关活动", .direct, "本条例", false⟩
theorem rule_3315e9bdf69c_2 (e : Evidence) :
    review check_3315e9bdf69c_2 e = expected check_3315e9bdf69c_2 ↔ applies check_3315e9bdf69c_2 e :=
  conclusion_iff check_3315e9bdf69c_2 e
example : tests check_3315e9bdf69c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
