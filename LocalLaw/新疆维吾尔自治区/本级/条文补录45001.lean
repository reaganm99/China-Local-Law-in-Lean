import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十七条（节选）　禁止在食品、食品添加剂、烟草制品、电子烟油等物品中添加罂粟、古柯植物、大麻植物等毒品原植物、种子及其非法制品；
地方民生与行业管理的明确范围及对应职责
-/
-- 限所列原植物及其种子和非法制品不得添加至上述物品。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_2931ddd6b3a4_17 (scope item : String) : Bool :=
  (["食品", "食品添加剂", "烟草制品", "电子烟油"] : List String).contains scope && (["毒品原植物", "种子", "非法制品"] : List String).contains item
theorem rule_2931ddd6b3a4_17 (s i : String) :
    listedPair_2931ddd6b3a4_17 s i = true ↔ s ∈ (["食品", "食品添加剂", "烟草制品", "电子烟油"] : List String) ∧ i ∈ (["毒品原植物", "种子", "非法制品"] : List String) := by
  simp only [listedPair_2931ddd6b3a4_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2931ddd6b3a4_17 "食品" "毒品原植物" = true := by decide
example : listedPair_2931ddd6b3a4_17 "电子烟油" "非法制品" = true := by decide
example : listedPair_2931ddd6b3a4_17 "食品" "未列事项" = false := by decide
example : listedPair_2931ddd6b3a4_17 "未列对象" "非法制品" = false := by decide

end LocalLaw.Supplement
