import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十六条（节选）　禁止非法猎捕、贩运、加工、贮存、销售旱獭和其他自然疫源地染疫动物及其制品。
公共服务及行政工作列举的职责
-/
-- 限本条对旱獭所列非法行为的禁令，其他对象另计。第一项取「旱獭」这类主体或条件，第二项取「非法猎捕」这类对应事项。
def listedPair_56fc0a052800_16 (scope item : String) : Bool :=
  (["旱獭"] : List String).contains scope && (["非法猎捕", "贩运", "加工", "贮存", "销售"] : List String).contains item
theorem rule_56fc0a052800_16 (s i : String) :
    listedPair_56fc0a052800_16 s i = true ↔ s ∈ (["旱獭"] : List String) ∧ i ∈ (["非法猎捕", "贩运", "加工", "贮存", "销售"] : List String) := by
  simp only [listedPair_56fc0a052800_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_56fc0a052800_16 "旱獭" "非法猎捕" = true := by decide
example : listedPair_56fc0a052800_16 "旱獭" "销售" = true := by decide
example : listedPair_56fc0a052800_16 "旱獭" "未列事项" = false := by decide
example : listedPair_56fc0a052800_16 "未列对象" "销售" = false := by decide

end LocalLaw.Supplement
