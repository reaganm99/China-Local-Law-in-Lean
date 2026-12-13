import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第十九条（节选）　通信、广播、电视系统，应当根据人民防空通信警报保障计划，
条款中的公民权益与法定事项
-/
-- 仅译原文三类系统制定方案所依据的计划名称，不涉及具体安排。第一项取「通信」这类主体或条件，第二项取「人民防空通信警报保障计划」这类对应事项。
def listedPair_73200ebca73d_19 (scope item : String) : Bool :=
  (["通信", "广播", "电视"] : List String).contains scope && (["人民防空通信警报保障计划"] : List String).contains item
theorem rule_73200ebca73d_19 (s i : String) :
    listedPair_73200ebca73d_19 s i = true ↔ s ∈ (["通信", "广播", "电视"] : List String) ∧ i ∈ (["人民防空通信警报保障计划"] : List String) := by
  simp only [listedPair_73200ebca73d_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_73200ebca73d_19 "通信" "人民防空通信警报保障计划" = true := by decide
example : listedPair_73200ebca73d_19 "电视" "人民防空通信警报保障计划" = true := by decide
example : listedPair_73200ebca73d_19 "通信" "未列事项" = false := by decide
example : listedPair_73200ebca73d_19 "未列对象" "人民防空通信警报保障计划" = false := by decide

end LocalLaw.Supplement
