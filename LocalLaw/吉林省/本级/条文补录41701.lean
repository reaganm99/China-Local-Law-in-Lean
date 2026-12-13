import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十九条（节选）　加强对林业有害生物天敌资源的保护，营造有利于林业有害生物天敌栖息的林分环境，抑制林业有害生物发生。
公共政策、机构分工与行政管理事项
-/
-- 核对生态政策中明确加强保护的对象。第一项取「林业有害生物天敌资源」这类主体或条件，第二项取「保护」这类对应事项。
def listedPair_49e360636412_29 (scope item : String) : Bool :=
  (["林业有害生物天敌资源"] : List String).contains scope && (["保护"] : List String).contains item
theorem rule_49e360636412_29 (s i : String) :
    listedPair_49e360636412_29 s i = true ↔ s ∈ (["林业有害生物天敌资源"] : List String) ∧ i ∈ (["保护"] : List String) := by
  simp only [listedPair_49e360636412_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_49e360636412_29 "林业有害生物天敌资源" "保护" = true := by decide
example : listedPair_49e360636412_29 "林业有害生物天敌资源" "保护" = true := by decide
example : listedPair_49e360636412_29 "林业有害生物天敌资源" "未列事项" = false := by decide
example : listedPair_49e360636412_29 "未列对象" "保护" = false := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第五十一条（节选）　本条例下列用语的含义是：（一）林木种子，是指林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等；
公共政策、机构分工与行政管理事项
-/
-- 仅列作为林木种植或繁殖材料时的定义举例。第一项取「林木种子」这类主体或条件，第二项取「籽粒」这类对应事项。
def listedPair_5ef15016643f_51 (scope item : String) : Bool :=
  (["林木种子"] : List String).contains scope && (["籽粒", "果实", "根", "茎", "苗", "芽", "叶", "花"] : List String).contains item
theorem rule_5ef15016643f_51 (s i : String) :
    listedPair_5ef15016643f_51 s i = true ↔ s ∈ (["林木种子"] : List String) ∧ i ∈ (["籽粒", "果实", "根", "茎", "苗", "芽", "叶", "花"] : List String) := by
  simp only [listedPair_5ef15016643f_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5ef15016643f_51 "林木种子" "籽粒" = true := by decide
example : listedPair_5ef15016643f_51 "林木种子" "花" = true := by decide
example : listedPair_5ef15016643f_51 "林木种子" "未列事项" = false := by decide
example : listedPair_5ef15016643f_51 "未列对象" "花" = false := by decide

end LocalLaw.Supplement
