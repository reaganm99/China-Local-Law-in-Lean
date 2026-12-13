import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第七十一条（节选）　自治州人民代表大会及其常务委员会作出有关地方性法规、自治条例、单行条例问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_995ca5643240_71 : Rule :=
  ⟨none, "自治州人民代表大会及其常务委员会作出有关地方性法规、自治条例、单行条例问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_995ca5643240_71 (e : Evidence) :
    review check_995ca5643240_71 e = expected check_995ca5643240_71 ↔ applies check_995ca5643240_71 e :=
  conclusion_iff check_995ca5643240_71 e
example : tests check_995ca5643240_71 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
