import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第十九条（节选）　开展国防教育可以利用爱国主义教育基地、民兵、预备役训练中心、革命历史纪念馆(址)、烈士陵园、体育馆和部队荣誉室、民兵活动室等场所进行。
公共政策、机构分工与行政管理事项
-/
-- 仅列可利用的部分公共场所。第一项取「国防教育」这类主体或条件，第二项取「爱国主义教育基地」这类对应事项。
def listedPair_53433dbe71d5_19 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["爱国主义教育基地", "革命历史纪念馆(址)", "烈士陵园", "体育馆"] : List String).contains item
theorem rule_53433dbe71d5_19 (s i : String) :
    listedPair_53433dbe71d5_19 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["爱国主义教育基地", "革命历史纪念馆(址)", "烈士陵园", "体育馆"] : List String) := by
  simp only [listedPair_53433dbe71d5_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_53433dbe71d5_19 "国防教育" "爱国主义教育基地" = true := by decide
example : listedPair_53433dbe71d5_19 "国防教育" "体育馆" = true := by decide
example : listedPair_53433dbe71d5_19 "国防教育" "未列事项" = false := by decide
example : listedPair_53433dbe71d5_19 "未列对象" "体育馆" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十三条（节选）　自治区支持种子企业与科研机构、高等学校在育种关键共性技术创新、优异基因挖掘、新种质创制、新品种培育等方面开展联合攻关，建立以市场为导向、保障安全、利益共享、风险共担的产学研相结合的创新合作机制。
公共政策、机构分工与行政管理事项
-/
-- 自治区支持联合攻关的参与者。第一项取「种子企业」这类主体或条件，第二项取「科研机构」这类对应事项。
def listedPair_4d2536d2ddb1_13 (scope item : String) : Bool :=
  (["种子企业"] : List String).contains scope && (["科研机构", "高等学校"] : List String).contains item
theorem rule_4d2536d2ddb1_13 (s i : String) :
    listedPair_4d2536d2ddb1_13 s i = true ↔ s ∈ (["种子企业"] : List String) ∧ i ∈ (["科研机构", "高等学校"] : List String) := by
  simp only [listedPair_4d2536d2ddb1_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4d2536d2ddb1_13 "种子企业" "科研机构" = true := by decide
example : listedPair_4d2536d2ddb1_13 "种子企业" "高等学校" = true := by decide
example : listedPair_4d2536d2ddb1_13 "种子企业" "未列事项" = false := by decide
example : listedPair_4d2536d2ddb1_13 "未列对象" "高等学校" = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第七条（节选）　自治区加强与其他省、自治区、直辖市的禁毒协作，建立健全禁毒情报信息互通、数据资源共享、执法联动等工作机制。
公共政策、机构分工与行政管理事项
-/
-- 跨行政区协作的对象和事项。第一项取「其他省」这类主体或条件，第二项取「禁毒协作」这类对应事项。
def listedPair_2931ddd6b3a4_7 (scope item : String) : Bool :=
  (["其他省", "自治区", "直辖市"] : List String).contains scope && (["禁毒协作"] : List String).contains item
theorem rule_2931ddd6b3a4_7 (s i : String) :
    listedPair_2931ddd6b3a4_7 s i = true ↔ s ∈ (["其他省", "自治区", "直辖市"] : List String) ∧ i ∈ (["禁毒协作"] : List String) := by
  simp only [listedPair_2931ddd6b3a4_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2931ddd6b3a4_7 "其他省" "禁毒协作" = true := by decide
example : listedPair_2931ddd6b3a4_7 "直辖市" "禁毒协作" = true := by decide
example : listedPair_2931ddd6b3a4_7 "其他省" "未列事项" = false := by decide
example : listedPair_2931ddd6b3a4_7 "未列对象" "禁毒协作" = false := by decide

end LocalLaw.Supplement
