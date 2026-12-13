import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十一条（节选）　试验区建立与国际国内贸易发展需求相适应的监管模式，优化贸易监管和许可要求，
地方条文中可独立核对的职责、事项和对象
-/
-- 应优化的监管与许可事项。第一项取「试验区」这类主体或条件，第二项取「贸易监管」这类对应事项。
def listedPair_8f1bbb8eef54_41 (scope item : String) : Bool :=
  (["试验区"] : List String).contains scope && (["贸易监管", "许可要求"] : List String).contains item
theorem rule_8f1bbb8eef54_41 (s i : String) :
    listedPair_8f1bbb8eef54_41 s i = true ↔ s ∈ (["试验区"] : List String) ∧ i ∈ (["贸易监管", "许可要求"] : List String) := by
  simp only [listedPair_8f1bbb8eef54_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8f1bbb8eef54_41 "试验区" "贸易监管" = true := by decide
example : listedPair_8f1bbb8eef54_41 "试验区" "许可要求" = true := by decide
example : listedPair_8f1bbb8eef54_41 "试验区" "未列事项" = false := by decide
example : listedPair_8f1bbb8eef54_41 "未列对象" "许可要求" = false := by decide

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第十五条（节选）　普及教育的主要内容包括国防历史和现状、国防法律法规、公民的国防权利和义务、
地方条文中可独立核对的职责、事项和对象
-/
-- 主要教育内容。第一项取「普及教育」这类主体或条件，第二项取「国防历史和现状」这类对应事项。
def listedPair_53433dbe71d5_15 (scope item : String) : Bool :=
  (["普及教育"] : List String).contains scope && (["国防历史和现状", "国防法律法规", "公民的国防权利和义务"] : List String).contains item
theorem rule_53433dbe71d5_15 (s i : String) :
    listedPair_53433dbe71d5_15 s i = true ↔ s ∈ (["普及教育"] : List String) ∧ i ∈ (["国防历史和现状", "国防法律法规", "公民的国防权利和义务"] : List String) := by
  simp only [listedPair_53433dbe71d5_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_53433dbe71d5_15 "普及教育" "国防历史和现状" = true := by decide
example : listedPair_53433dbe71d5_15 "普及教育" "公民的国防权利和义务" = true := by decide
example : listedPair_53433dbe71d5_15 "普及教育" "未列事项" = false := by decide
example : listedPair_53433dbe71d5_15 "未列对象" "公民的国防权利和义务" = false := by decide

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二条（节选）　本条例所称地质灾害，是指自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、
地方条文中可独立核对的职责、事项和对象
-/
-- 限自然因素或人为活动引发且危害人民生命财产安全的情形。第一项取「地质灾害」这类主体或条件，第二项取「山体崩塌」这类对应事项。
def listedPair_0f91cdb3f4e2_2 (scope item : String) : Bool :=
  (["地质灾害"] : List String).contains scope && (["山体崩塌"] : List String).contains item
theorem rule_0f91cdb3f4e2_2 (s i : String) :
    listedPair_0f91cdb3f4e2_2 s i = true ↔ s ∈ (["地质灾害"] : List String) ∧ i ∈ (["山体崩塌"] : List String) := by
  simp only [listedPair_0f91cdb3f4e2_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0f91cdb3f4e2_2 "地质灾害" "山体崩塌" = true := by decide
example : listedPair_0f91cdb3f4e2_2 "地质灾害" "山体崩塌" = true := by decide
example : listedPair_0f91cdb3f4e2_2 "地质灾害" "未列事项" = false := by decide
example : listedPair_0f91cdb3f4e2_2 "未列对象" "山体崩塌" = false := by decide

end LocalLaw.Supplement
