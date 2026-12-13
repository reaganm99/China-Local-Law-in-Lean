import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第二十八条（节选）　集体合同期限一般为一至三年，专项集体合同另有规定的除外。
工资协商与集体合同的适用分支
-/
-- 只判断一般规则是否适用且满足。特别规定优先时不据此判断期限。
def ordinaryWindow_b260650b176f_28 (specialOverride : Bool) (months : Nat) : Bool :=
  !specialOverride && decide (12 ≤ months ∧ months ≤ 36)
theorem rule_b260650b176f_28 : ordinaryWindow_b260650b176f_28 false 12 = true ∧ ordinaryWindow_b260650b176f_28 true 24 = false := by decide
example : ordinaryWindow_b260650b176f_28 false 12 = true := by decide
example : ordinaryWindow_b260650b176f_28 false 36 = true := by decide
example : ordinaryWindow_b260650b176f_28 true 24 = false := by decide
example : ordinaryWindow_b260650b176f_28 false 11 = false := by decide
example : ordinaryWindow_b260650b176f_28 false 37 = false := by decide

end LocalLaw.Supplement
