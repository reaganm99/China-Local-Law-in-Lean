import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二条（节选）　本条例适用于自治州行政区域内的森林、林木、林地、草原火灾预防、扑救和处置。
独立分句的直接适用与事项核对
-/
def check_16a9b8ecc40f_2 : Rule :=
  ⟨some "自治州行政区域内", "的森林、林木、林地、草原火灾预防、扑救和处置", .direct, "本条例", false⟩
theorem rule_16a9b8ecc40f_2 (e : Evidence) :
    review check_16a9b8ecc40f_2 e = expected check_16a9b8ecc40f_2 ↔ applies check_16a9b8ecc40f_2 e :=
  conclusion_iff check_16a9b8ecc40f_2 e
example : tests check_16a9b8ecc40f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
