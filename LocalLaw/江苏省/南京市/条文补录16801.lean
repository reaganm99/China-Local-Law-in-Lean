import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_6e31a4b6b7a9_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_6e31a4b6b7a9_2 (e : Evidence) :
    review check_6e31a4b6b7a9_2 e = expected check_6e31a4b6b7a9_2 ↔ applies check_6e31a4b6b7a9_2 e :=
  conclusion_iff check_6e31a4b6b7a9_2 e
example : tests check_6e31a4b6b7a9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第六十条（节选）　液态废物的污染防治，适用本条例；
独立分句的直接适用与事项核对
-/
def check_121b064c85d5_60 : Rule :=
  ⟨none, "液态废物的污染防治", .direct, "本条例", false⟩
theorem rule_121b064c85d5_60 (e : Evidence) :
    review check_121b064c85d5_60 e = expected check_121b064c85d5_60 ↔ applies check_121b064c85d5_60 e :=
  conclusion_iff check_121b064c85d5_60 e
example : tests check_121b064c85d5_60 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第二条（节选）　本条例适用于本市行政区域内的城市道路设施。
独立分句的直接适用与事项核对
-/
def check_bb4c8abab332_2 : Rule :=
  ⟨some "本市行政区域内", "的城市道路设施", .direct, "本条例", false⟩
theorem rule_bb4c8abab332_2 (e : Evidence) :
    review check_bb4c8abab332_2 e = expected check_bb4c8abab332_2 ↔ applies check_bb4c8abab332_2 e :=
  conclusion_iff check_bb4c8abab332_2 e
example : tests check_bb4c8abab332_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第五十一条（节选）　历史建筑、文物保护单位、农村居民自建住房不适用本条例。
独立分句的排除适用与事项核对
-/
def check_4ac63fd6c002_51 : Rule :=
  ⟨none, "历史建筑、文物保护单位、农村居民自建住房", .exclude, "本条例", false⟩
theorem rule_4ac63fd6c002_51 (e : Evidence) :
    review check_4ac63fd6c002_51 e = expected check_4ac63fd6c002_51 ↔ applies check_4ac63fd6c002_51 e :=
  conclusion_iff check_4ac63fd6c002_51 e
example : tests check_4ac63fd6c002_51 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第五十九条（节选）　企业用地红线范围内自用工业物料管线的规划、建设、维护、信息和管理，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_6713cf1183f8_59 : Rule :=
  ⟨none, "企业用地红线范围内自用工业物料管线的规划、建设、维护、信息和管理", .exclude, "本条例", false⟩
theorem rule_6713cf1183f8_59 (e : Evidence) :
    review check_6713cf1183f8_59 e = expected check_6713cf1183f8_59 ↔ applies check_6713cf1183f8_59 e :=
  conclusion_iff check_6713cf1183f8_59 e
example : tests check_6713cf1183f8_59 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第二条（节选）　本市行政区域内的院前医疗急救相关活动及其监督管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_fffddb5d76b9_2 : Rule :=
  ⟨some "本市行政区域内", "的院前医疗急救相关活动及其监督管理", .direct, "本条例", false⟩
theorem rule_fffddb5d76b9_2 (e : Evidence) :
    review check_fffddb5d76b9_2 e = expected check_fffddb5d76b9_2 ↔ applies check_fffddb5d76b9_2 e :=
  conclusion_iff check_fffddb5d76b9_2 e
example : tests check_fffddb5d76b9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
