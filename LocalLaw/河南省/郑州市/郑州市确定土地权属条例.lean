import Std

/- 《郑州市确定土地权属条例》
郑州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284884950791
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市确定土地权属条例»

/- 原文
第七条　城市市区的土地属国有土地，但经县级以上人民政府依照法律、法规及国家有关规定划定或确认为农民集体所有的土地除外。
-/

/- 市区土地所有权。市区土地原则上属国有，依法划定或确认为集体所有者除外。 -/
def urbanCollectiveExceptionApplies (urban recognizedCollective : Bool) : Bool :=
  urban && !recognizedCollective

theorem urbanCollectiveException  : urbanCollectiveExceptionApplies true true = false := by
  simp [urbanCollectiveExceptionApplies]

example : urbanCollectiveExceptionApplies true false = true := by decide
example : urbanCollectiveExceptionApplies true true = false := by decide

/- 原文
第八条　土地改革时未分配给农民、没有发给农民所有权证的土地，包括耕地、林地、荒山、沙地、水面、滩涂等属国有土地。
-/

/- 土地改革时未分配土地的所有权。未分配且未发给农民所有权证的土地属国有。 -/
def unallocatedReformLandApplies (distributed issuedCertificate : Bool) : Bool :=
  !distributed && !issuedCertificate

theorem unallocatedReformLand  : unallocatedReformLandApplies true false = false := by
  simp [unallocatedReformLandApplies]

example : unallocatedReformLandApplies false false = true := by decide
example : unallocatedReformLandApplies true false = false := by decide

/- 原文
第九条　农村和城市郊区中国家依法接收、没收、代管、征收、征购、收归国家所有的土地及房产占地属国有土地。
-/

/- 农村或市郊土地及房产占地的所有权。农村、市郊土地或房产占地经条列方式依法归国家时，属国有。 -/
def ruralStateLandApplies (ruralOrSuburban acquiredByListedLegalMeans : Bool) : Bool :=
  ruralOrSuburban && acquiredByListedLegalMeans

theorem ruralStateLand  : ruralStateLandApplies false true = false := by
  simp [ruralStateLandApplies]

example : ruralStateLandApplies true true = true := by decide
example : ruralStateLandApplies false true = false := by decide

/- 原文
第十条　经县级以上人民政府批准已征收的农民集体所有的土地属国有土地。
-/

/- 已经征收的原集体所有土地。县级以上政府批准且已完成征收的原集体土地属国有。 -/
def completedCollectiveExpropriationApplies (collective approved completed : Bool) : Bool :=
  collective && approved && completed

theorem completedCollectiveExpropriation (collective approved : Bool) : completedCollectiveExpropriationApplies collective approved false = false := by
  simp [completedCollectiveExpropriationApplies]

example : completedCollectiveExpropriationApplies true true true = true := by decide
example : completedCollectiveExpropriationApplies true true false = false := by decide

/- 原文
第十一条　农民集体整建制被撤销，其人口全部转为非农业户口的，该农民集体所有的土地属国有土地。
城市非农业户口居民的私房占用城市市区的土地属国有土地。
-/

/- 集体建制撤销和市区私房占地。集体建制撤销且人口全部转为非农业户口时，原集体土地属国有；城市非农业户口居民的市区私房占地属国有。 -/
def urbanPrivateHouseLandApplies (collectiveLand collectiveDissolved allConverted urbanPrivateHouse urbanNonAgriculturalResident : Bool) : Bool :=
  (collectiveLand && collectiveDissolved && allConverted) || (urbanPrivateHouse && urbanNonAgriculturalResident)

theorem urbanPrivateHouseLand (collectiveLand collectiveDissolved allConverted : Bool) : urbanPrivateHouseLandApplies collectiveLand collectiveDissolved allConverted true true = true := by
  simp [urbanPrivateHouseLandApplies]

example : urbanPrivateHouseLandApplies true true true false false = true := by decide
example : urbanPrivateHouseLandApplies true true false false false = false := by decide

