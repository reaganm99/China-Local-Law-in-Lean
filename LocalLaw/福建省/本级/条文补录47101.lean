import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十五条（节选）　按照需求导向、任务牵引、突出重点、军民兼容的要求，
条款中的公民权益与法定事项
-/
-- 仅列原文中四项并列原则，适用主体和任务由外部确定，不涉及实施方式。第一项取「要求」这类主体或条件，第二项取「需求导向」这类对应事项。
def listedPair_d3a595e3c30e_25 (scope item : String) : Bool :=
  (["要求"] : List String).contains scope && (["需求导向", "任务牵引", "突出重点", "军民兼容"] : List String).contains item
theorem rule_d3a595e3c30e_25 (s i : String) :
    listedPair_d3a595e3c30e_25 s i = true ↔ s ∈ (["要求"] : List String) ∧ i ∈ (["需求导向", "任务牵引", "突出重点", "军民兼容"] : List String) := by
  simp only [listedPair_d3a595e3c30e_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d3a595e3c30e_25 "要求" "需求导向" = true := by decide
example : listedPair_d3a595e3c30e_25 "要求" "军民兼容" = true := by decide
example : listedPair_d3a595e3c30e_25 "要求" "未列事项" = false := by decide
example : listedPair_d3a595e3c30e_25 "未列对象" "军民兼容" = false := by decide

end LocalLaw.Supplement
