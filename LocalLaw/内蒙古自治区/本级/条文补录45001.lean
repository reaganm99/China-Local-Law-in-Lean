import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十八条（节选）　禁止在食品和食品添加剂中添加罂粟壳、罂粟籽、罂粟苗等毒品原植物及其种子、幼苗或者其他含有毒品成分的物质。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅译首句禁止添加的原植物及其种子和幼苗。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_ebdd3694c9a4_18 (scope item : String) : Bool :=
  (["食品", "食品添加剂"] : List String).contains scope && (["毒品原植物", "种子", "幼苗"] : List String).contains item
theorem rule_ebdd3694c9a4_18 (s i : String) :
    listedPair_ebdd3694c9a4_18 s i = true ↔ s ∈ (["食品", "食品添加剂"] : List String) ∧ i ∈ (["毒品原植物", "种子", "幼苗"] : List String) := by
  simp only [listedPair_ebdd3694c9a4_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ebdd3694c9a4_18 "食品" "毒品原植物" = true := by decide
example : listedPair_ebdd3694c9a4_18 "食品添加剂" "幼苗" = true := by decide
example : listedPair_ebdd3694c9a4_18 "食品" "未列事项" = false := by decide
example : listedPair_ebdd3694c9a4_18 "未列对象" "幼苗" = false := by decide

end LocalLaw.Supplement