/- 原文
第十二条　全民所有制单位、城镇集体所有制单位同农民集体经济组织兴办联营企业，经县级以上人民政府批准使用集体所有的土地，按国家建设征收土地的规定实行征收的，确认为国有土地。
-/

/- 特定联营企业占用集体土地。符合单位组合、经县级以上政府批准用地并按国家建设规定征收的，确认为国有。 -/
def jointEnterpriseStateLandApplies (qualifyingJointEnterprise approvedCollectiveUse acquiredUnderStateConstructionRules : Bool) : Bool :=
  qualifyingJointEnterprise && approvedCollectiveUse && acquiredUnderStateConstructionRules

theorem jointEnterpriseStateLand (enterprise approval : Bool) : jointEnterpriseStateLandApplies enterprise approval false = false := by
  simp [jointEnterpriseStateLandApplies]

example : jointEnterpriseStateLandApplies true true true = true := by decide
example : jointEnterpriseStateLandApplies true true false = false := by decide

/- 原文
第十八条　县级以上人民政府主管部门直接管理的公路用地和水利设施用地，属国有土地。
铁路用地及其留用地，属国有土地。
国有电力、通讯设施用地属国家所有。但国有电力、通讯杆塔占用农民集体所有的土地，未办理征收手续的，土地仍属农民集体所有。
-/

/- 公路、水利、铁路、电力和通讯用地所有权。主管部门直接管理的公路水利用地及铁路用地和留用地属国有。国有电力通讯设施用地亦属国有，未经征收的集体土地杆塔占地除外。 -/
def publicInfrastructureStateLandApplies (directRoadOrWater railwayOrReserve statePowerOrTelecom towerOnCollective completedAcquisition : Bool) : Bool :=
  directRoadOrWater || railwayOrReserve || (statePowerOrTelecom && (!towerOnCollective || completedAcquisition))

theorem publicInfrastructureStateLand  : publicInfrastructureStateLandApplies false false true true false = false := by
  simp [publicInfrastructureStateLandApplies]

example : publicInfrastructureStateLandApplies false true false false false = true := by decide
example : publicInfrastructureStateLandApplies false false true true false = false := by decide

/- 原文
第十九条　军队使用的土地，除借用农民集体所有的土地外，属国有土地。
-/

/- 借用农民集体土地的所有权例外。属于农民集体且以借用方式使用的土地，适用本条的例外。 -/
def article19StateOwnershipApplies (coveredUse borrowedFromFarmerCollective : Bool) : Bool :=
  coveredUse && !borrowedFromFarmerCollective

theorem borrowedCollectiveLandExcludedFromStateClassification (coveredUse : Bool) :
    article19StateOwnershipApplies coveredUse true = false := by
  simp [article19StateOwnershipApplies]

example : article19StateOwnershipApplies true false = true := by decide
example : article19StateOwnershipApplies true true = false := by decide

/- 原文
第二十条　全民所有制单位经营管理的农牧场、林场（含园林场和园艺场）、渔场、劳改场、劳教场使用的土地，属国有土地。
-/

/- 列举场所用地的所有权。全民所有制单位经营管理条列场所的用地属国有。 -/
def stateManagedSiteLandApplies (listedSite stateUnitManages : Bool) : Bool :=
  listedSite && stateUnitManages

theorem stateManagedSiteLand (site : Bool) : stateManagedSiteLandApplies site false = false := by
  simp [stateManagedSiteLandApplies]

example : stateManagedSiteLandApplies true true = true := by decide
example : stateManagedSiteLandApplies true false = false := by decide

/- 原文
第二十四条　土地使用权确认给直接合法使用土地的单位或个人。直接使用土地的单位不具备法人资格的，土地使用权确认给具备法人资格的上级单位。
-/

/- 确认土地使用权给直接使用者。直接合法使用者原则上取得确认，无法人资格的直接使用单位转由具备法人资格的上级单位取得。 -/
def lawfulDirectLandUserApplies (lawfulDirectUse individual userIsLegalPerson superiorIsLegalPerson : Bool) : Bool :=
  lawfulDirectUse && (individual || userIsLegalPerson || superiorIsLegalPerson)

