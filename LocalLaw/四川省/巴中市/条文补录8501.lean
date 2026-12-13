import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二条（节选）　本条例适用于巴中市行政区域内城镇建成区以外的乡村清洁工作。
直接适用与事项核对
-/
def check_d3b3ec594ca7_2 : Rule :=
  ⟨none, "巴中市行政区域内城镇建成区以外的乡村清洁工作", .direct, "本条例", false⟩
theorem rule_d3b3ec594ca7_2 (e : Evidence) :
    review check_d3b3ec594ca7_2 e = expected check_d3b3ec594ca7_2 ↔ applies check_d3b3ec594ca7_2 e :=
  conclusion_iff check_d3b3ec594ca7_2 e
example : tests check_d3b3ec594ca7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_a86a5b2b49ea_65 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_a86a5b2b49ea_65 (e : Evidence) :
    review check_a86a5b2b49ea_65 e = expected check_a86a5b2b49ea_65 ↔ applies check_a86a5b2b49ea_65 e :=
  conclusion_iff check_a86a5b2b49ea_65 e
example : tests check_a86a5b2b49ea_65 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第二条（节选）　本规定适用于巴中市行政区域内优化涉企服务工作。
直接适用与事项核对
-/
def check_d43d648e1cc1_2 : Rule :=
  ⟨none, "巴中市行政区域内优化涉企服务工作", .direct, "本规定", false⟩
theorem rule_d43d648e1cc1_2 (e : Evidence) :
    review check_d43d648e1cc1_2 e = expected check_d43d648e1cc1_2 ↔ applies check_d43d648e1cc1_2 e :=
  conclusion_iff check_d43d648e1cc1_2 e
example : tests check_d43d648e1cc1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
