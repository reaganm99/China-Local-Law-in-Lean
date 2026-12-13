import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十三条（节选）　被征收房屋的建筑面积和用途，以房屋权属证书和房屋登记簿的记载为准。房屋权属证书与房屋登记簿记载不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。
房屋登记簿优先分支
-/
-- 限征收房屋面积与用途，权属证书与登记簿记载不一致且无证据证明登记簿确有错误。
def appliesTo_344b89e5164a_23 (recordsConflict registerErrorProved : Bool) : Bool :=
  recordsConflict && !registerErrorProved
theorem rule_344b89e5164a_23 : appliesTo_344b89e5164a_23 true false = true ∧ appliesTo_344b89e5164a_23 false false = false := by decide
example : appliesTo_344b89e5164a_23 true false = true := by decide
example : appliesTo_344b89e5164a_23 false false = false := by decide
example : appliesTo_344b89e5164a_23 true true = false := by decide

end LocalLaw.Supplement
