import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第七十条（节选）　市地方性法规和市人民政府规章，在本市行政区域内适用。
本市两类规范的地域范围
-/
def route_38e1a8e9af7a_70 (localSource : String) (insideCity : Bool) : Option String :=
  if localSource ∈ ["市地方性法规", "市人民政府规章"] ∧ insideCity = true then some "在本市行政区域内适用" else none
theorem rule_38e1a8e9af7a_70 (s : String) (ok : Bool) :
    route_38e1a8e9af7a_70 s ok = some "在本市行政区域内适用" ↔ s ∈ ["市地方性法规", "市人民政府规章"] ∧ ok = true := by
  simp [route_38e1a8e9af7a_70]
example : route_38e1a8e9af7a_70 "市地方性法规" true = some "在本市行政区域内适用" := by decide
example : route_38e1a8e9af7a_70 "市人民政府规章" false = none := by decide
example : route_38e1a8e9af7a_70 "未列举对象" true = none := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第七十一条（节选）　市地方性法规的效力高于市政府规章。
本市法规与规章的效力位阶
-/
inductive Rank_38e1a8e9af7a_71 where
  | cityRegulation | governmentRule
  deriving DecidableEq
def higher_38e1a8e9af7a_71 (sameCity : Bool) (x y : Rank_38e1a8e9af7a_71) : Bool :=
  sameCity && x == .cityRegulation && y == .governmentRule
theorem rule_38e1a8e9af7a_71 (c : Bool) (x y : Rank_38e1a8e9af7a_71) :
    higher_38e1a8e9af7a_71 c x y = true ↔ c = true ∧ x = .cityRegulation ∧ y = .governmentRule := by
  simp [higher_38e1a8e9af7a_71, and_assoc]
example : higher_38e1a8e9af7a_71 true .cityRegulation .governmentRule = true := rfl
example : higher_38e1a8e9af7a_71 true .governmentRule .cityRegulation = false := rfl
example : higher_38e1a8e9af7a_71 false .cityRegulation .governmentRule = false := rfl

end LocalLaw.Supplement
