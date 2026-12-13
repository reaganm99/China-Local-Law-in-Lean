import Std

/- 《吉林市物业管理条例》
吉林市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612824c167670e
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市物业管理条例»

/- 原文
第十六条　业主大会会议决定事项可以采用集体讨论，也可以采用书面征求意见的方式，并实行投票表决；但是，应当有物业管理区域内专有部分占建筑物总面积过半数的业主且占总人数过半数的业主参加。
住宅物业的业主（物业买受人）投票权按套计算，每套住宅计一票。
非住宅物业的业主（物业买受人）投票权按建筑面积计算，100平方米以下（含本数）的有一票投票权，每超过100平方米再计一票。
-/

/- 业主大会参加门槛。参加会议的业主所代表的专有部分面积和业主人数须分别超过各自总数的一半。 -/
def ownersMeetingParticipation (area totalArea owners totalOwners : Nat) : Bool :=
  decide (totalArea < 2 * area) && decide (totalOwners < 2 * owners)

theorem ownersMeetingRejectsEitherShortfall (area totalArea owners totalOwners : Nat)
    (shortfall : 2 * area ≤ totalArea ∨ 2 * owners ≤ totalOwners) :
    ownersMeetingParticipation area totalArea owners totalOwners = false := by
  rcases shortfall with areaShort | ownerShort
  · simp [ownersMeetingParticipation, Nat.not_lt.mpr areaShort]
  · simp [ownersMeetingParticipation, Nat.not_lt.mpr ownerShort]

example : ownersMeetingParticipation 51 100 11 20 = true := by decide
example : ownersMeetingParticipation 51 100 10 20 = false := by decide

/- 原文
第二十九条　物业服务企业应当按照物业服务合同约定提供服务，违反物业服务合同，有下列行为之一的，由业主申请，经市、县（市）物业行政主管部门审查核实后，扣减物业服务保证金，并依法对受侵害的业主给予补偿。
（一）未返还向业主收取的服务期限以外的物业服务费的；
（二）未按合同约定的标准提供服务的；
（三）擅自撤出物业服务项目的；
（四）违反规定向业主收取不应该收取的费用的；
（五）损害物业管理区域内共用部位、共用设施设备的。
-/

/- 物业服务保证金扣减。物业服务企业违反合同并出现所列行为之一的，须有业主申请及主管部门核实，方触发扣减。 -/
def listedPropertyConduct (feeNotReturned serviceBelowStandard unauthorizedExit
    improperCharge commonPropertyDamage : Bool) : Bool :=
  feeNotReturned || serviceBelowStandard || unauthorizedExit ||
    improperCharge || commonPropertyDamage

def propertyGuaranteeDeduction (contractBreach listedConduct ownerApplied verified : Bool) :
    Bool :=
  contractBreach && listedConduct && ownerApplied && verified

theorem guaranteeDeductionForAnyListedConduct (feeNotReturned serviceBelowStandard
    unauthorizedExit improperCharge commonPropertyDamage : Bool) :
    propertyGuaranteeDeduction true
      (listedPropertyConduct feeNotReturned serviceBelowStandard unauthorizedExit
        improperCharge commonPropertyDamage) true true =
    listedPropertyConduct feeNotReturned serviceBelowStandard unauthorizedExit
      improperCharge commonPropertyDamage := by
  simp [propertyGuaranteeDeduction]

example : propertyGuaranteeDeduction true
    (listedPropertyConduct false false true false false) true true = true := rfl
example : propertyGuaranteeDeduction true
    (listedPropertyConduct false false true false false) false true = false := rfl

/- 原文
第七十七条　使用物业专项维修资金时，由物业服务企业或业主委员会提出使用计划，并制定维修、更新改造方案，经业主委员会和专有部分占建筑物总面积2/3以上的业主且占总人数2/3以上的业主同意，并报市、县（市）物业行政主管部门备案后方可使用。
-/

/- 物业专项维修资金使用。方案由物业服务企业或业主委员会提出，获委员会同意、两项业主表决均达到三分之二并完成备案。 -/
def specialMaintenanceFundsUse (planAndSchemeByAuthorizedParty committeeAgreed filed : Bool)
    (area totalArea owners totalOwners : Nat) : Bool :=
  planAndSchemeByAuthorizedParty && committeeAgreed && decide (2 * totalArea ≤ 3 * area) &&
    decide (2 * totalOwners ≤ 3 * owners) && filed

theorem maintenanceFundsAtOrAboveBothThresholds (area totalArea owners totalOwners : Nat)
    (areaAgrees : 2 * totalArea ≤ 3 * area) (ownersAgree : 2 * totalOwners ≤ 3 * owners) :
    specialMaintenanceFundsUse true true true area totalArea owners totalOwners = true := by
  simp [specialMaintenanceFundsUse, areaAgrees, ownersAgree]

example : specialMaintenanceFundsUse true true true 200 300 20 30 = true := by decide
example : specialMaintenanceFundsUse true true false 200 300 20 30 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市物业管理条例»
