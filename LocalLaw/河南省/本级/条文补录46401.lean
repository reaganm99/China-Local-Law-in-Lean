import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第三条（节选）　预防、发现、监控、制止违法犯罪行为，维护公共安全的活动。
条文明列的对象与对应事项
-/
-- 只译技防定义所列的三类任务，不涉及技术内容。第一项取「预防」这类主体或条件，第二项取「违法犯罪行为」这类对应事项。
def listedPair_c5560bdb8e23_3 (scope item : String) : Bool :=
  (["预防", "发现", "制止"] : List String).contains scope && (["违法犯罪行为"] : List String).contains item
theorem rule_c5560bdb8e23_3 (s i : String) :
    listedPair_c5560bdb8e23_3 s i = true ↔ s ∈ (["预防", "发现", "制止"] : List String) ∧ i ∈ (["违法犯罪行为"] : List String) := by
  simp only [listedPair_c5560bdb8e23_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c5560bdb8e23_3 "预防" "违法犯罪行为" = true := by decide
example : listedPair_c5560bdb8e23_3 "制止" "违法犯罪行为" = true := by decide
example : listedPair_c5560bdb8e23_3 "预防" "未列事项" = false := by decide
example : listedPair_c5560bdb8e23_3 "未列对象" "违法犯罪行为" = false := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十一条（节选）　属于农业转基因生物的农产品，应当按照农业转基因生物安全管理的有关规定进行标识。
条文明列的对象与对应事项
-/
-- 仅核对所列农产品适用的标识规定来源，分类由外部给定。第一项取「属于农业转基因生物的农产品」这类主体或条件，第二项取「农业转基因生物安全管理的有关规定」这类对应事项。
def listedPair_b94ffa642ef2_31 (scope item : String) : Bool :=
  (["属于农业转基因生物的农产品"] : List String).contains scope && (["农业转基因生物安全管理的有关规定"] : List String).contains item
theorem rule_b94ffa642ef2_31 (s i : String) :
    listedPair_b94ffa642ef2_31 s i = true ↔ s ∈ (["属于农业转基因生物的农产品"] : List String) ∧ i ∈ (["农业转基因生物安全管理的有关规定"] : List String) := by
  simp only [listedPair_b94ffa642ef2_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b94ffa642ef2_31 "属于农业转基因生物的农产品" "农业转基因生物安全管理的有关规定" = true := by decide
example : listedPair_b94ffa642ef2_31 "属于农业转基因生物的农产品" "农业转基因生物安全管理的有关规定" = true := by decide
example : listedPair_b94ffa642ef2_31 "属于农业转基因生物的农产品" "未列事项" = false := by decide
example : listedPair_b94ffa642ef2_31 "未列对象" "农业转基因生物安全管理的有关规定" = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十二条（节选）　发现信息线索的，及时向公安机关、国家安全机关或者有关部门报告。
条文明列的对象与对应事项
-/
-- 仅译网格管理人员须及时报告的可选接收机关，其他义务另计。第一项取「发现信息线索」这类主体或条件，第二项取「公安机关」这类对应事项。
def listedPair_0534e4eb8b9b_32 (scope item : String) : Bool :=
  (["发现信息线索"] : List String).contains scope && (["公安机关", "国家安全机关", "有关部门"] : List String).contains item
theorem rule_0534e4eb8b9b_32 (s i : String) :
    listedPair_0534e4eb8b9b_32 s i = true ↔ s ∈ (["发现信息线索"] : List String) ∧ i ∈ (["公安机关", "国家安全机关", "有关部门"] : List String) := by
  simp only [listedPair_0534e4eb8b9b_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0534e4eb8b9b_32 "发现信息线索" "公安机关" = true := by decide
example : listedPair_0534e4eb8b9b_32 "发现信息线索" "有关部门" = true := by decide
example : listedPair_0534e4eb8b9b_32 "发现信息线索" "未列事项" = false := by decide
example : listedPair_0534e4eb8b9b_32 "未列对象" "有关部门" = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十六条（节选）　应对处置恐怖事件，各级反恐怖主义工作领导机构应当成立由有关部门参加的指挥机构，实行指挥长负责制。
条文明列的对象与对应事项
-/
-- 限应对处置恐怖事件时设立机构及负责制两项组织要求。第一项取「反恐怖主义工作领导机构」这类主体或条件，第二项取「成立由有关部门参加的指挥机构」这类对应事项。
def listedPair_0534e4eb8b9b_36 (scope item : String) : Bool :=
  (["反恐怖主义工作领导机构"] : List String).contains scope && (["成立由有关部门参加的指挥机构", "实行指挥长负责制"] : List String).contains item
theorem rule_0534e4eb8b9b_36 (s i : String) :
    listedPair_0534e4eb8b9b_36 s i = true ↔ s ∈ (["反恐怖主义工作领导机构"] : List String) ∧ i ∈ (["成立由有关部门参加的指挥机构", "实行指挥长负责制"] : List String) := by
  simp only [listedPair_0534e4eb8b9b_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0534e4eb8b9b_36 "反恐怖主义工作领导机构" "成立由有关部门参加的指挥机构" = true := by decide
example : listedPair_0534e4eb8b9b_36 "反恐怖主义工作领导机构" "实行指挥长负责制" = true := by decide
example : listedPair_0534e4eb8b9b_36 "反恐怖主义工作领导机构" "未列事项" = false := by decide
example : listedPair_0534e4eb8b9b_36 "未列对象" "实行指挥长负责制" = false := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十八条（节选）　禁止违反规定开具麻醉药品、精神药品的处方或者使用证明。
条文明列的对象与对应事项
-/
-- 两类药品均不得违反规定开具所列两类文书，未违反开具规定的情形不在本句判断中。第一项取「麻醉药品」这类主体或条件，第二项取「处方」这类对应事项。
def listedPair_cfdbd5f9f651_18 (scope item : String) : Bool :=
  (["麻醉药品", "精神药品"] : List String).contains scope && (["处方", "使用证明"] : List String).contains item
theorem rule_cfdbd5f9f651_18 (s i : String) :
    listedPair_cfdbd5f9f651_18 s i = true ↔ s ∈ (["麻醉药品", "精神药品"] : List String) ∧ i ∈ (["处方", "使用证明"] : List String) := by
  simp only [listedPair_cfdbd5f9f651_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cfdbd5f9f651_18 "麻醉药品" "处方" = true := by decide
example : listedPair_cfdbd5f9f651_18 "精神药品" "使用证明" = true := by decide
example : listedPair_cfdbd5f9f651_18 "麻醉药品" "未列事项" = false := by decide
example : listedPair_cfdbd5f9f651_18 "未列对象" "使用证明" = false := by decide

end LocalLaw.Supplement