theorem lawfulDirectLandUser (lawful : Bool) : lawfulDirectLandUserApplies lawful false false false = false := by
  simp [lawfulDirectLandUserApplies]

example : lawfulDirectLandUserApplies true false false true = true := by decide
example : lawfulDirectLandUserApplies true false false false = false := by decide

def landUseConfirmsToSuperior (lawful directUserIsUnit directUnitIsLegalPerson superiorIsLegalPerson : Bool) : Bool :=
  lawful && directUserIsUnit && !directUnitIsLegalPerson && superiorIsLegalPerson

def landUseConfirmsToDirectUser (lawful individual legalEntity : Bool) : Bool :=
  lawful && (individual || legalEntity)

/- 原文
第二十五条　由产权所有者合法使用和管理地上建筑物、构筑物所占用土地及其附属用地，其土地使用权确认给产权所有者。
房产管理部门的直管公房占地及其附属用地，土地使用权确认给市或县（市）房产管理部门，但座落在机关、企事业单位院内并被该单位合法使用的直管公房占地，不属房产管理部门征用的，土地使用权确认给现使用单位。
-/

/- 建筑物及直管公房土地使用权。正当使用管理的产权人取得建筑物占地及附属用地使用权；直管公房通常确认给房管部门，院内由所属单位合法使用且未被房管部门征用的公房占地确认给该单位。 -/
def publicHousingOccupierApplies (directlyManaged insideInstitution lawfulUse acquiredByHousingAuthority : Bool) : Bool :=
  directlyManaged && insideInstitution && lawfulUse && !acquiredByHousingAuthority

theorem publicHousingOccupier (managed inside lawful : Bool) : publicHousingOccupierApplies managed inside lawful true = false := by
  simp [publicHousingOccupierApplies]

example : publicHousingOccupierApplies true true true false = true := by decide
example : publicHousingOccupierApplies true true true true = false := by decide

def housingAuthorityLandUse (managed inside lawful acquired : Bool) : Bool :=
  managed && !publicHousingOccupierApplies managed inside lawful acquired

def buildingOwnerLandUse (owns lawfullyUsesAndManages : Bool) : Bool :=
  owns && lawfullyUsesAndManages

/- 原文
第二十六条　在机关、企事业单位所使用的土地范围内设置的其他行政管理单位和服务性单位其使用的土地符合批准用途，并对地上建筑物拥有产权的，土地使用权确认给现使用单位。
经批准建造的公用设施占用其他单位的土地，其土地使用权确认给该设施管理部门。
-/

/- 其他行政与服务单位及公共设施用地。院内设置的行政或服务单位符合批准用途并拥有建筑物产权时确认给现用单位；经批准建造并占用其他单位土地的公用设施确认给管理部门。 -/
def approvedPublicFacilityManagerApplies (approvedFacility otherUnitLand : Bool) : Bool :=
  approvedFacility && otherUnitLand

theorem approvedPublicFacilityManager  : approvedPublicFacilityManagerApplies true true = true := by
  simp [approvedPublicFacilityManagerApplies]

example : approvedPublicFacilityManagerApplies true true = true := by decide
example : approvedPublicFacilityManagerApplies false true = false := by decide

def embeddedUnitLandUse (listedUnit withinHostLand approvedUse ownsBuilding : Bool) : Bool :=
  listedUnit && withinHostLand && approvedUse && ownsBuilding

/- 原文
第二十八条　两个以上单位或者个人共有一幢建筑物的，同一建筑群体内的建筑物产权分属两个以上单位或个人所有的，凡能够划清各自使用的土地范围的，分别确认土地使用权；无法划分使用范围的土地和公共用地，可确认土地共有使用权。
-/

/- 多主体产权的建筑物用地。可分清范围的土地分别确认使用权，范围不可划分或属于公共用地的可确认共有使用权。 -/
def sharedBuildingLandUseApplies (multiOwner divisible commonLand : Bool) : Bool :=
  multiOwner && (!divisible || commonLand)

