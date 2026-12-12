import Std

/- 《盐城市城乡规划条例》
盐城市人民代表大会常务委员会 · 索引公布日 2021-06-09，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市城乡规划条例»

/- 原文
第二十四条　因城市总体规划、控制性详细规划调整，或者因重大基础设施、公共服务设施建设需要调整用地的，建设单位或者个人应当向市或者县（市）人民政府城乡规划主管部门申请变更规划条件。
-/

/- 规划条件变更申请。用地需因城市总体规划调整、控制性详细规划调整、重大基础设施建设或公共服务设施建设而调整时，建设单位或者个人应申请变更规划条件。 -/
def planningChangeApplication (landAdjustment cityPlanChanged detailedPlanChanged
    majorInfrastructure publicServiceFacilities : Bool) : Bool :=
  landAdjustment && (cityPlanChanged || detailedPlanChanged || majorInfrastructure ||
    publicServiceFacilities)

theorem planningChangeApplicationRequired (landAdjustment cityPlanChanged detailedPlanChanged
    majorInfrastructure publicServiceFacilities : Bool) :
    planningChangeApplication landAdjustment cityPlanChanged detailedPlanChanged
      majorInfrastructure publicServiceFacilities = true ↔
      landAdjustment = true ∧ (cityPlanChanged = true ∨ detailedPlanChanged = true ∨
        majorInfrastructure = true ∨ publicServiceFacilities = true) := by
  cases landAdjustment <;> cases cityPlanChanged <;> cases detailedPlanChanged <;>
    cases majorInfrastructure <;> cases publicServiceFacilities <;> decide

example : planningChangeApplication true false true false false = true := by decide
example : planningChangeApplication false true false false false = false := by decide

/- 原文
第三十五条　农村村民在村庄规划区范围内的农村集体土地上自建住房的，应当向镇人民政府或者街道办事处提交宅基地使用证明或者房屋权属证明、村民委员会意见、新建住房相关图件等有效证明文件，由市或者县（市）人民政府城乡规划主管部门核发乡村建设规划许可证。
农村村民在城市、镇规划区内的农村集体土地上自建住房的，应当由市或者县（市）人民政府城乡规划主管部门核发建设工程规划许可证，其需要提供的材料和办理程序，按照前款的规定执行。
-/

/- 两款自建住房申请材料。两款所涉农村集体土地自建住房适用共同的提交材料规则，其中宅基地使用证明与房屋权属证明二选一，并提交村民委员会意见及新建住房相关图件等有效证明文件。 -/
def listedHousingDocuments (homesteadProof ownershipProof villageOpinion housingDrawings : Bool) :
    Bool :=
  (homesteadProof || ownershipProof) && villageOpinion && housingDrawings

theorem listedHousingDocumentsPresent (homesteadProof ownershipProof villageOpinion
    housingDrawings : Bool) :
    listedHousingDocuments homesteadProof ownershipProof villageOpinion housingDrawings = true ↔
      (homesteadProof = true ∨ ownershipProof = true) ∧ villageOpinion = true ∧
        housingDrawings = true := by
  cases homesteadProof <;> cases ownershipProof <;> cases villageOpinion <;>
    cases housingDrawings <;> decide

example : listedHousingDocuments false true true true = true := by decide
example : listedHousingDocuments true false false true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市城乡规划条例»
