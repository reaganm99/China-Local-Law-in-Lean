import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十四条（节选）　禁止收购或者销售下列生鲜乳：（一）经检测不符合健康标准或者未经检疫合格的奶牛产的；
管理制度、保护对象和法定职责的列举范围
-/
-- 仅译第一项，奶牛被检测认定不符合健康标准或未经检疫合格时，禁止收购或销售该牛所产生鲜乳，初乳和其余情形另计。第一项取「收购」这类主体或条件，第二项取「经检测不符合健康标准」这类对应事项。
def listedPair_ebafe9aca48f_24 (scope item : String) : Bool :=
  (["收购", "销售"] : List String).contains scope && (["经检测不符合健康标准", "未经检疫合格"] : List String).contains item
theorem rule_ebafe9aca48f_24 (s i : String) :
    listedPair_ebafe9aca48f_24 s i = true ↔ s ∈ (["收购", "销售"] : List String) ∧ i ∈ (["经检测不符合健康标准", "未经检疫合格"] : List String) := by
  simp only [listedPair_ebafe9aca48f_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ebafe9aca48f_24 "收购" "经检测不符合健康标准" = true := by decide
example : listedPair_ebafe9aca48f_24 "销售" "未经检疫合格" = true := by decide
example : listedPair_ebafe9aca48f_24 "收购" "未列事项" = false := by decide
example : listedPair_ebafe9aca48f_24 "未列对象" "未经检疫合格" = false := by decide

end LocalLaw.Supplement
