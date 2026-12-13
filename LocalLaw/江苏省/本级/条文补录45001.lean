import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第二十一条（节选）　人民防空通信、警报等设施，平时应当为抢险救灾及应对突发事件服务。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅译民防设施平时服务用途。第一项取「平时」这类主体或条件，第二项取「抢险救灾」这类对应事项。
def listedPair_51d89eaec1fd_21 (scope item : String) : Bool :=
  (["平时"] : List String).contains scope && (["抢险救灾", "应对突发事件"] : List String).contains item
theorem rule_51d89eaec1fd_21 (s i : String) :
    listedPair_51d89eaec1fd_21 s i = true ↔ s ∈ (["平时"] : List String) ∧ i ∈ (["抢险救灾", "应对突发事件"] : List String) := by
  simp only [listedPair_51d89eaec1fd_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_51d89eaec1fd_21 "平时" "抢险救灾" = true := by decide
example : listedPair_51d89eaec1fd_21 "平时" "应对突发事件" = true := by decide
example : listedPair_51d89eaec1fd_21 "平时" "未列事项" = false := by decide
example : listedPair_51d89eaec1fd_21 "未列对象" "应对突发事件" = false := by decide

end LocalLaw.Supplement
