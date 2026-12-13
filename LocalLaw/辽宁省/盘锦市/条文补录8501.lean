import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第二条（节选）　本条例适用于本市城镇规划区内城镇绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_31bcd5be220a_2 : Rule :=
  ⟨none, "本市城镇规划区内城镇绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_31bcd5be220a_2 (e : Evidence) :
    review check_31bcd5be220a_2 e = expected check_31bcd5be220a_2 ↔ applies check_31bcd5be220a_2 e :=
  conclusion_iff check_31bcd5be220a_2 e
example : tests check_31bcd5be220a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第三十六条（节选）　抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建设活动，不适用本条例。
排除适用与事项核对
-/
def check_8dc7d9afe504_36 : Rule :=
  ⟨none, "抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建设活动", .exclude, "本条例", false⟩
theorem rule_8dc7d9afe504_36 (e : Evidence) :
    review check_8dc7d9afe504_36 e = expected check_8dc7d9afe504_36 ↔ applies check_8dc7d9afe504_36 e :=
  conclusion_iff check_8dc7d9afe504_36 e
example : tests check_8dc7d9afe504_36 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二条（节选）　在本市行政区域和管辖海域内从事气象灾害防御活动，适用本条例。
直接适用与事项核对
-/
def check_5f91d40d7d95_2 : Rule :=
  ⟨none, "在本市行政区域和管辖海域内从事气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_5f91d40d7d95_2 (e : Evidence) :
    review check_5f91d40d7d95_2 e = expected check_5f91d40d7d95_2 ↔ applies check_5f91d40d7d95_2 e :=
  conclusion_iff check_5f91d40d7d95_2 e
example : tests check_5f91d40d7d95_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
