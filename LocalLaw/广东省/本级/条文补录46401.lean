import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十一条（节选）　对应当进行预防免疫的实验动物,依照《中华人民共和国动物防疫法》的规定实施预防免疫。
条文明列的对象与对应事项
-/
-- 仅核对本款转引的依据，是否属于规定范围由外部确认。第一项取「应当进行预防免疫的实验动物」这类主体或条件，第二项取「《中华人民共和国动物防疫法》」这类对应事项。
def listedPair_ffc39548f648_21 (scope item : String) : Bool :=
  (["应当进行预防免疫的实验动物"] : List String).contains scope && (["《中华人民共和国动物防疫法》"] : List String).contains item
theorem rule_ffc39548f648_21 (s i : String) :
    listedPair_ffc39548f648_21 s i = true ↔ s ∈ (["应当进行预防免疫的实验动物"] : List String) ∧ i ∈ (["《中华人民共和国动物防疫法》"] : List String) := by
  simp only [listedPair_ffc39548f648_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_21 "应当进行预防免疫的实验动物" "《中华人民共和国动物防疫法》" = true := by decide
example : listedPair_ffc39548f648_21 "应当进行预防免疫的实验动物" "《中华人民共和国动物防疫法》" = true := by decide
example : listedPair_ffc39548f648_21 "应当进行预防免疫的实验动物" "未列事项" = false := by decide
example : listedPair_ffc39548f648_21 "未列对象" "《中华人民共和国动物防疫法》" = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十六条（节选）　从事实验动物基因工程研究的，应当符合国家对基因工程安全管理的要求。
条文明列的对象与对应事项
-/
-- 限该条义务的适用范围和转引的管理规范，不判断技术条件。第一项取「从事实验动物基因工程研究」这类主体或条件，第二项取「国家对基因工程安全管理的要求」这类对应事项。
def listedPair_ffc39548f648_26 (scope item : String) : Bool :=
  (["从事实验动物基因工程研究"] : List String).contains scope && (["国家对基因工程安全管理的要求"] : List String).contains item
theorem rule_ffc39548f648_26 (s i : String) :
    listedPair_ffc39548f648_26 s i = true ↔ s ∈ (["从事实验动物基因工程研究"] : List String) ∧ i ∈ (["国家对基因工程安全管理的要求"] : List String) := by
  simp only [listedPair_ffc39548f648_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_26 "从事实验动物基因工程研究" "国家对基因工程安全管理的要求" = true := by decide
example : listedPair_ffc39548f648_26 "从事实验动物基因工程研究" "国家对基因工程安全管理的要求" = true := by decide
example : listedPair_ffc39548f648_26 "从事实验动物基因工程研究" "未列事项" = false := by decide
example : listedPair_ffc39548f648_26 "未列对象" "国家对基因工程安全管理的要求" = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第五十一条（节选）　（三）实验动物伦理，是指在实验动物生产、使用活动中，人对实验动物的伦理态度和伦理行为规范，主要包括尊重实验动物生命价值、权利福利，
条文明列的对象与对应事项
-/
-- 只核对第三项明示的两个伦理层面，限定于条文中的生产、使用活动。第一项取「实验动物伦理」这类主体或条件，第二项取「伦理态度」这类对应事项。
def listedPair_ffc39548f648_51 (scope item : String) : Bool :=
  (["实验动物伦理"] : List String).contains scope && (["伦理态度", "伦理行为规范"] : List String).contains item
theorem rule_ffc39548f648_51 (s i : String) :
    listedPair_ffc39548f648_51 s i = true ↔ s ∈ (["实验动物伦理"] : List String) ∧ i ∈ (["伦理态度", "伦理行为规范"] : List String) := by
  simp only [listedPair_ffc39548f648_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffc39548f648_51 "实验动物伦理" "伦理态度" = true := by decide
example : listedPair_ffc39548f648_51 "实验动物伦理" "伦理行为规范" = true := by decide
example : listedPair_ffc39548f648_51 "实验动物伦理" "未列事项" = false := by decide
example : listedPair_ffc39548f648_51 "未列对象" "伦理行为规范" = false := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十七条（节选）　并依法、合理使用农药，使岭南中药材的农药残留等指标符合质量标准。
条文明列的对象与对应事项
-/
-- 仅译岭南中药材种植者防治病虫害时使用农药的法律与合理性要求，药物选择、方法及合格认定不在此项。第一项取「使用农药」这类主体或条件，第二项取「依法」这类对应事项。
def listedPair_9a527fc6e3f4_37 (scope item : String) : Bool :=
  (["使用农药"] : List String).contains scope && (["依法", "合理"] : List String).contains item
theorem rule_9a527fc6e3f4_37 (s i : String) :
    listedPair_9a527fc6e3f4_37 s i = true ↔ s ∈ (["使用农药"] : List String) ∧ i ∈ (["依法", "合理"] : List String) := by
  simp only [listedPair_9a527fc6e3f4_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9a527fc6e3f4_37 "使用农药" "依法" = true := by decide
example : listedPair_9a527fc6e3f4_37 "使用农药" "合理" = true := by decide
example : listedPair_9a527fc6e3f4_37 "使用农药" "未列事项" = false := by decide
example : listedPair_9a527fc6e3f4_37 "未列对象" "合理" = false := by decide

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第五条（节选）　测绘活动涉及国家秘密、军事设施的，应当遵守国家秘密、军事设施管理方面的有关规定。
条文明列的对象与对应事项
-/
-- 仅译测绘活动触及相应事项须遵守该方面管理规定的两类情形。第一项取「测绘活动」这类主体或条件，第二项取「国家秘密」这类对应事项。
def listedPair_ba3a17fc959b_5 (scope item : String) : Bool :=
  (["测绘活动"] : List String).contains scope && (["国家秘密", "军事设施"] : List String).contains item
theorem rule_ba3a17fc959b_5 (s i : String) :
    listedPair_ba3a17fc959b_5 s i = true ↔ s ∈ (["测绘活动"] : List String) ∧ i ∈ (["国家秘密", "军事设施"] : List String) := by
  simp only [listedPair_ba3a17fc959b_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba3a17fc959b_5 "测绘活动" "国家秘密" = true := by decide
example : listedPair_ba3a17fc959b_5 "测绘活动" "军事设施" = true := by decide
example : listedPair_ba3a17fc959b_5 "测绘活动" "未列事项" = false := by decide
example : listedPair_ba3a17fc959b_5 "未列对象" "军事设施" = false := by decide

end LocalLaw.Supplement
