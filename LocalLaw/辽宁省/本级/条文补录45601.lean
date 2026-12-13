import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第十六条（节选）　石油勘探开发应当防止放射性物质对环境的污染。
公共服务及行政工作列举的职责
-/
-- 前者为应防止的污染来源，后者为保护对象，仅译首句防污责任。第一项取「石油勘探开发」这类主体或条件，第二项取「放射性物质」这类对应事项。
def listedPair_3003a132e844_16 (scope item : String) : Bool :=
  (["石油勘探开发"] : List String).contains scope && (["放射性物质", "环境"] : List String).contains item
theorem rule_3003a132e844_16 (s i : String) :
    listedPair_3003a132e844_16 s i = true ↔ s ∈ (["石油勘探开发"] : List String) ∧ i ∈ (["放射性物质", "环境"] : List String) := by
  simp only [listedPair_3003a132e844_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3003a132e844_16 "石油勘探开发" "放射性物质" = true := by decide
example : listedPair_3003a132e844_16 "石油勘探开发" "环境" = true := by decide
example : listedPair_3003a132e844_16 "石油勘探开发" "未列事项" = false := by decide
example : listedPair_3003a132e844_16 "未列对象" "环境" = false := by decide

end LocalLaw.Supplement
