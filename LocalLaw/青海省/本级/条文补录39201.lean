import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十三条（节选）　常务委员会会议第一次审议地方性法规案，听取提案人的说明。
地方制度涉及的职责范围与受益对象
-/
-- 限常务委员会会议听取地方性法规案说明。第一项取「第一次审议」这类主体或条件，第二项取「提案人的说明」这类对应事项。
def listedPair_e847b4816944_33 (scope item : String) : Bool :=
  (["第一次审议"] : List String).contains scope && (["提案人的说明"] : List String).contains item
theorem rule_e847b4816944_33 (s i : String) :
    listedPair_e847b4816944_33 s i = true ↔ s ∈ (["第一次审议"] : List String) ∧ i ∈ (["提案人的说明"] : List String) := by
  simp only [listedPair_e847b4816944_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e847b4816944_33 "第一次审议" "提案人的说明" = true := by decide
example : listedPair_e847b4816944_33 "第一次审议" "提案人的说明" = true := by decide
example : listedPair_e847b4816944_33 "第一次审议" "未列事项" = false := by decide
example : listedPair_e847b4816944_33 "未列对象" "提案人的说明" = false := by decide

end LocalLaw.Supplement
