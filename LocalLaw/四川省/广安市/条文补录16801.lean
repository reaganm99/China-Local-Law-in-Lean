import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和报请批准地方性法规，市人民政府规章的备案审查，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a86f31bf00d7_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和报请批准地方性法规，市人民政府规章的备案审查，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_a86f31bf00d7_2 (e : Evidence) :
    review check_a86f31bf00d7_2 e = expected check_a86f31bf00d7_2 ↔ applies check_a86f31bf00d7_2 e :=
  conclusion_iff check_a86f31bf00d7_2 e
example : tests check_a86f31bf00d7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第二条（节选）　本市行政区域内餐具饮具集中消毒服务单位、餐饮服务提供者从事公共餐具饮具清洗消毒活动以及相关监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b074ccfd5f01_2 : Rule :=
  ⟨some "本市行政区域内", "餐具饮具集中消毒服务单位、餐饮服务提供者从事公共餐具饮具清洗消毒活动以及相关监督管理", .direct, "本条例", false⟩
theorem rule_b074ccfd5f01_2 (e : Evidence) :
    review check_b074ccfd5f01_2 e = expected check_b074ccfd5f01_2 ↔ applies check_b074ccfd5f01_2 e :=
  conclusion_iff check_b074ccfd5f01_2 e
example : tests check_b074ccfd5f01_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
