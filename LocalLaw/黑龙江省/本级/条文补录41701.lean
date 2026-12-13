import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十条（节选）　现役军人的国防教育，按中国人民解放军总政治部规定的国防教育大纲进行。
公共政策、机构分工与行政管理事项
-/
-- 该类对象教育应依照的大纲。第一项取「现役军人」这类主体或条件，第二项取「国防教育大纲」这类对应事项。
def listedPair_6a34983e078d_10 (scope item : String) : Bool :=
  (["现役军人"] : List String).contains scope && (["国防教育大纲"] : List String).contains item
theorem rule_6a34983e078d_10 (s i : String) :
    listedPair_6a34983e078d_10 s i = true ↔ s ∈ (["现役军人"] : List String) ∧ i ∈ (["国防教育大纲"] : List String) := by
  simp only [listedPair_6a34983e078d_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6a34983e078d_10 "现役军人" "国防教育大纲" = true := by decide
example : listedPair_6a34983e078d_10 "现役军人" "国防教育大纲" = true := by decide
example : listedPair_6a34983e078d_10 "现役军人" "未列事项" = false := by decide
example : listedPair_6a34983e078d_10 "未列对象" "国防教育大纲" = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第九条（节选）　采供血机构分为血液中心、中心血站、基层血站或中心血库，其职责是:\（一）血液的采集、分离、储存、包装、运输;\（二）血液的统一检测和质量管理;\（三）供应本区域内的临床用血;\（四）输血医学科学的研究和技术指导。
公共政策、机构分工与行政管理事项
-/
-- 仅核对机构分类。第一项取「采供血机构」这类主体或条件，第二项取「血液中心」这类对应事项。
def listedPair_0bad8bc0616e_9 (scope item : String) : Bool :=
  (["采供血机构"] : List String).contains scope && (["血液中心", "中心血站", "基层血站", "中心血库"] : List String).contains item
theorem rule_0bad8bc0616e_9 (s i : String) :
    listedPair_0bad8bc0616e_9 s i = true ↔ s ∈ (["采供血机构"] : List String) ∧ i ∈ (["血液中心", "中心血站", "基层血站", "中心血库"] : List String) := by
  simp only [listedPair_0bad8bc0616e_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0bad8bc0616e_9 "采供血机构" "血液中心" = true := by decide
example : listedPair_0bad8bc0616e_9 "采供血机构" "中心血库" = true := by decide
example : listedPair_0bad8bc0616e_9 "采供血机构" "未列事项" = false := by decide
example : listedPair_0bad8bc0616e_9 "未列对象" "中心血库" = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十二条（节选）　动员和组织农民无偿献血。在应急情况下，组织农民献血，采供血机构可视其交通、食宿、误工情况给予适当补贴。
公共政策、机构分工与行政管理事项
-/
-- 限应急组织农民献血情形，三项为酌情补贴考虑因素。第一项取「交通」这类主体或条件，第二项取「适当补贴」这类对应事项。
def listedPair_0bad8bc0616e_22 (scope item : String) : Bool :=
  (["交通", "食宿", "误工"] : List String).contains scope && (["适当补贴"] : List String).contains item
theorem rule_0bad8bc0616e_22 (s i : String) :
    listedPair_0bad8bc0616e_22 s i = true ↔ s ∈ (["交通", "食宿", "误工"] : List String) ∧ i ∈ (["适当补贴"] : List String) := by
  simp only [listedPair_0bad8bc0616e_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0bad8bc0616e_22 "交通" "适当补贴" = true := by decide
example : listedPair_0bad8bc0616e_22 "误工" "适当补贴" = true := by decide
example : listedPair_0bad8bc0616e_22 "交通" "未列事项" = false := by decide
example : listedPair_0bad8bc0616e_22 "未列对象" "适当补贴" = false := by decide

end LocalLaw.Supplement
