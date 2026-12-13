import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本办法。
地方立法依据及事项（链接取显示文字）
-/
-- 本省办法的两项制定依据，档案链接仅取显示文字。第一项取「《中华人民共和国道路交通安全法》」这类主体或条件，第二项取「制定本办法」这类对应事项。
def listedPair_aef7a980b8d3_1 (scope item : String) : Bool :=
  (["《中华人民共和国道路交通安全法》", "《中华人民共和国道路交通安全法实施条例》"] : List String).contains scope && (["制定本办法"] : List String).contains item
theorem rule_aef7a980b8d3_1 (s i : String) :
    listedPair_aef7a980b8d3_1 s i = true ↔ s ∈ (["《中华人民共和国道路交通安全法》", "《中华人民共和国道路交通安全法实施条例》"] : List String) ∧ i ∈ (["制定本办法"] : List String) := by
  simp only [listedPair_aef7a980b8d3_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_aef7a980b8d3_1 "《中华人民共和国道路交通安全法》" "制定本办法" = true := by decide
example : listedPair_aef7a980b8d3_1 "《中华人民共和国道路交通安全法实施条例》" "制定本办法" = true := by decide
example : listedPair_aef7a980b8d3_1 "《中华人民共和国道路交通安全法》" "未列事项" = false := by decide
example : listedPair_aef7a980b8d3_1 "未列对象" "制定本办法" = false := by decide

end LocalLaw.Supplement
