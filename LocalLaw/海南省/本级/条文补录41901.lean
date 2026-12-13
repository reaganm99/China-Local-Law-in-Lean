import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第八条（节选）　森林、林木、林地的经营单位和个人按照谁经营、谁负责的原则，承担其经营范围内的森林防火责任；
地方条文中可独立核对的职责、事项和对象
-/
-- 经营单位和个人按谁经营谁负责承担相应责任。第一项取「森林」这类主体或条件，第二项取「森林防火责任」这类对应事项。
def listedPair_e9152350f818_8 (scope item : String) : Bool :=
  (["森林", "林木", "林地"] : List String).contains scope && (["森林防火责任"] : List String).contains item
theorem rule_e9152350f818_8 (s i : String) :
    listedPair_e9152350f818_8 s i = true ↔ s ∈ (["森林", "林木", "林地"] : List String) ∧ i ∈ (["森林防火责任"] : List String) := by
  simp only [listedPair_e9152350f818_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e9152350f818_8 "森林" "森林防火责任" = true := by decide
example : listedPair_e9152350f818_8 "林地" "森林防火责任" = true := by decide
example : listedPair_e9152350f818_8 "森林" "未列事项" = false := by decide
example : listedPair_e9152350f818_8 "未列对象" "森林防火责任" = false := by decide

end LocalLaw.Supplement
