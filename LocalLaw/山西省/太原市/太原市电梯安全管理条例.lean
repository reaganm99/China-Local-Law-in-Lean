import Std

/- 《太原市电梯安全管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
-/

namespace LocalLaw.«山西省».«太原市».«太原市电梯安全管理条例»

/- 原文
第十八条　电梯使用单位是指实际行使电梯使用管理权的单位。符合下列情形之一的为电梯使用单位：
（一）新安装未移交所有权人的，建设单位是电梯使用单位；
（二）所有权人自行管理的，所有权人为电梯使用单位，电梯属于多个所有权人共有且自行管理的，共有人还应当书面约定电梯管理的实际负责人；
（三）所有权人以出租、出借等方式转移含有电梯的场所使用权的，所有权人为电梯使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
（四）所有权人委托物业服务人、维护保养单位或者其他管理人管理电梯的，受托人为电梯使用单位。
除上述情形之外无法确定电梯使用单位的，电梯所在地乡（镇）人民政府、街道办事处应当指导、协调和督促所有权人确定电梯使用单位。
未确定使用单位的电梯不得投入使用。
-/

/- 出租、出借等移转场所使用权时认定电梯使用单位。移转含电梯场所使用权时默认由所有权人担任，法律另有规定或者当事人另有约定的，从其规定或者约定 -/
def transferUsesDefaultOwner (legalException specialAgreement : Bool) : Bool :=
  !(legalException || specialAgreement)

theorem transferWithLegalExceptionHasNoDefault (specialAgreement : Bool) :
    transferUsesDefaultOwner true specialAgreement = false := by
  rfl

example : transferUsesDefaultOwner false false = true := by decide
example : transferUsesDefaultOwner false true = false := by decide

/- 原文
第二十五条　经业主共同决定，住宅专项维修资金可以用于住宅电梯的更新、改造、修理；未缴存住宅专项维修资金或者专项维修资金余额不足的，电梯更新、改造、修理所需费用由业主协商承担、自行筹集或者续交该专项维修资金后申请使用。
-/

/- 住宅电梯更新、改造、修理的维修资金条件。业主共同决定后可以使用住宅专项维修资金，未缴存或者余额不足时适用费用筹措途径 -/
def canUseExistingRepairFunds (ownersDecided deposited sufficientBalance : Bool) : Bool :=
  (ownersDecided && deposited) && sufficientBalance

theorem insufficientBalanceBlocksDirectUse (ownersDecided deposited : Bool) :
    canUseExistingRepairFunds ownersDecided deposited false = false := by
  simp [canUseExistingRepairFunds]

example : canUseExistingRepairFunds true true true = true := by decide
example : canUseExistingRepairFunds true true false = false := by decide
example : canUseExistingRepairFunds false true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市电梯安全管理条例»
