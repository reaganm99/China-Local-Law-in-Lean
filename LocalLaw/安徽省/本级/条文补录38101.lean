import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十二条（节选）　自贸试验区服务和融入长三角一体化发展、长江经济带发展、中部地区崛起和“一带一路”建设，加强各自贸试验区之间的对接联动，发挥对区域经济发展的示范引领和辐射带动作用。
区域协作及地方政策中明确对应的对象与事项
-/
-- 服务和融入的发展方向。第一项取「自贸试验区」这类主体或条件，第二项取「长三角一体化发展」这类对应事项。
def listedPair_9698b9dfea35_52 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["长三角一体化发展", "长江经济带发展", "中部地区崛起", "“一带一路”建设"] : List String).contains item
theorem rule_9698b9dfea35_52 (s i : String) :
    listedPair_9698b9dfea35_52 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["长三角一体化发展", "长江经济带发展", "中部地区崛起", "“一带一路”建设"] : List String) := by
  simp only [listedPair_9698b9dfea35_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9698b9dfea35_52 "自贸试验区" "长三角一体化发展" = true := by decide
example : listedPair_9698b9dfea35_52 "自贸试验区" "“一带一路”建设" = true := by decide
example : listedPair_9698b9dfea35_52 "自贸试验区" "未列事项" = false := by decide
example : listedPair_9698b9dfea35_52 "未列对象" "“一带一路”建设" = false := by decide

end LocalLaw.Supplement
