import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第四十八条（节选）　自治州人民代表大会及其常务委员会作出的有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_0e5a96aecc88_48 : Rule :=
  ⟨none, "自治州人民代表大会及其常务委员会作出的有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_0e5a96aecc88_48 (e : Evidence) :
    review check_0e5a96aecc88_48 e = expected check_0e5a96aecc88_48 ↔ applies check_0e5a96aecc88_48 e :=
  conclusion_iff check_0e5a96aecc88_48 e
example : tests check_0e5a96aecc88_48 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