theorem sharedBuildingLandUse  : sharedBuildingLandUseApplies true true true = true := by
  simp [sharedBuildingLandUseApplies]

example : sharedBuildingLandUseApplies true false false = true := by decide
example : sharedBuildingLandUseApplies true true false = false := by decide

def separateBuildingLandUse (multiOwner divisible commonLand : Bool) : Bool :=
  multiOwner && divisible && !commonLand

/- 原文
第二十九条　国家接收、划拨、征用的水利工程、电力工程和公用设施用地，其土地使用权确认给管理单位。
-/

/- 水利、电力工程和公用设施用地。国家依列举方式取得的三类项目用地确认给管理单位。 -/
def publicWorksLandManagerApplies (listedProject stateReceivedAllocatedOrRequisitioned : Bool) : Bool :=
  listedProject && stateReceivedAllocatedOrRequisitioned

theorem publicWorksLandManager (taken : Bool) : publicWorksLandManagerApplies false taken = false := by
  simp [publicWorksLandManagerApplies]

example : publicWorksLandManagerApplies true true = true := by decide
example : publicWorksLandManagerApplies false true = false := by decide

/- 原文
第三十条　依法接收、征用、划拨的铁路、公路、机场及其设施用地，土地使用权确认给管理单位。
-/

/- 交通用地及设施土地使用权。依法接收、征用或划拨的铁路、公路、机场及设施用地的使用权确认给管理单位。 -/
def transportLandManagerApplies (listedTransportLand legalListedAcquisition : Bool) : Bool :=
  listedTransportLand && legalListedAcquisition

theorem transportLandManager (listed : Bool) : transportLandManagerApplies listed false = false := by
  simp [transportLandManagerApplies]

example : transportLandManagerApplies true true = true := by decide
example : transportLandManagerApplies true false = false := by decide

/- 原文
第三十一条　军事设施用地，依照接收、征用或划拨手续确认土地使用权，其土地使用权变更的，经上级批准，并报市、县（市）人民政府土地管理部门变更登记，土地使用权确认给现用地者。
-/

/- 土地使用权变更的批准与登记条件。本条适用范围内的用地发生使用权变更时，经上级批准并报市、县（市）政府土地管理部门办理变更登记，确认给现用地者。 -/
def article31ChangeConfirmationApplies
    (coveredLand useRightChanged superiorApproval changeRegistration : Bool) : Bool :=
  coveredLand && useRightChanged && superiorApproval && changeRegistration

theorem landUseChangeRequiresSuperiorApproval (coveredLand useRightChanged changeRegistration : Bool) :
    article31ChangeConfirmationApplies coveredLand useRightChanged false changeRegistration = false := by
  simp [article31ChangeConfirmationApplies]

example : article31ChangeConfirmationApplies true true true true = true := by decide
example : article31ChangeConfirmationApplies true true true false = false := by decide

/- 原文
第三十二条　国有农牧场、林场（含园林场和园艺场）、渔场和劳改场、劳教场使用管理的国有土地，土地使用权确认给管理单位。
-/

/- 国有场所的用地确认。列举国有场所使用管理的国有土地确认给管理单位。 -/
def stateSiteLandManagerApplies (listedStateSite usesAndManages stateLand : Bool) : Bool :=
  listedStateSite && usesAndManages && stateLand

theorem stateSiteLandManager (site manages : Bool) : stateSiteLandManagerApplies site manages false = false := by
  simp [stateSiteLandManagerApplies]

example : stateSiteLandManagerApplies true true true = true := by decide
example : stateSiteLandManagerApplies true true false = false := by decide

/- 原文
第三十四条　华侨在城市的房屋，华侨自用或由其亲属、委托代理人使用的房屋，其土地使用权确认给房屋产权人。
-/

