import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三十七条（节选）　县级以上植物保护、动物防疫机构应当针对现代农业园区特点做好动植物疫病疫情监测、预警和防控工作，推行统防统治，减少危险性动植物疫病危害。
地方民生与行业管理的明确范围及对应职责
-/
-- 限县级以上机构按职责就现代农业园区动植物疫病疫情开展的公共管理工作。第一项取「植物保护」这类主体或条件，第二项取「监测」这类对应事项。
def listedPair_959e08de7261_37 (scope item : String) : Bool :=
  (["植物保护", "动物防疫"] : List String).contains scope && (["监测", "预警", "防控"] : List String).contains item
theorem rule_959e08de7261_37 (s i : String) :
    listedPair_959e08de7261_37 s i = true ↔ s ∈ (["植物保护", "动物防疫"] : List String) ∧ i ∈ (["监测", "预警", "防控"] : List String) := by
  simp only [listedPair_959e08de7261_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_959e08de7261_37 "植物保护" "监测" = true := by decide
example : listedPair_959e08de7261_37 "动物防疫" "防控" = true := by decide
example : listedPair_959e08de7261_37 "植物保护" "未列事项" = false := by decide
example : listedPair_959e08de7261_37 "未列对象" "防控" = false := by decide

end LocalLaw.Supplement
