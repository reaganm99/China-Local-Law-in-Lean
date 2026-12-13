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


/- 《青岛市城市公有房产管理暂行办法》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市城市公有房产管理暂行办法».Extra2

/- 原文
第二条　本暂行办法适用于市南区、市北区、四方区、李沧区和各县级市、崂山区、城阳区、黄岛区的城区、建制镇、独立工矿区。
-/

/- 适用区域类型。市南市北四方李沧适用办法，条列县级市和其他区仅城区、建制镇独立工矿区适用 -/
def publicPropertyManagementTerritorialScope (listedCentralDistrict listedOutlyingDistrictOrCountyCity urbanArea organizedTown independentIndustrialMiningArea : Bool) : Bool :=
  listedCentralDistrict || (listedOutlyingDistrictOrCountyCity && (urbanArea || organizedTown || independentIndustrialMiningArea))

theorem publicPropertyManagementTerritorialScopeBoundary :
    publicPropertyManagementTerritorialScope true true true true true = true ∧ publicPropertyManagementTerritorialScope false false true true true = false := by decide

example : publicPropertyManagementTerritorialScope true true true true true = true := by decide
example : publicPropertyManagementTerritorialScope false false true true true = false := by decide

/- 原文
第三条　公有房产包括：房产经营单位直接管理的国有房产；国家机关、团体、部队、事业单位自管的房产；全民所有制和集体所有制企业单位自管的房产。
-/

/- 公有房产法定范围。包括经营单位直管国有房产、条列机关组织单位自管房产和全民集体企业自管房产 -/
def publicRealEstateScope (directlyManagedStateProperty publicInstitutionSelfManaged publicOrCollectiveEnterpriseSelfManaged : Bool) : Bool :=
  directlyManagedStateProperty || publicInstitutionSelfManaged || publicOrCollectiveEnterpriseSelfManaged

theorem publicRealEstateScopeBoundary :
    publicRealEstateScope true true true = true ∧ publicRealEstateScope false false false = false := by decide

example : publicRealEstateScope true true true = true := by decide
example : publicRealEstateScope false false false = false := by decide

/- 原文
第八条　房产所有权单位对所管理的房产要做到产权归属清楚，产籍资料完整，全面掌握房产的产权、坐落、结构、面积、设备、用途、完好程度、用地面积及变化情况。
-/

/- 房产所有权单位产籍责任。产权清楚产籍资料完整，掌握条列信息及变化 -/
def propertyOwnerRegisterObligations (propertyOwningEntity clearTitle completeRegistry tracksChanges : Bool) : Bool :=
  propertyOwningEntity && clearTitle && completeRegistry && tracksChanges

theorem propertyOwnerRegisterObligationsBoundary :
    propertyOwnerRegisterObligations true true true true = true ∧ propertyOwnerRegisterObligations true true true false = false := by decide

example : propertyOwnerRegisterObligations true true true true = true := by decide
example : propertyOwnerRegisterObligations true true true false = false := by decide

/- 原文
第九条　房产所有权单位和房产经营单位要认真贯彻执行国家颁布的有关房产管理法规、政策，设专管机构或专管人员，经营管理和维修所管房产，接受房管机关的行政管理，并向房管机关报送房产经营管理情况和有关统计资料。
-/

/- 房产管理专责和报送义务。所有权或经营单位设专管机构人员、管理维修并接受行政管理，报送情况和统计 -/
def publicPropertyReportingAndAdministration (propertyOwnerEntity operatingEntity designatedManager upkeep oversightAccepted managementAndStatisticsReported : Bool) : Bool :=
  (propertyOwnerEntity || operatingEntity) && designatedManager && upkeep && oversightAccepted && managementAndStatisticsReported

theorem publicPropertyReportingAndAdministrationBoundary :
    publicPropertyReportingAndAdministration true true true true true true = true ∧ publicPropertyReportingAndAdministration true true true true true false = false := by decide

example : publicPropertyReportingAndAdministration true true true true true true = true := by decide
example : publicPropertyReportingAndAdministration true true true true true false = false := by decide

/- 原文
第二十一条　已出租的公有住宅，经房管机关批准另作他用时，房产出租单位或用房单位须给承租人另行合理安排住房，安排标准比照省、市城市建设拆迁安置办法执行。
-/

/- 出租公有住房改用途的租户安置。房管机关批准另作他用时，由出租或用房单位对承租人另行合理安排住房 -/
def publicRentalRepurposingTenantRights (publicResidenceAlreadyLeased approvedRepurposing tenant landlordUnit newUserUnit : Bool) : Bool :=
  publicResidenceAlreadyLeased && approvedRepurposing && tenant && (landlordUnit || newUserUnit)

theorem publicRentalRepurposingTenantRightsBoundary :
    publicRentalRepurposingTenantRights true true true true true = true ∧ publicRentalRepurposingTenantRights true true false true true = false := by decide

example : publicRentalRepurposingTenantRights true true true true true = true := by decide
example : publicRentalRepurposingTenantRights true true false true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市城市公有房产管理暂行办法».Extra2
