import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第三条（节选）　本条例适用于本市行政区域内的企业。
直接适用与事项核对
-/
def check_7cbb41a6faf5_3 : Rule :=
  ⟨some "本市行政区域内", "的企业", .direct, "本条例", false⟩
theorem rule_7cbb41a6faf5_3 (e : Evidence) :
    review check_7cbb41a6faf5_3 e = expected check_7cbb41a6faf5_3 ↔ applies check_7cbb41a6faf5_3 e :=
  conclusion_iff check_7cbb41a6faf5_3 e
example : tests check_7cbb41a6faf5_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
