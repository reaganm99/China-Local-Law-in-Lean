import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第三十六条（节选）　本条规定的农业植物检疫性有害生物名单包括国家农业植物检疫性有害生物名单和本省及其他省、自治区、直辖市补充农业植物检疫性有害生物名单。
条文明列的对象与对应事项
-/
-- 仅核对原条最后一款列明的两个名单来源。第一项取「本条规定的农业植物检疫性有害生物名单」这类主体或条件，第二项取「国家农业植物检疫性有害生物名单」这类对应事项。
def listedPair_d9e6a14006ed_36 (scope item : String) : Bool :=
  (["本条规定的农业植物检疫性有害生物名单"] : List String).contains scope && (["国家农业植物检疫性有害生物名单", "本省及其他省、自治区、直辖市补充农业植物检疫性有害生物名单"] : List String).contains item
theorem rule_d9e6a14006ed_36 (s i : String) :
    listedPair_d9e6a14006ed_36 s i = true ↔ s ∈ (["本条规定的农业植物检疫性有害生物名单"] : List String) ∧ i ∈ (["国家农业植物检疫性有害生物名单", "本省及其他省、自治区、直辖市补充农业植物检疫性有害生物名单"] : List String) := by
  simp only [listedPair_d9e6a14006ed_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9e6a14006ed_36 "本条规定的农业植物检疫性有害生物名单" "国家农业植物检疫性有害生物名单" = true := by decide
example : listedPair_d9e6a14006ed_36 "本条规定的农业植物检疫性有害生物名单" "本省及其他省、自治区、直辖市补充农业植物检疫性有害生物名单" = true := by decide
example : listedPair_d9e6a14006ed_36 "本条规定的农业植物检疫性有害生物名单" "未列事项" = false := by decide
example : listedPair_d9e6a14006ed_36 "未列对象" "本省及其他省、自治区、直辖市补充农业植物检疫性有害生物名单" = false := by decide

end LocalLaw.Supplement
