import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第十一条（节选）　军事禁区、军事管理区的划定、撤销或者变更，依照《中华人民共和国军事设施保护法》和国家有关规定办理。
地方条文的公共服务对象和行政事项
-/
-- 仅列依照所引法律和国家有关规定办理的行政事项。第一项取「军事禁区」这类主体或条件，第二项取「划定」这类对应事项。
def listedPair_3aff882d0371_11 (scope item : String) : Bool :=
  (["军事禁区", "军事管理区"] : List String).contains scope && (["划定", "撤销", "变更"] : List String).contains item
theorem rule_3aff882d0371_11 (s i : String) :
    listedPair_3aff882d0371_11 s i = true ↔ s ∈ (["军事禁区", "军事管理区"] : List String) ∧ i ∈ (["划定", "撤销", "变更"] : List String) := by
  simp only [listedPair_3aff882d0371_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3aff882d0371_11 "军事禁区" "划定" = true := by decide
example : listedPair_3aff882d0371_11 "军事管理区" "变更" = true := by decide
example : listedPair_3aff882d0371_11 "军事禁区" "未列事项" = false := by decide
example : listedPair_3aff882d0371_11 "未列对象" "变更" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十一条（节选）　试验、示范、推广的种子、苗木和其他繁殖材料，必须事先经当地植物检疫机构检疫，查明确实不带植物检疫对象的，发给植物检疫证书后，方可进行试验、示范和推广。
地方条文的公共服务对象和行政事项
-/
-- 仅核对种子苗木等繁殖材料开展活动的事前证书要求，其他条件另计。第一项取「试验」这类主体或条件，第二项取「植物检疫证书」这类对应事项。
def listedPair_e3255757ff90_21 (scope item : String) : Bool :=
  (["试验", "示范", "推广"] : List String).contains scope && (["植物检疫证书"] : List String).contains item
theorem rule_e3255757ff90_21 (s i : String) :
    listedPair_e3255757ff90_21 s i = true ↔ s ∈ (["试验", "示范", "推广"] : List String) ∧ i ∈ (["植物检疫证书"] : List String) := by
  simp only [listedPair_e3255757ff90_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3255757ff90_21 "试验" "植物检疫证书" = true := by decide
example : listedPair_e3255757ff90_21 "推广" "植物检疫证书" = true := by decide
example : listedPair_e3255757ff90_21 "试验" "未列事项" = false := by decide
example : listedPair_e3255757ff90_21 "未列对象" "植物检疫证书" = false := by decide

end LocalLaw.Supplement
