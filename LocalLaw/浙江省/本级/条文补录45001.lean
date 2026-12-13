import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第二十条（节选）　在海塘保护范围内，禁止从事影响海塘安全的爆破、打井、采石、取土、挖砂、挖塘、开矿等活动。
地方民生与行业管理的明确范围及对应职责
-/
-- 只核对在该范围内影响海塘安全的列举活动所受禁令。第一项取「海塘保护范围」这类主体或条件，第二项取「打井」这类对应事项。
def listedPair_6ee22d207577_20 (scope item : String) : Bool :=
  (["海塘保护范围"] : List String).contains scope && (["打井", "采石", "取土", "挖砂", "挖塘", "开矿"] : List String).contains item
theorem rule_6ee22d207577_20 (s i : String) :
    listedPair_6ee22d207577_20 s i = true ↔ s ∈ (["海塘保护范围"] : List String) ∧ i ∈ (["打井", "采石", "取土", "挖砂", "挖塘", "开矿"] : List String) := by
  simp only [listedPair_6ee22d207577_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6ee22d207577_20 "海塘保护范围" "打井" = true := by decide
example : listedPair_6ee22d207577_20 "海塘保护范围" "开矿" = true := by decide
example : listedPair_6ee22d207577_20 "海塘保护范围" "未列事项" = false := by decide
example : listedPair_6ee22d207577_20 "未列对象" "开矿" = false := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第十六条（节选）　禁止在食品、烟草制品、电子烟油等物品中添加罂粟、大麻等毒品原植物、种子及其非法制品；
地方民生与行业管理的明确范围及对应职责
-/
-- 第一项禁止添加的对象限条文所列原植物及其种子和非法制品。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_45cded9256a2_16 (scope item : String) : Bool :=
  (["食品", "烟草制品", "电子烟油"] : List String).contains scope && (["毒品原植物", "种子", "非法制品"] : List String).contains item
theorem rule_45cded9256a2_16 (s i : String) :
    listedPair_45cded9256a2_16 s i = true ↔ s ∈ (["食品", "烟草制品", "电子烟油"] : List String) ∧ i ∈ (["毒品原植物", "种子", "非法制品"] : List String) := by
  simp only [listedPair_45cded9256a2_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_45cded9256a2_16 "食品" "毒品原植物" = true := by decide
example : listedPair_45cded9256a2_16 "电子烟油" "非法制品" = true := by decide
example : listedPair_45cded9256a2_16 "食品" "未列事项" = false := by decide
example : listedPair_45cded9256a2_16 "未列对象" "非法制品" = false := by decide

end LocalLaw.Supplement
