import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十二条（节选）　发生林业检疫性有害生物危害时，由林业生产经营者在当地人民政府支持指导下负责除治。
适用对象与法定事项的地方条文列举
-/
-- 只列首句林业检疫性有害生物危害发生时在当地政府支持指导下的责任，特定区域另计。第一项取「林业生产经营者」这类主体或条件，第二项取「负责除治」这类对应事项。
def listedPair_cdf282c000bd_32 (scope item : String) : Bool :=
  (["林业生产经营者"] : List String).contains scope && (["负责除治"] : List String).contains item
theorem rule_cdf282c000bd_32 (s i : String) :
    listedPair_cdf282c000bd_32 s i = true ↔ s ∈ (["林业生产经营者"] : List String) ∧ i ∈ (["负责除治"] : List String) := by
  simp only [listedPair_cdf282c000bd_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cdf282c000bd_32 "林业生产经营者" "负责除治" = true := by decide
example : listedPair_cdf282c000bd_32 "林业生产经营者" "负责除治" = true := by decide
example : listedPair_cdf282c000bd_32 "林业生产经营者" "未列事项" = false := by decide
example : listedPair_cdf282c000bd_32 "未列对象" "负责除治" = false := by decide

end LocalLaw.Supplement
