import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十二条（节选）　畜禽养殖场因国土空间规划调整以及划定禁止养殖区，或者因畜禽散养密集区域整治，确需关闭或者搬迁的，依法予以补偿。
整治关闭搬迁的补偿分支
-/
-- 仅译因散养密集区域整治确需关闭或搬迁的依法补偿条件。
def appliesTo_84aaa05e14de_22 (livestockFarm denseAreaRemediation closureNecessary relocationNecessary : Bool) : Bool :=
  livestockFarm && denseAreaRemediation && (closureNecessary || relocationNecessary)
theorem rule_84aaa05e14de_22 : appliesTo_84aaa05e14de_22 true true false true = true ∧ appliesTo_84aaa05e14de_22 false true false true = false := by decide
example : appliesTo_84aaa05e14de_22 true true false true = true := by decide
example : appliesTo_84aaa05e14de_22 true true true false = true := by decide
example : appliesTo_84aaa05e14de_22 false true false true = false := by decide
example : appliesTo_84aaa05e14de_22 true false false true = false := by decide
example : appliesTo_84aaa05e14de_22 true true false false = false := by decide

end LocalLaw.Supplement
