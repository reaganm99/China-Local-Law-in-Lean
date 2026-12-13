import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第十三条（节选）　在地质灾害危险区内禁止爆破、削坡、进行工程建设以及从事其他可能引发地质灾害的活动。
地方民生与行业管理的明确范围及对应职责
-/
-- 只译在划定危险区内的所列禁令。第一项取「地质灾害危险区」这类主体或条件，第二项取「削坡」这类对应事项。
def listedPair_fcf593e694bf_13 (scope item : String) : Bool :=
  (["地质灾害危险区"] : List String).contains scope && (["削坡", "进行工程建设"] : List String).contains item
theorem rule_fcf593e694bf_13 (s i : String) :
    listedPair_fcf593e694bf_13 s i = true ↔ s ∈ (["地质灾害危险区"] : List String) ∧ i ∈ (["削坡", "进行工程建设"] : List String) := by
  simp only [listedPair_fcf593e694bf_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fcf593e694bf_13 "地质灾害危险区" "削坡" = true := by decide
example : listedPair_fcf593e694bf_13 "地质灾害危险区" "进行工程建设" = true := by decide
example : listedPair_fcf593e694bf_13 "地质灾害危险区" "未列事项" = false := by decide
example : listedPair_fcf593e694bf_13 "未列对象" "进行工程建设" = false := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十五条（节选）　禁止在食品、饮料中掺入罂粟壳、罂粟籽、罂粟苗等毒品原植物。
地方民生与行业管理的明确范围及对应职责
-/
-- 只译所列物品中禁止掺入条列毒品原植物。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_e776f1680922_35 (scope item : String) : Bool :=
  (["食品", "饮料"] : List String).contains scope && (["毒品原植物"] : List String).contains item
theorem rule_e776f1680922_35 (s i : String) :
    listedPair_e776f1680922_35 s i = true ↔ s ∈ (["食品", "饮料"] : List String) ∧ i ∈ (["毒品原植物"] : List String) := by
  simp only [listedPair_e776f1680922_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e776f1680922_35 "食品" "毒品原植物" = true := by decide
example : listedPair_e776f1680922_35 "饮料" "毒品原植物" = true := by decide
example : listedPair_e776f1680922_35 "食品" "未列事项" = false := by decide
example : listedPair_e776f1680922_35 "未列对象" "毒品原植物" = false := by decide

end LocalLaw.Supplement
