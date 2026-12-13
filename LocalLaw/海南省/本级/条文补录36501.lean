import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十二条（节选）　有两个以上（含两个）集体合同可以适用时，除集体合同有特别约定外，优先适用对劳动者更为有利的集体合同。
工资协商与集体合同的适用分支
-/
-- 优惠程度由外部按劳动者利益比较。仅核无特别约定的一般优先规则。
def preferredContract_c4ae13643224_32 (applicableCount : Nat) (specialAgreement moreFavourable : Bool) : Bool :=
  decide (2 ≤ applicableCount) && !specialAgreement && moreFavourable
theorem rule_c4ae13643224_32 : preferredContract_c4ae13643224_32 2 false true = true ∧ preferredContract_c4ae13643224_32 1 false true = false := by decide
example : preferredContract_c4ae13643224_32 2 false true = true := by decide
example : preferredContract_c4ae13643224_32 1 false true = false := by decide
example : preferredContract_c4ae13643224_32 2 true true = false := by decide
example : preferredContract_c4ae13643224_32 2 false false = false := by decide

end LocalLaw.Supplement
