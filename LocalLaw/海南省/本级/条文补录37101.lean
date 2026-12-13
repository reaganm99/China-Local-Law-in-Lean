import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第四十条（节选）　交付表决的议案，如果有相关修正案的，先表决修正案。
有修正案时的表决先后
-/
-- 对同一交付表决事项，以投票序号核对相关修正案是否先于原案。没有修正案不适用本分支。
def amendmentFirst_03894ebd38e9_40 (related : Bool) (amendment main : Nat) : Bool :=
  related && decide (amendment < main)
theorem rule_03894ebd38e9_40 : amendmentFirst_03894ebd38e9_40 true 1 2 = true ∧ amendmentFirst_03894ebd38e9_40 true 2 1 = false := by decide
example : amendmentFirst_03894ebd38e9_40 true 1 2 = true := by decide
example : amendmentFirst_03894ebd38e9_40 true 2 1 = false := by decide
example : amendmentFirst_03894ebd38e9_40 true 1 1 = false := by decide
example : amendmentFirst_03894ebd38e9_40 false 1 2 = false := by decide

end LocalLaw.Supplement
