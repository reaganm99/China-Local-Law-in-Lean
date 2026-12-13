import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六十九条（节选）　市地方性法规和市人民政府规章，在本市行政区域内适用。
本市两类规范的地域范围
-/
def route_3ecba978946f_69 (localSource : String) (insideCity : Bool) : Option String :=
  if localSource ∈ ["市地方性法规", "市人民政府规章"] ∧ insideCity = true then some "在本市行政区域内适用" else none
theorem rule_3ecba978946f_69 (s : String) (ok : Bool) :
    route_3ecba978946f_69 s ok = some "在本市行政区域内适用" ↔ s ∈ ["市地方性法规", "市人民政府规章"] ∧ ok = true := by
  simp [route_3ecba978946f_69]
example : route_3ecba978946f_69 "市地方性法规" true = some "在本市行政区域内适用" := by decide
example : route_3ecba978946f_69 "市人民政府规章" false = none := by decide
example : route_3ecba978946f_69 "未列举对象" true = none := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第七十条（节选）　市地方性法规的效力高于市人民政府规章。
本市法规与规章的效力位阶
-/
inductive Rank_3ecba978946f_70 where
  | cityRegulation | governmentRule
  deriving DecidableEq
def higher_3ecba978946f_70 (sameCity : Bool) (x y : Rank_3ecba978946f_70) : Bool :=
  sameCity && x == .cityRegulation && y == .governmentRule
theorem rule_3ecba978946f_70 (c : Bool) (x y : Rank_3ecba978946f_70) :
    higher_3ecba978946f_70 c x y = true ↔ c = true ∧ x = .cityRegulation ∧ y = .governmentRule := by
  simp [higher_3ecba978946f_70, and_assoc]
example : higher_3ecba978946f_70 true .cityRegulation .governmentRule = true := rfl
example : higher_3ecba978946f_70 true .governmentRule .cityRegulation = false := rfl
example : higher_3ecba978946f_70 false .cityRegulation .governmentRule = false := rfl

end LocalLaw.Supplement
