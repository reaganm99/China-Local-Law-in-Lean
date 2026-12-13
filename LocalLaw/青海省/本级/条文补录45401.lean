import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第一条（节选）　为了实施《中华人民共和国招标投标法》，结合本省实际，制定本办法。
地方立法依据及事项（链接取显示文字）
-/
-- 列明地方办法的实施对象和本省情况，档案链接仅取显示文字。第一项取「《中华人民共和国招标投标法》」这类主体或条件，第二项取「制定本办法」这类对应事项。
def listedPair_d9776e78a871_1 (scope item : String) : Bool :=
  (["《中华人民共和国招标投标法》", "本省实际"] : List String).contains scope && (["制定本办法"] : List String).contains item
theorem rule_d9776e78a871_1 (s i : String) :
    listedPair_d9776e78a871_1 s i = true ↔ s ∈ (["《中华人民共和国招标投标法》", "本省实际"] : List String) ∧ i ∈ (["制定本办法"] : List String) := by
  simp only [listedPair_d9776e78a871_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9776e78a871_1 "《中华人民共和国招标投标法》" "制定本办法" = true := by decide
example : listedPair_d9776e78a871_1 "本省实际" "制定本办法" = true := by decide
example : listedPair_d9776e78a871_1 "《中华人民共和国招标投标法》" "未列事项" = false := by decide
example : listedPair_d9776e78a871_1 "未列对象" "制定本办法" = false := by decide

end LocalLaw.Supplement
