import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第二条（节选）　本市农牧区的村庄规划编制、基础设施建设、厕所改造、生活垃圾、污水治理和村容村貌提升等活动适用本条例。
直接适用与事项核对
-/
def check_f82f8e034892_2 : Rule :=
  ⟨none, "本市农牧区的村庄规划编制、基础设施建设、厕所改造、生活垃圾、污水治理和村容村貌提升等活动", .direct, "本条例", false⟩
theorem rule_f82f8e034892_2 (e : Evidence) :
    review check_f82f8e034892_2 e = expected check_f82f8e034892_2 ↔ applies check_f82f8e034892_2 e :=
  conclusion_iff check_f82f8e034892_2 e
example : tests check_f82f8e034892_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第二条（节选）　河道管理范围内砂石料矿产资源开采和管理的活动，不适用本条例。
排除适用与事项核对
-/
def check_ad216f7c397d_2 : Rule :=
  ⟨none, "河道管理范围内砂石料矿产资源开采和管理的活动", .exclude, "本条例", false⟩
theorem rule_ad216f7c397d_2 (e : Evidence) :
    review check_ad216f7c397d_2 e = expected check_ad216f7c397d_2 ↔ applies check_ad216f7c397d_2 e :=
  conclusion_iff check_ad216f7c397d_2 e
example : tests check_ad216f7c397d_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第三十八条（节选）　各族人民在民族交往交流交融、守土固边、军民融合等生产生活实践中形成的先进典型精神和在本市行政区域内留存下来的遗址、遗迹、实物、纪念设施等，参照本条例执行。
参照执行与事项核对
-/
def check_5b6f965d9a34_38 : Rule :=
  ⟨none, "各族人民在民族交往交流交融、守土固边、军民融合等生产生活实践中形成的先进典型精神和在本市行政区域内留存下来的遗址、遗迹、实物、纪念设施等", .byReference, "本条例执行", false⟩
theorem rule_5b6f965d9a34_38 (e : Evidence) :
    review check_5b6f965d9a34_38 e = expected check_5b6f965d9a34_38 ↔ applies check_5b6f965d9a34_38 e :=
  conclusion_iff check_5b6f965d9a34_38 e
example : tests check_5b6f965d9a34_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二条（节选）　羊卓雍错的保护、管理和利用等适用本条例。
直接适用与事项核对
-/
def check_0a781e34c219_2 : Rule :=
  ⟨none, "羊卓雍错的保护、管理和利用等", .direct, "本条例", false⟩
theorem rule_0a781e34c219_2 (e : Evidence) :
    review check_0a781e34c219_2 e = expected check_0a781e34c219_2 ↔ applies check_0a781e34c219_2 e :=
  conclusion_iff check_0a781e34c219_2 e
example : tests check_0a781e34c219_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
