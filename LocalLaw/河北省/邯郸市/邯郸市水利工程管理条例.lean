import Std

/- 《邯郸市水利工程管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128697cc42817
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市水利工程管理条例»

/- 原文
第九条　县级以上人民政府水行政主管部门批准兴建的塘坝、水池、排灌站、渠道、机井等小型水利工程，由工程所在地的乡（镇）人民政府根据实际需要，划定管理范围和安全保护范围，并报县（市）、区人民政府水行政主管部门备案，任何单位和个人不得随意侵占、毁坏。
-/

/- 小型水利工程划界备案。县级以上人民政府水行政主管部门批准兴建的小型工程由所在地乡镇政府划定管理范围及安全保护范围，并向县级水行政主管部门备案 -/
def smallWorksProcedureComplete
    (smallWorks countyWaterAuthorityApproved : Bool)
    (townshipSetManagementBoundary townshipSetProtectionBoundary filedWithCountyWaterAuthority : Bool) :
    Bool :=
  !(smallWorks && countyWaterAuthorityApproved) ||
    (townshipSetManagementBoundary && townshipSetProtectionBoundary && filedWithCountyWaterAuthority)

theorem demarcationWithoutFilingIsIncomplete :
    smallWorksProcedureComplete true true true true false = false := by
  decide

example : smallWorksProcedureComplete true true true true true = true := by decide
example : smallWorksProcedureComplete true true true false true = false := by decide

/- 原文
第二十一条　供水管理按照统一调配，分级管理的原则，实行计划用水，科学用水，节约用水，有偿供水。
供水工程管理单位遇水、旱灾害年份，应采取应急工程措施和必要的调控手段，保证城市生活和重点企业的基本用水量，所增加费用，经市政府核定后，由受益单位负担。
-/

/- 第二款新增费用负担。灾害年份供水保障措施增加的费用经市政府核定后，由受益单位负担 -/
def beneficiaryBearsAddedCosts
    (addedByDisasterYearSupplyMeasures verifiedByMunicipalGovernment beneficiary : Bool) : Bool :=
  addedByDisasterYearSupplyMeasures && verifiedByMunicipalGovernment && beneficiary

theorem unverifiedCostsDoNotTriggerBeneficiaryPayment :
    beneficiaryBearsAddedCosts true false true = false := by
  decide

example : beneficiaryBearsAddedCosts true true true = true := by decide
example : beneficiaryBearsAddedCosts true true false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市水利工程管理条例»


/- 《邯郸市水利工程管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128697cc42817
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市水利工程管理条例».Extra19

/- 原文
第十九条　县（市）、区、乡（镇）人民政府要加强对小型农田水利工程设施的管理，定期组织检查、维修和养护，保证农田灌溉和防洪排涝的需要。
-/

/- 全文。县市区乡镇定期组织检查、维修及养护小型农田水利设施。 -/
def irrigationFacilityDuty19 (countyCity district township smallFarmlandWorks inspection repair maintenance : Bool) : Bool := (countyCity || district || township) && smallFarmlandWorks && inspection && repair && maintenance
theorem irrigationFacilityDuty19Positive : irrigationFacilityDuty19 false false true true true true true = true := rfl
example : irrigationFacilityDuty19 false false true true true true true = true := rfl
example : irrigationFacilityDuty19 true false false true true true false = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市水利工程管理条例».Extra19
