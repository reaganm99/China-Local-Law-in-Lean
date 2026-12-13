import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第二条（节选）　国防教育是使公民增强国防观念和忧患意识,掌握基本的国防知识
地方条文中可独立核对的职责、事项和对象
-/
-- 教育目的。第一项取「国防教育」这类主体或条件，第二项取「增强国防观念和忧患意识」这类对应事项。
def listedPair_1cba9b5b6430_2 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["增强国防观念和忧患意识", "掌握基本的国防知识"] : List String).contains item
theorem rule_1cba9b5b6430_2 (s i : String) :
    listedPair_1cba9b5b6430_2 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["增强国防观念和忧患意识", "掌握基本的国防知识"] : List String) := by
  simp only [listedPair_1cba9b5b6430_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1cba9b5b6430_2 "国防教育" "增强国防观念和忧患意识" = true := by decide
example : listedPair_1cba9b5b6430_2 "国防教育" "掌握基本的国防知识" = true := by decide
example : listedPair_1cba9b5b6430_2 "国防教育" "未列事项" = false := by decide
example : listedPair_1cba9b5b6430_2 "未列对象" "掌握基本的国防知识" = false := by decide

end LocalLaw.Supplement
