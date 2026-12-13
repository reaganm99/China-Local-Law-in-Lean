import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_739ad2d3b121_61 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例的有关规定", true⟩
theorem rule_739ad2d3b121_61 (e : Evidence) :
    review check_739ad2d3b121_61 e = expected check_739ad2d3b121_61 ↔ applies check_739ad2d3b121_61 e :=
  conclusion_iff check_739ad2d3b121_61 e
example : tests check_739ad2d3b121_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
