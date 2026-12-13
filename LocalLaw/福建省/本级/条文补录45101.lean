import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第十七条（节选）　因物种保护、科学研究网捕、电子诱捕野生动物需办理特许猎捕证、狩猎证的，以及因科学研究、种群调控、疫源疫病监测或者其他特殊情况，确需在自然保护地、禁猎（渔）区、禁猎（渔）期猎捕国家重点保护野生动物、省重点保护野生动物和三有保护野生动物，应当在办理特许猎捕证、狩猎证时，向办理部门一并报告。
地方条文的公共服务对象和行政事项
-/
-- 限本条明列特殊情形下办理有关证件时的附随报告义务，不判定能否获准。第一项取「特许猎捕证」这类主体或条件，第二项取「向办理部门一并报告」这类对应事项。
def listedPair_428e7be28098_17 (scope item : String) : Bool :=
  (["特许猎捕证", "狩猎证"] : List String).contains scope && (["向办理部门一并报告"] : List String).contains item
theorem rule_428e7be28098_17 (s i : String) :
    listedPair_428e7be28098_17 s i = true ↔ s ∈ (["特许猎捕证", "狩猎证"] : List String) ∧ i ∈ (["向办理部门一并报告"] : List String) := by
  simp only [listedPair_428e7be28098_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_428e7be28098_17 "特许猎捕证" "向办理部门一并报告" = true := by decide
example : listedPair_428e7be28098_17 "狩猎证" "向办理部门一并报告" = true := by decide
example : listedPair_428e7be28098_17 "特许猎捕证" "未列事项" = false := by decide
example : listedPair_428e7be28098_17 "未列对象" "向办理部门一并报告" = false := by decide

end LocalLaw.Supplement
