import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十五条（节选）　从事梅毒、淋病、麻风病、血吸虫病、疟疾、丝虫病、包虫病、肺结核病的专业防治机构应当按照规定定期向所在地卫生防疫机构报告汇总的疫情。
地方行政责任与适用对象的列举
-/
-- 限首句所列各病种的专业防治机构按规定承担的汇总报告责任。第一项取「梅毒」这类主体或条件，第二项取「定期向所在地卫生防疫机构报告汇总的疫情」这类对应事项。
def listedPair_2393661c19f3_25 (scope item : String) : Bool :=
  (["梅毒", "淋病", "麻风病", "血吸虫病", "疟疾", "丝虫病", "包虫病", "肺结核病"] : List String).contains scope && (["定期向所在地卫生防疫机构报告汇总的疫情"] : List String).contains item
theorem rule_2393661c19f3_25 (s i : String) :
    listedPair_2393661c19f3_25 s i = true ↔ s ∈ (["梅毒", "淋病", "麻风病", "血吸虫病", "疟疾", "丝虫病", "包虫病", "肺结核病"] : List String) ∧ i ∈ (["定期向所在地卫生防疫机构报告汇总的疫情"] : List String) := by
  simp only [listedPair_2393661c19f3_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2393661c19f3_25 "梅毒" "定期向所在地卫生防疫机构报告汇总的疫情" = true := by decide
example : listedPair_2393661c19f3_25 "肺结核病" "定期向所在地卫生防疫机构报告汇总的疫情" = true := by decide
example : listedPair_2393661c19f3_25 "梅毒" "未列事项" = false := by decide
example : listedPair_2393661c19f3_25 "未列对象" "定期向所在地卫生防疫机构报告汇总的疫情" = false := by decide

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三条（节选）　农业技术是指应用于种植业、林业、畜牧业、渔业的科研成果和实用技术，包括：（一）良种繁育、栽培、肥料施用和养殖技术；
地方行政责任与适用对象的列举
-/
-- 仅核对农业技术定义的应用行业与成果类别，不作具体技术认定。第一项取「种植业」这类主体或条件，第二项取「科研成果」这类对应事项。
def listedPair_ca67efd60384_3 (scope item : String) : Bool :=
  (["种植业", "林业", "畜牧业", "渔业"] : List String).contains scope && (["科研成果", "实用技术"] : List String).contains item
theorem rule_ca67efd60384_3 (s i : String) :
    listedPair_ca67efd60384_3 s i = true ↔ s ∈ (["种植业", "林业", "畜牧业", "渔业"] : List String) ∧ i ∈ (["科研成果", "实用技术"] : List String) := by
  simp only [listedPair_ca67efd60384_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca67efd60384_3 "种植业" "科研成果" = true := by decide
example : listedPair_ca67efd60384_3 "渔业" "实用技术" = true := by decide
example : listedPair_ca67efd60384_3 "种植业" "未列事项" = false := by decide
example : listedPair_ca67efd60384_3 "未列对象" "实用技术" = false := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十四条（节选）　医疗机构因应急用血需临时采集血液的，应当符合国家有关医疗机构临床用血管理规定，并确保采血用血安全。
地方行政责任与适用对象的列举
-/
-- 仅限医疗机构因应急用血需临时采集血液的管理与安全责任。第一项取「医疗机构」这类主体或条件，第二项取「符合国家有关医疗机构临床用血管理规定」这类对应事项。
def listedPair_1d40a7474914_24 (scope item : String) : Bool :=
  (["医疗机构"] : List String).contains scope && (["符合国家有关医疗机构临床用血管理规定", "确保采血用血安全"] : List String).contains item
theorem rule_1d40a7474914_24 (s i : String) :
    listedPair_1d40a7474914_24 s i = true ↔ s ∈ (["医疗机构"] : List String) ∧ i ∈ (["符合国家有关医疗机构临床用血管理规定", "确保采血用血安全"] : List String) := by
  simp only [listedPair_1d40a7474914_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1d40a7474914_24 "医疗机构" "符合国家有关医疗机构临床用血管理规定" = true := by decide
example : listedPair_1d40a7474914_24 "医疗机构" "确保采血用血安全" = true := by decide
example : listedPair_1d40a7474914_24 "医疗机构" "未列事项" = false := by decide
example : listedPair_1d40a7474914_24 "未列对象" "确保采血用血安全" = false := by decide

end LocalLaw.Supplement
