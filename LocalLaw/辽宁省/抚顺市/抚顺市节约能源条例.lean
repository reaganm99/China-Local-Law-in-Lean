import Std

/- 《抚顺市节约能源条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612800a6c84207
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市节约能源条例»

/- 原文
第二十五条　节能监测机构的节能监测人员、重点用能单位的能源管理人员、用能单位主要耗能设备的操作人员，应当经培训和考核合格后上岗。
-/

/- 受本条约束的三类岗位人员。节能监测人员、重点用能单位能源管理人员、用能单位主要耗能设备操作人员上岗前须接受培训并通过考核。 -/
inductive CoveredEnergyRole where
  | monitoringStaff
  | keyEnergyUserManager
  | majorEnergyEquipmentOperator

def meetsEnergyRolePrerequisites (_role : CoveredEnergyRole)
    (trained passedAssessment : Bool) : Bool :=
  trained && passedAssessment

theorem trainedWorkerReadyIffPassed (role : CoveredEnergyRole) (passedAssessment : Bool) :
    meetsEnergyRolePrerequisites role true passedAssessment = passedAssessment := by
  rfl

example : meetsEnergyRolePrerequisites .monitoringStaff true true = true := by decide
example : meetsEnergyRolePrerequisites .keyEnergyUserManager false true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市节约能源条例»
