import Std

/- 《青岛市城市公有房产管理暂行办法》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市城市公有房产管理暂行办法»

/- 原文
第二十条　承租人要求分立承租名义，必须有正当理由，且承租的房屋具备分立承租的条件，方可提出申请，经房产出租单位审查同意后，得以签订新的租赁合同。
承租人要求变更承租名义，须经房产出租单位审查同意后，方可办理变更承租名义手续。
-/

/- 第二十条第一款。承租人须有正当理由且房屋具备分立承租条件方可提出申请，签订新合同还须出租单位审查同意。 -/
def mayApplyForSplitLease (hasJustification premisesEligible : Bool) : Bool :=
  hasJustification && premisesEligible

def maySignSplitLease (hasJustification premisesEligible lessorApproved : Bool) : Bool :=
  mayApplyForSplitLease hasJustification premisesEligible && lessorApproved

theorem maySignSplitLease_of_eligibleAndApproved
    (hasJustification premisesEligible lessorApproved : Bool)
    (hEligible : mayApplyForSplitLease hasJustification premisesEligible = true)
    (hApproved : lessorApproved = true) :
    maySignSplitLease hasJustification premisesEligible lessorApproved = true := by
  simp [maySignSplitLease, hEligible, hApproved]

example : maySignSplitLease true true true = true := by decide
example : maySignSplitLease true true false = false := by decide
example : maySignSplitLease true false true = false := by decide

/- 原文
第二十三条　承租人有下列情形之一者，房产出租单位有权解除租赁合同，收回房屋：
(一)未经批准将承租的房屋转租、转让他人使用者；
(二)不按租赁合同规定的用途使用房屋者；
(三)无正当理由拖欠租金达六个月以上，或将承租的房屋连续闲置一年以上者
。
4.  房屋的使用和维修
-/

/- 第二十三条第一至三项。出租单位可因未经批准转租或转让、违反合同约定用途、无正当理由欠租达六个月，或连续闲置达一年而解除合同并收回房屋。 -/
def mayTerminateAndRecover
    (subletOrTransferred approved usedContraryToLease arrearsJustified : Bool)
    (arrearsMonths consecutiveIdleMonths : Nat) : Bool :=
  (subletOrTransferred && !approved) || usedContraryToLease ||
    (!arrearsJustified && decide (6 ≤ arrearsMonths)) ||
    decide (12 ≤ consecutiveIdleMonths)

theorem mayTerminateAndRecover_of_idleTwelveMonths
    (subletOrTransferred approved usedContraryToLease arrearsJustified : Bool)
    (arrearsMonths consecutiveIdleMonths : Nat)
    (hIdle : 12 ≤ consecutiveIdleMonths) :
    mayTerminateAndRecover subletOrTransferred approved usedContraryToLease
      arrearsJustified arrearsMonths consecutiveIdleMonths = true := by
  simp [mayTerminateAndRecover, hIdle]

example : mayTerminateAndRecover false false false false 6 0 = true := by decide
example : mayTerminateAndRecover false false false true 6 11 = false := by decide
example : mayTerminateAndRecover false false false true 0 12 = true := by decide

end LocalLaw.«山东省».«青岛市».«青岛市城市公有房产管理暂行办法»
