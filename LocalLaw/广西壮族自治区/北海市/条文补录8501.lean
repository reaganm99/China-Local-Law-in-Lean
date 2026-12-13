import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第三十六条（节选）　县、建制镇规划区范围内的绿化管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_5beb8b9688e2_36 : Rule :=
  ⟨none, "县、建制镇规划区范围内的绿化管理", .optional, "本条例执行", false⟩
theorem rule_5beb8b9688e2_36 (e : Evidence) :
    review check_5beb8b9688e2_36 e = expected check_5beb8b9688e2_36 ↔ applies check_5beb8b9688e2_36 e :=
  conclusion_iff check_5beb8b9688e2_36 e
example : tests check_5beb8b9688e2_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二条（节选）　北海市行政区域内重点历史文化街区的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_8ac48433caf4_2 : Rule :=
  ⟨none, "北海市行政区域内重点历史文化街区的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_8ac48433caf4_2 (e : Evidence) :
    review check_8ac48433caf4_2 e = expected check_8ac48433caf4_2 ↔ applies check_8ac48433caf4_2 e :=
  conclusion_iff check_8ac48433caf4_2 e
example : tests check_8ac48433caf4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
