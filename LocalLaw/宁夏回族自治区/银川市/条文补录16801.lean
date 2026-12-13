import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二条（节选）　本市行政区域内的养犬行为和犬类经营行为的管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_16373920787c_2 : Rule :=
  ⟨some "本市行政区域内", "的养犬行为和犬类经营行为的管理", .direct, "本条例", false⟩
theorem rule_16373920787c_2 (e : Evidence) :
    review check_16373920787c_2 e = expected check_16373920787c_2 ↔ applies check_16373920787c_2 e :=
  conclusion_iff check_16373920787c_2 e
example : tests check_16373920787c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二条（节选）　本条例适用于本市行政区域内燃气发展规划、应急保障、准入与经营、服务与使用、燃烧器具管理、设施保护、事故预防与处理以及相关监督管理活动。
独立分句的直接适用与事项核对
-/
def check_874ad26f884a_2 : Rule :=
  ⟨some "本市行政区域内", "燃气发展规划、应急保障、准入与经营、服务与使用、燃烧器具管理、设施保护、事故预防与处理以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_874ad26f884a_2 (e : Evidence) :
    review check_874ad26f884a_2 e = expected check_874ad26f884a_2 ↔ applies check_874ad26f884a_2 e :=
  conclusion_iff check_874ad26f884a_2 e
example : tests check_874ad26f884a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二条（节选）　本条例适用于西夏陵世界文化遗产（以下简称西夏陵）的保护管理和阐释利用等。
独立分句的直接适用与事项核对
-/
def check_0214f6837fd9_2 : Rule :=
  ⟨none, "西夏陵世界文化遗产（以下简称西夏陵）的保护管理和阐释利用等", .direct, "本条例", false⟩
theorem rule_0214f6837fd9_2 (e : Evidence) :
    review check_0214f6837fd9_2 e = expected check_0214f6837fd9_2 ↔ applies check_0214f6837fd9_2 e :=
  conclusion_iff check_0214f6837fd9_2 e
example : tests check_0214f6837fd9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
