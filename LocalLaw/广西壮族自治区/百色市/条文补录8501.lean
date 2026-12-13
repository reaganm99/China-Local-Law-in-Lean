import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第二条（节选）　在百色市行政区域内的旧石器时代遗址的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_751e73347d25_2 : Rule :=
  ⟨none, "在百色市行政区域内的旧石器时代遗址的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_751e73347d25_2 (e : Evidence) :
    review check_751e73347d25_2 e = expected check_751e73347d25_2 ↔ applies check_751e73347d25_2 e :=
  conclusion_iff check_751e73347d25_2 e
example : tests check_751e73347d25_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第八十一条（节选）　市人民代表大会及其常务委员会作出有关法规性质的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_a34a827487c2_81 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规性质的决定", .direct, "本条例的有关规定", true⟩
theorem rule_a34a827487c2_81 (e : Evidence) :
    review check_a34a827487c2_81 e = expected check_a34a827487c2_81 ↔ applies check_a34a827487c2_81 e :=
  conclusion_iff check_a34a827487c2_81 e
example : tests check_a34a827487c2_81 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
