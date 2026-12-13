import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十三条（节选）　禁止在食品、烟草制品、电子烟油等物品中添加罂粟、大麻等毒品原植物、种子、幼苗或者相关非法制品，禁止非法添加国家规定管制的麻醉药品、精神药品或者易制毒化学品。
地方条文的公共服务对象和行政事项
-/
-- 仅列对应商品禁止添加条文所指原植物、种子或幼苗的要求。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_cb6b65fc9be5_13 (scope item : String) : Bool :=
  (["食品", "烟草制品", "电子烟油"] : List String).contains scope && (["毒品原植物", "种子", "幼苗"] : List String).contains item
theorem rule_cb6b65fc9be5_13 (s i : String) :
    listedPair_cb6b65fc9be5_13 s i = true ↔ s ∈ (["食品", "烟草制品", "电子烟油"] : List String) ∧ i ∈ (["毒品原植物", "种子", "幼苗"] : List String) := by
  simp only [listedPair_cb6b65fc9be5_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb6b65fc9be5_13 "食品" "毒品原植物" = true := by decide
example : listedPair_cb6b65fc9be5_13 "电子烟油" "幼苗" = true := by decide
example : listedPair_cb6b65fc9be5_13 "食品" "未列事项" = false := by decide
example : listedPair_cb6b65fc9be5_13 "未列对象" "幼苗" = false := by decide

end LocalLaw.Supplement
