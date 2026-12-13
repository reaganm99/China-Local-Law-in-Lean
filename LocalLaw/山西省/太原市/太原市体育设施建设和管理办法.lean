import Std

/- 《太原市体育设施建设和管理办法》
太原市人民代表大会常务委员会 · 施行日 2008-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
-/

namespace LocalLaw.«山西省».«太原市».«太原市体育设施建设和管理办法»

/- 原文
第十二条　凡老城区与已建成居住区无群众健身设施的，或者现有设施没有达到规划建设指标要求的，要通过改造等多种方式予以完善。
-/

/- 既有城区与居住区的设施完善。在适用地区，无设施或者现有设施不达规划指标即触发完善要求 -/
def improvementRequired (covered hasFacility meetsPlan : Bool) : Bool :=
  covered && (!hasFacility || !meetsPlan)

theorem missingFacilityTriggersImprovement (meetsPlan : Bool) :
    improvementRequired true false meetsPlan = true := by rfl

example : improvementRequired true true false = true := by decide
example : improvementRequired true true true = false := by decide

/- 原文
第十九条　公共体育设施的管理单位提供服务可以适当收取费用，收费项目和标准应当按规定程序向物价部门申报审批。
-/

/- 公共体育设施服务收费。管理单位收费时，项目与标准均须按规定程序向物价部门申报审批 -/
def feeFilingRequirementMet (charges itemFiled standardFiled : Bool) : Bool :=
  !charges || (itemFiled && standardFiled)

theorem feeItemFilingAloneInsufficient :
    feeFilingRequirementMet true true false = false := by rfl

example : feeFilingRequirementMet true true true = true := by decide
example : feeFilingRequirementMet true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市体育设施建设和管理办法»
