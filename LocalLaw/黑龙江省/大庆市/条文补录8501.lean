import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第一百条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例的有关规定。
直接适用与事项核对
-/
def check_11d725c005da_100 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例的有关规定", true⟩
theorem rule_11d725c005da_100 (e : Evidence) :
    review check_11d725c005da_100 e = expected check_11d725c005da_100 ↔ applies check_11d725c005da_100 e :=
  conclusion_iff check_11d725c005da_100 e
example : tests check_11d725c005da_100 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第二条（节选）　本市、县建成区内露天市场的设置、经营和监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_c74c73cc40bd_2 : Rule :=
  ⟨none, "本市、县建成区内露天市场的设置、经营和监督管理活动", .direct, "本条例", false⟩
theorem rule_c74c73cc40bd_2 (e : Evidence) :
    review check_c74c73cc40bd_2 e = expected check_c74c73cc40bd_2 ↔ applies check_c74c73cc40bd_2 e :=
  conclusion_iff check_c74c73cc40bd_2 e
example : tests check_c74c73cc40bd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
