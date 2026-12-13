import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五十二条（节选）　市地方性法规的效力高于市人民政府规章。
本市法规与规章的效力位阶
-/
inductive Rank_00137d7bc0d4_52 where
  | cityRegulation | governmentRule
  deriving DecidableEq
def higher_00137d7bc0d4_52 (sameCity : Bool) (x y : Rank_00137d7bc0d4_52) : Bool :=
  sameCity && x == .cityRegulation && y == .governmentRule
theorem rule_00137d7bc0d4_52 (c : Bool) (x y : Rank_00137d7bc0d4_52) :
    higher_00137d7bc0d4_52 c x y = true ↔ c = true ∧ x = .cityRegulation ∧ y = .governmentRule := by
  simp [higher_00137d7bc0d4_52, and_assoc]
example : higher_00137d7bc0d4_52 true .cityRegulation .governmentRule = true := rfl
example : higher_00137d7bc0d4_52 true .governmentRule .cityRegulation = false := rfl
example : higher_00137d7bc0d4_52 false .cityRegulation .governmentRule = false := rfl

end LocalLaw.Supplement
