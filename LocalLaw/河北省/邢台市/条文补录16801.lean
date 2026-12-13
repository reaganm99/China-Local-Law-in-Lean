import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二条（节选）　本市行政区域内养犬行为以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b4d157941a6c_2 : Rule :=
  ⟨some "本市行政区域内", "养犬行为以及相关管理活动", .direct, "本条例", false⟩
theorem rule_b4d157941a6c_2 (e : Evidence) :
    review check_b4d157941a6c_2 e = expected check_b4d157941a6c_2 ↔ applies check_b4d157941a6c_2 e :=
  conclusion_iff check_b4d157941a6c_2 e
example : tests check_b4d157941a6c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规和市政府规章的制定、报备等相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_fa1053320658_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规和市政府规章的制定、报备等相关活动", .direct, "本条例", false⟩
theorem rule_fa1053320658_2 (e : Evidence) :
    review check_fa1053320658_2 e = expected check_fa1053320658_2 ↔ applies check_fa1053320658_2 e :=
  conclusion_iff check_fa1053320658_2 e
example : tests check_fa1053320658_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
