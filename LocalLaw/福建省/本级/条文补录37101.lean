import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十四条（节选）　大会全体会议表决议案和决议、决定草案，有修正案的先表决修正案。
有修正案时的表决先后
-/
-- 对同一交付表决事项，以投票序号核对相关修正案是否先于原案。没有修正案不适用本分支。
def amendmentFirst_5c39907991c8_64 (related : Bool) (amendment main : Nat) : Bool :=
  related && decide (amendment < main)
theorem rule_5c39907991c8_64 : amendmentFirst_5c39907991c8_64 true 1 2 = true ∧ amendmentFirst_5c39907991c8_64 true 2 1 = false := by decide
example : amendmentFirst_5c39907991c8_64 true 1 2 = true := by decide
example : amendmentFirst_5c39907991c8_64 true 2 1 = false := by decide
example : amendmentFirst_5c39907991c8_64 true 1 1 = false := by decide
example : amendmentFirst_5c39907991c8_64 false 1 2 = false := by decide

end LocalLaw.Supplement
