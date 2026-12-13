import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第二十九条（节选）　驻赣武装警察森林部队执行森林火灾扑救任务，由省人民政府森林防火指挥机构统一调动，并接受火灾发生地森林防火指挥机构的统一指挥。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅译森林火灾扑救职责，前者统一调动，后者统一指挥。第一项取「驻赣武装警察森林部队」这类主体或条件，第二项取「省人民政府森林防火指挥机构」这类对应事项。
def listedPair_06fceebdb4c2_29 (scope item : String) : Bool :=
  (["驻赣武装警察森林部队"] : List String).contains scope && (["省人民政府森林防火指挥机构", "火灾发生地森林防火指挥机构"] : List String).contains item
theorem rule_06fceebdb4c2_29 (s i : String) :
    listedPair_06fceebdb4c2_29 s i = true ↔ s ∈ (["驻赣武装警察森林部队"] : List String) ∧ i ∈ (["省人民政府森林防火指挥机构", "火灾发生地森林防火指挥机构"] : List String) := by
  simp only [listedPair_06fceebdb4c2_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06fceebdb4c2_29 "驻赣武装警察森林部队" "省人民政府森林防火指挥机构" = true := by decide
example : listedPair_06fceebdb4c2_29 "驻赣武装警察森林部队" "火灾发生地森林防火指挥机构" = true := by decide
example : listedPair_06fceebdb4c2_29 "驻赣武装警察森林部队" "未列事项" = false := by decide
example : listedPair_06fceebdb4c2_29 "未列对象" "火灾发生地森林防火指挥机构" = false := by decide

end LocalLaw.Supplement
