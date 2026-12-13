import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第三条（节选）　沂蒙精神的基本内涵是党群同心、军民情深、水乳交融、生死与共。
公共服务的适用对象、机构任务与政策范围
-/
-- 基本内涵。第一项取「沂蒙精神」这类主体或条件，第二项取「党群同心」这类对应事项。
def listedPair_6418edba96e6_3 (scope item : String) : Bool :=
  (["沂蒙精神"] : List String).contains scope && (["党群同心", "军民情深", "水乳交融", "生死与共"] : List String).contains item
theorem rule_6418edba96e6_3 (s i : String) :
    listedPair_6418edba96e6_3 s i = true ↔ s ∈ (["沂蒙精神"] : List String) ∧ i ∈ (["党群同心", "军民情深", "水乳交融", "生死与共"] : List String) := by
  simp only [listedPair_6418edba96e6_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6418edba96e6_3 "沂蒙精神" "党群同心" = true := by decide
example : listedPair_6418edba96e6_3 "沂蒙精神" "生死与共" = true := by decide
example : listedPair_6418edba96e6_3 "沂蒙精神" "未列事项" = false := by decide
example : listedPair_6418edba96e6_3 "未列对象" "生死与共" = false := by decide

end LocalLaw.Supplement
