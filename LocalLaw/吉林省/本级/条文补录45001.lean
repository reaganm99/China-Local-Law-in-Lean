import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第十四条（节选）　禁止在食品中添加罂粟壳（籽、苗）等毒品原植物及其非法制品。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅指本条所列原植物及其非法制品，不得添加到食品。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_d544f69c1a05_14 (scope item : String) : Bool :=
  (["食品"] : List String).contains scope && (["毒品原植物", "非法制品"] : List String).contains item
theorem rule_d544f69c1a05_14 (s i : String) :
    listedPair_d544f69c1a05_14 s i = true ↔ s ∈ (["食品"] : List String) ∧ i ∈ (["毒品原植物", "非法制品"] : List String) := by
  simp only [listedPair_d544f69c1a05_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d544f69c1a05_14 "食品" "毒品原植物" = true := by decide
example : listedPair_d544f69c1a05_14 "食品" "非法制品" = true := by decide
example : listedPair_d544f69c1a05_14 "食品" "未列事项" = false := by decide
example : listedPair_d544f69c1a05_14 "未列对象" "非法制品" = false := by decide

end LocalLaw.Supplement
