import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二条（节选）　自治州地方性法规、自治条例和单行条例的制定、修改、废止和解释适用本条例。
独立分句的直接适用与事项核对
-/
def check_5618bb46c001_2 : Rule :=
  ⟨none, "自治州地方性法规、自治条例和单行条例的制定、修改、废止和解释", .direct, "本条例", false⟩
theorem rule_5618bb46c001_2 (e : Evidence) :
    review check_5618bb46c001_2 e = expected check_5618bb46c001_2 ↔ applies check_5618bb46c001_2 e :=
  conclusion_iff check_5618bb46c001_2 e
example : tests check_5618bb46c001_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第二条（节选）　在自治州行政区域内，从事农作物种子生产和基地建设、品牌建设、扶持保障等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4bed2e30dbb4_2 : Rule :=
  ⟨some "在自治州行政区域内", "，从事农作物种子生产和基地建设、品牌建设、扶持保障等活动", .direct, "本条例", false⟩
theorem rule_4bed2e30dbb4_2 (e : Evidence) :
    review check_4bed2e30dbb4_2 e = expected check_4bed2e30dbb4_2 ↔ applies check_4bed2e30dbb4_2 e :=
  conclusion_iff check_4bed2e30dbb4_2 e
example : tests check_4bed2e30dbb4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