/- 华侨城市房屋土地使用权。华侨城市房屋由本人、亲属或委托代理人使用的，使用权确认给产权人。 -/
def overseasHouseOwnerApplies (overseasOwnedUrbanHouse ownUse relativeUse authorizedAgentUse : Bool) : Bool :=
  overseasOwnedUrbanHouse && (ownUse || relativeUse || authorizedAgentUse)

theorem overseasHouseOwner  : overseasHouseOwnerApplies true false true false = true := by
  simp [overseasHouseOwnerApplies]

example : overseasHouseOwnerApplies true false false true = true := by decide
example : overseasHouseOwnerApplies true false false false = false := by decide

/- 原文
第三十五条　由房产管理部门代管的房屋，其土地使用权确认给房产管理部门。代管关系结束后，其使用权相应转移。
-/

/- 房产管理部门代管房屋。代管关系存续时确认给房产管理部门，结束后使用权相应转移。 -/
def managedHousingTransferApplies (wasManaged managementEnded : Bool) : Bool :=
  wasManaged && managementEnded

theorem managedHousingTransfer (managed : Bool) : managedHousingTransferApplies managed false = false := by
  simp [managedHousingTransferApplies]

example : managedHousingTransferApplies true true = true := by decide
example : managedHousingTransferApplies true false = false := by decide

def housingDepartmentLandUse (wasManaged managementEnded : Bool) : Bool :=
  wasManaged && !managementEnded

/- 原文
第四十三条　乡（镇）、村在集体所有的土地上修建并管理的道路、水利、电力、通讯等设施用地，分别属于乡（镇）、村农民集体所有。
-/

/- 乡镇村修建并管理的集体设施。在集体土地上修建且管理列举设施的乡镇或村农民集体分别享有相应所有权。 -/
def collectiveFacilityLandApplies (collectiveLand listedFacility builtByTownOrVillage managedByBuilder : Bool) : Bool :=
  collectiveLand && listedFacility && builtByTownOrVillage && managedByBuilder

theorem collectiveFacilityLand (land facility built : Bool) : collectiveFacilityLandApplies land facility built false = false := by
  simp [collectiveFacilityLandApplies]

example : collectiveFacilityLandApplies true true true true = true := by decide
example : collectiveFacilityLandApplies true true true false = false := by decide

/- 原文
第四十六条　全民所有制单位或城市集体所有制单位与农民集体经济组织、农民集体经济组织与农民集体经济组织联办的企事业单位使用的农民集体土地，按照乡（镇）、村建设用地的规定办理的，其集体土地使用权确认给联办企事业单位。
-/

/- 联办企事业单位使用集体土地。条列单位组合联办的单位使用农民集体土地并按乡镇村建设用地规定办理的，确认给联办单位。 -/
def jointOrganizationCollectiveLandApplies (listedJointOrganization usesCollectiveLand followedRuralConstructionRules : Bool) : Bool :=
  listedJointOrganization && usesCollectiveLand && followedRuralConstructionRules

theorem jointOrganizationCollectiveLand (joint usesLand : Bool) : jointOrganizationCollectiveLandApplies joint usesLand false = false := by
  simp [jointOrganizationCollectiveLandApplies]

example : jointOrganizationCollectiveLandApplies true true true = true := by decide
example : jointOrganizationCollectiveLandApplies true true false = false := by decide

/- 原文
第五十一条　通过购买、继承、接受馈赠房屋取得宅基地的，使用者符合使用宅基地条件的，确认其集体土地使用权。
-/

/- 因取得房屋而取得宅基地。购买、继承或受赠房屋取得宅基地且符合宅基地使用条件的，确认集体土地使用权。 -/
def housingAcquisitionHomesteadApplies (obtainedThroughListedHouseTransfer meetsHomesteadConditions : Bool) : Bool :=
  obtainedThroughListedHouseTransfer && meetsHomesteadConditions

theorem housingAcquisitionHomestead (acquired : Bool) : housingAcquisitionHomesteadApplies acquired false = false := by
  simp [housingAcquisitionHomesteadApplies]

example : housingAcquisitionHomesteadApplies true true = true := by decide
example : housingAcquisitionHomesteadApplies true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市确定土地权属条例»
