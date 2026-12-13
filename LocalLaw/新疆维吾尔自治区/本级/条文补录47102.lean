import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十二条（节选）　具有火灾、爆炸危险的场所必须采取相应的防火、防爆、防静电、防泄漏等消防技术措施，
条款中的公民权益与法定事项
-/
-- 仅核对条文所列危险场所须采取的消防措施类别，作业方法、适用性及后句义务另计。第一项取「火灾」这类主体或条件，第二项取「防火」这类对应事项。
def listedPair_a2e0db76f97d_32 (scope item : String) : Bool :=
  (["火灾", "爆炸"] : List String).contains scope && (["防火", "防爆", "防静电", "防泄漏"] : List String).contains item
theorem rule_a2e0db76f97d_32 (s i : String) :
    listedPair_a2e0db76f97d_32 s i = true ↔ s ∈ (["火灾", "爆炸"] : List String) ∧ i ∈ (["防火", "防爆", "防静电", "防泄漏"] : List String) := by
  simp only [listedPair_a2e0db76f97d_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a2e0db76f97d_32 "火灾" "防火" = true := by decide
example : listedPair_a2e0db76f97d_32 "爆炸" "防泄漏" = true := by decide
example : listedPair_a2e0db76f97d_32 "火灾" "未列事项" = false := by decide
example : listedPair_a2e0db76f97d_32 "未列对象" "防泄漏" = false := by decide

end LocalLaw.Supplement
