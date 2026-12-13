import Std

/- 《太原市物业管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
-/

namespace LocalLaw.«山西省».«太原市».«太原市物业管理条例»

/- 原文
第十五条　房屋的所有权人为业主。
业主应当按照法律、法规、临时管理规约、管理规约或者业主大会议事规则等，实名参加业主自治活动，行使权利、履行义务。
-/

/- 业主参加自治活动。对业主参加自治活动的方式检查实名及遵循适用法律法规和自治规范 -/
def ownerParticipationMeetsRequirements (realName followsApplicableRules : Bool) : Bool :=
  realName && followsApplicableRules

theorem anonymousParticipationFails (followsRules : Bool) :
    ownerParticipationMeetsRequirements false followsRules = false := rfl

example : ownerParticipationMeetsRequirements true true = true := by decide
example : ownerParticipationMeetsRequirements true false = false := by decide

/- 原文
第二十九条　新建物业项目的开发建设单位应当向物业买受人明示以下内容：
（一）选聘的物业服务企业；
（二）前期物业服务合同；
（三）临时管理规约；
（四）物业管理区域备案资料；
（五）其他依法应当明示的内容。
-/

/- 新建物业项目向买受人明示资料。分别检查选聘的物业服务企业、前期合同、临时规约、区域备案资料和其他依法应明示内容 -/
def requiredDisclosuresComplete
    (provider contract interimRules areaFiling otherRequired : Bool) : Bool :=
  provider && contract && interimRules && areaFiling && otherRequired

theorem missingAreaFilingPreventsCompleteDisclosure :
    requiredDisclosuresComplete true true true false true = false := rfl

example : requiredDisclosuresComplete true true true true true = true := by decide
example : requiredDisclosuresComplete true true true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市物业管理条例»


/- 《太原市物业管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
-/

namespace LocalLaw.«山西省».«太原市».«太原市物业管理条例».Extra8

/- 原文
第八条　物业管理区域的划分以有利于实施物业管理为原则，综合考虑规划条件、建筑物规模、共有设施设备、业主人数、自然界限、社区建设等因素。
-/

/- 全文。物业区域划分有利于管理并综合六项因素。 -/
def propertyDivision8 (facilitatesManagement planning buildingScale sharedFacilities ownerCount naturalBoundaries communityConstruction : Bool) : Bool := facilitatesManagement && planning && buildingScale && sharedFacilities && ownerCount && naturalBoundaries && communityConstruction
theorem propertyDivision8Positive : propertyDivision8 true true true true true true true = true := rfl
example : propertyDivision8 true true true true true true true = true := rfl
example : propertyDivision8 true true true true true false true = false := rfl

/- 原文
第四十三条　建设单位、物业服务企业或者其他管理人等利用业主的共有部分产生的收入，在扣除合理成本之后，属于业主共有。
-/

/- 全文。开发、物业或其他管理者利用共有部分的收入扣除合理成本后归业主共有。 -/
def ownerJointIncome43 (commonPartUsed : Bool) (income reasonableCost : Nat) : Nat :=
  if commonPartUsed then income - reasonableCost else 0
theorem jointIncomeAfterCost43 : ownerJointIncome43 true 100 20 = 80 := by decide
example : ownerJointIncome43 true 100 0 = 100 := by decide
example : ownerJointIncome43 false 100 20 ≠ 80 := by decide

/- 原文
第六十四条　本条例中有关专业用语的含义：
专有部分：是指门户以内的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位；
专有设备：是指门户（户表）以内，业主自用的门窗、卫生洁具和通向总管的供水、排水、燃气管道、电线以及水、电、气户表设备等；
共用部位：房屋承重结构、房屋主体结构、公共阳台、疏散通道、安全出口、消防车通道内天井、户外墙壁、屋面、传达室、治安监控室、消防监控室、消防设备用房等；
共用设施设备：绿地、道路、化粪池、污水井、雨水井、垃圾中转站、电梯、房屋的排水管道、信报箱、消防设施、公共照明设施、监控设施、避雷设施、公用天线、露天停车场、非机动车库、公用设施设备用房等。
-/

/- 专有设备。门户或户表以内为业主自用的规定器具及管线属于专有设备。 -/
def propertyExclusiveEquipment64 (insideDoorOrMeter ownerPrivateUse listedEquipment : Bool) : Bool := insideDoorOrMeter && ownerPrivateUse && listedEquipment
theorem propertyExclusiveEquipment64Positive : propertyExclusiveEquipment64 true true true = true := rfl
example : propertyExclusiveEquipment64 true true true = true := rfl
example : propertyExclusiveEquipment64 true false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市物业管理条例».Extra8
