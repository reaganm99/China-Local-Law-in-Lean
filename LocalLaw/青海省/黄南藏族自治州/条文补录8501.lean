import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第五十五条（节选）　自治州人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_79f67560119f_55 : Rule :=
  ⟨none, "自治州人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_79f67560119f_55 (e : Evidence) :
    review check_79f67560119f_55 e = expected check_79f67560119f_55 ↔ applies check_79f67560119f_55 e :=
  conclusion_iff check_79f67560119f_55 e
example : tests check_79f67560119f_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
