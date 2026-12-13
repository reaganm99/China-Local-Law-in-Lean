import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第十四条（节选）　禁止在配套工程保护范围内实施影响工程运行、危害工程安全和供水安全的爆破、打井、采矿、取土、采石、采砂、钻探、挖塘、挖沟等行为。
地方民生与行业管理的明确范围及对应职责
-/
-- 限影响工程运行、危害工程安全和供水安全的相应行为，危害事实外部认定。第一项取「配套工程保护范围」这类主体或条件，第二项取「打井」这类对应事项。
def listedPair_2d3df403292f_14 (scope item : String) : Bool :=
  (["配套工程保护范围"] : List String).contains scope && (["打井", "采矿", "取土", "采石", "采砂", "钻探", "挖塘", "挖沟"] : List String).contains item
theorem rule_2d3df403292f_14 (s i : String) :
    listedPair_2d3df403292f_14 s i = true ↔ s ∈ (["配套工程保护范围"] : List String) ∧ i ∈ (["打井", "采矿", "取土", "采石", "采砂", "钻探", "挖塘", "挖沟"] : List String) := by
  simp only [listedPair_2d3df403292f_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2d3df403292f_14 "配套工程保护范围" "打井" = true := by decide
example : listedPair_2d3df403292f_14 "配套工程保护范围" "挖沟" = true := by decide
example : listedPair_2d3df403292f_14 "配套工程保护范围" "未列事项" = false := by decide
example : listedPair_2d3df403292f_14 "未列对象" "挖沟" = false := by decide

end LocalLaw.Supplement
