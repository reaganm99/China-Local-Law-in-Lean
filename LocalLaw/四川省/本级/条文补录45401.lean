import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第一条（节选）　根据《中华人民共和国渔业法》，结合四川实际，制定本办法。
地方立法依据及事项（链接取显示文字）
-/
-- 区分地方办法的上位依据和四川实际情况，档案链接仅取显示文字。第一项取「《中华人民共和国渔业法》」这类主体或条件，第二项取「制定本办法」这类对应事项。
def listedPair_9fa4ccb2e777_1 (scope item : String) : Bool :=
  (["《中华人民共和国渔业法》", "四川实际"] : List String).contains scope && (["制定本办法"] : List String).contains item
theorem rule_9fa4ccb2e777_1 (s i : String) :
    listedPair_9fa4ccb2e777_1 s i = true ↔ s ∈ (["《中华人民共和国渔业法》", "四川实际"] : List String) ∧ i ∈ (["制定本办法"] : List String) := by
  simp only [listedPair_9fa4ccb2e777_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9fa4ccb2e777_1 "《中华人民共和国渔业法》" "制定本办法" = true := by decide
example : listedPair_9fa4ccb2e777_1 "四川实际" "制定本办法" = true := by decide
example : listedPair_9fa4ccb2e777_1 "《中华人民共和国渔业法》" "未列事项" = false := by decide
example : listedPair_9fa4ccb2e777_1 "未列对象" "制定本办法" = false := by decide

end LocalLaw.Supplement
