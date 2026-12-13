import Std

/- 《丹东市河道管理条例》
丹东市人民代表大会常务委员会 · 索引公布日 2021-04-19，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市河道管理条例»

/- 原文
第十条　市、县人民政府水行政主管部门根据河道堤防的重要程度、堤基状况等，可以在河道管理范围的相连地域划定堤防安全保护区，报同级人民政府批准后公布并设立标志。在堤防安全保护区内，禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
-/

/- 第一款划定堤防安全保护区的行政程序。已选划定范围须与河道管理范围相连，由同级政府批准后公布并设立标志，批准、公布和设立标志的先后以可比较的过程时点表示 -/
structure ProtectionZoneDesignation where
  adjacentToManagedRiverArea : Bool
  approvedBySameLevelGovernment : Bool
  approvalTime : Nat
  publicationTime : Nat
  signageTime : Nat

def ProtectionZoneDesignation.followsProcedure (d : ProtectionZoneDesignation) : Bool :=
  d.adjacentToManagedRiverArea && d.approvedBySameLevelGovernment &&
    decide (d.approvalTime < d.publicationTime ∧ d.approvalTime < d.signageTime)

theorem approvalPrecedesPublicationAndSignage (d : ProtectionZoneDesignation)
    (h : d.followsProcedure = true) :
    d.approvalTime < d.publicationTime ∧ d.approvalTime < d.signageTime := by
  simp [ProtectionZoneDesignation.followsProcedure, Bool.and_eq_true] at h
  exact ⟨h.2.1, h.2.2⟩

example : ProtectionZoneDesignation.followsProcedure ⟨true, true, 2, 3, 3⟩ = true := by decide
example : ProtectionZoneDesignation.followsProcedure ⟨true, true, 2, 1, 3⟩ = false := by decide

/- 原文
第四十条　因整治疏浚河道、航道和涉水工程产生的砂石，需经营销售的，按经营性采砂管理，由市、县人民政府统一组织经营管理；需综合利用的，按照河道采砂进行管理，办理采砂许可证。
-/

/- 河道航道整治疏浚或涉水工程所产砂石的用途分流。经营销售按经营性采砂管理并由市、县政府统一组织经营管理，综合利用按河道采砂管理并办理采砂许可证 -/
inductive SandUse where
  | commercialSale
  | integratedUse

inductive SandManagementRequirement where
  | commercialMiningManagement
  | unifiedCityOrCountyManagement
  | riverMiningManagement
  | obtainMiningPermit
  deriving DecidableEq

def sandManagementRequirements : SandUse → List SandManagementRequirement
  | .commercialSale => [.commercialMiningManagement, .unifiedCityOrCountyManagement]
  | .integratedUse => [.riverMiningManagement, .obtainMiningPermit]

theorem integratedUseRequiresRiverMiningManagementAndPermit :
    .riverMiningManagement ∈ sandManagementRequirements .integratedUse ∧
      .obtainMiningPermit ∈ sandManagementRequirements .integratedUse := by decide

example : .unifiedCityOrCountyManagement ∈ sandManagementRequirements .commercialSale := by decide
example : .unifiedCityOrCountyManagement ∉ sandManagementRequirements .integratedUse := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市河道管理条例»
