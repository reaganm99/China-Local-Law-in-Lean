import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十五条（节选）　房屋配送的地下室，或者其他按照房产测量规范不计算建筑面积的部分，由登记机构将其记载于权属登记簿中房屋权利人名下，并在《房屋所有权证书》附记栏中注明。
附记的房屋部分与办理要求
-/
-- 其他部分按房产测量规范核实。登记在权利人名下与房屋所有权证书附记均须完成。
def appliesTo_9305dbd0e8f0_15 (attachedBasement otherExcludedFloorArea registeredForOwner certificateNoted : Bool) : Bool :=
  (attachedBasement || otherExcludedFloorArea) && registeredForOwner && certificateNoted
theorem rule_9305dbd0e8f0_15 : appliesTo_9305dbd0e8f0_15 false true true true = true ∧ appliesTo_9305dbd0e8f0_15 false false true true = false := by decide
example : appliesTo_9305dbd0e8f0_15 false true true true = true := by decide
example : appliesTo_9305dbd0e8f0_15 true false true true = true := by decide
example : appliesTo_9305dbd0e8f0_15 false false true true = false := by decide
example : appliesTo_9305dbd0e8f0_15 false true false true = false := by decide
example : appliesTo_9305dbd0e8f0_15 false true true false = false := by decide

end LocalLaw.Supplement
