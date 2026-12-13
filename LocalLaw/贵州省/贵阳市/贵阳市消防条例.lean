import Std

/- 《贵阳市消防条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市消防条例»

/- 原文
第三条　消防工作贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
-/

/- 方针、原则与组织要求。分别记录消防工作方针、责任原则和组织要求。 -/
def fireGovernance (preventionFirst combinedPreventionAndResponse unifiedGovernment lawfulDepartmentOversight organizationResponsibility publicParticipation responsibilitySystem socialNetwork : Bool) : Bool :=
  preventionFirst && combinedPreventionAndResponse && unifiedGovernment && lawfulDepartmentOversight && organizationResponsibility && publicParticipation && responsibilitySystem && socialNetwork
theorem missingPublicParticipationFails (prevention combined government departments organizations system network : Bool) :
    fireGovernance prevention combined government departments organizations false system network = false := by
  simp [fireGovernance]
example : fireGovernance true true true true true true true true = true := by decide
example : fireGovernance true true true true true true false true = false := by decide

/- 原文
第十二条　物业服务企业应当将消防安全防范纳入物业管理范围，履行下列责任：
（一）建立健全消防安全制度，明确消防安全管理人；
（二）定期开展消防安全巡查, 消除火灾隐患；
（三）制定灭火和应急疏散预案；
（四）劝阻和制止占用、堵塞、封闭疏散通道、安全出口、消防车通道、消火栓等违法行为，劝阻和制止无效的，及时报告消防救援机构、派出所；
（五）管理维护共用消防设施，并且保持其完好有效。
-/

/- 物业消防管理职责。物业服务企业将消防安全防范纳入管理，履行制度、巡查、预案、必要报告及维护责任。 -/
def reportObstruction (violation interventionFailed : Bool) : Bool :=
  violation && interventionFailed
def propertyFireDuties (included rules manager inspections hazardsRemoved plans intervened reportRequired reported maintained effective : Bool) : Bool :=
  included && rules && manager && inspections && hazardsRemoved && plans && intervened &&
    (!reportRequired || reported) && maintained && effective
theorem ineffectiveInterventionTriggersReport : reportObstruction true true = true := by decide
example : propertyFireDuties true true true true true true true false false true true = true := by decide
example : propertyFireDuties true true true true true true true true false true true = false := by decide

/- 原文
第二十一条　物业服务企业承接物业服务项目时，应当查验服务管理区域内共用消防设施的技术资料和完好状况，做好查验、交接记录，并且将查验情况告知业主委员会；未成立业主委员会的，告知全体业主。
业主委员会应当将共用消防设施状况和消防安全防范列入物业管理实施情况内容，定期向业主大会报告。因存在火灾隐患，对共用消防设施进行维修、更新和改造，需要使用专项维修资金的，按照有关规定办理。
-/

/- 承接查验、通知与记录。承接项目时查验资料和状况、记录并告知相应主体，业委会负有定期报告职责，符合条件的维修资金按规定办理。 -/
inductive InspectionRecipient where
  | ownersCommittee | allOwners
  deriving DecidableEq
def inspectionRecipient (committeeExists : Bool) : InspectionRecipient :=
  if committeeExists then .ownersCommittee else .allOwners
def inspectionCompleted (inspectedDocuments inspectedCondition recordedInspection recordedHandover notified : Bool) : Bool :=
  inspectedDocuments && inspectedCondition && recordedInspection && recordedHandover && notified
def committeeReportingDuty (includedInManagementReport reportsPeriodically : Bool) : Bool :=
  includedInManagementReport && reportsPeriodically
def followsSpecialFundRules (fireHazard sharedFacilityWorks specialFundsNeeded : Bool) : Bool :=
  fireHazard && sharedFacilityWorks && specialFundsNeeded
theorem notifyOwnersWithoutCommittee : inspectionRecipient false = .allOwners := by rfl
example : inspectionRecipient true = .ownersCommittee := by decide
example : inspectionCompleted true true true false true = false := by decide
example : followsSpecialFundRules true true false = false := by decide

/- 原文
第二十二条　建设临时建筑物或者改变建筑物使用性质，用作人员密集场所的，应当依法报经自然资源和规划主管部门审批后，按照消防技术标准和管理规定对该建筑物的消防设施进行配套或者改造完善。
使用村民自建住宅开办餐馆、住宿、公共娱乐场所或者民间博物馆、陈列室的，应当遵守省的有关规定，并且由县级人民政府住房城乡建设等有关主管部门、乡（镇）人民政府督促设计、建造配套消防设施。
-/

/- 场所审批及相关督促职责。临时建筑或使用性质改变后用作人员密集场所须审批并完善配套，特定自建住宅用途遵守省规定并由有关机关督促。 -/
def requiresPlanningApproval (temporary changedUse crowdedUse : Bool) : Bool :=
  (temporary || changedUse) && crowdedUse
def crowdedUseRequirementsMet (approved suitableFacilities : Bool) : Bool :=
  approved && suitableFacilities
def villageResidenceDutiesMet (provincialRulesFollowed countyDepartmentSupervised townshipSupervised : Bool) : Bool :=
  provincialRulesFollowed && countyDepartmentSupervised && townshipSupervised
theorem changedCrowdedUseRequiresApproval (temporary : Bool) :
    requiresPlanningApproval temporary true true = true := by simp [requiresPlanningApproval]
example : requiresPlanningApproval true false true = true := by decide
example : requiresPlanningApproval true true false = false := by decide

/- 原文
第二十九条　下列人员应当按照规定参加消防安全培训：
（一）实施消防安全管理、建筑防火和自动消防设施施工、操作、检测、维护工作的人员，由消防安全专业培训机构进行培训；
（二）街道办事处负责人、村（居）民委员会负责人、专职消防队和志愿消防队的负责人、单位的消防安全责任人，由消防救援机构组织培训；
（三）公众聚集场所从业人员、人员密集场所的保安人员、物业服务企业的工作人员，由用人单位自行组织培训或者委托消防安全专业培训机构进行培训。
-/

/- 培训组织主体。依据参加人员所属类别确定培训组织主体，第三类可由用人单位组织或委托专业机构。 -/
inductive FireTrainingGroup where
  | professionals | leadershipAndResponsiblePersons | venueAndPropertyStaff
inductive FireTrainingOrganizer where
  | specializedProvider | rescueAgency | employer
  deriving DecidableEq
def permittedTrainingOrganizer (group : FireTrainingGroup) (organizer : FireTrainingOrganizer) : Bool :=
  match group with
  | .professionals => decide (organizer = .specializedProvider)
  | .leadershipAndResponsiblePersons => decide (organizer = .rescueAgency)
  | .venueAndPropertyStaff => decide (organizer = .employer ∨ organizer = .specializedProvider)
theorem fireRescueTrainsSecondGroup :
    permittedTrainingOrganizer .leadershipAndResponsiblePersons .rescueAgency = true := by decide
example : permittedTrainingOrganizer .venueAndPropertyStaff .specializedProvider = true := by decide
example : permittedTrainingOrganizer .professionals .employer = false := by decide

/- 原文
第四十三条　对违反本条例规定的行为，除本条例已明确规定或者法律、行政法规另有规定外，由消防救援机构实施处罚。
-/

/- 处罚机关的一般规则。存在违规，在条例未明确规定且法律、行政法规无另行规定时，由消防救援机构实施处罚。 -/
def defaultFirePenaltyAuthority (violation regulationExplicit lawOrAdministrativeRegulationOtherwise : Bool) : Bool :=
  violation && !regulationExplicit && !lawOrAdministrativeRegulationOtherwise
theorem outsideProvisionDisplacesDefault (violation explicit : Bool) :
    defaultFirePenaltyAuthority violation explicit true = false := by
  simp [defaultFirePenaltyAuthority]
example : defaultFirePenaltyAuthority true false false = true := by decide
example : defaultFirePenaltyAuthority true true false = false := by decide

/- 原文
第四十五条　消防救援机构和其他有关行政主管部门的工作人员在消防工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分。
-/

/- 工作人员处分。有关工作人员在消防工作中存在列明失职行为之一且尚不构成犯罪时依法处分。 -/
def fireWorkDiscipline (coveredStaff inFireWork neglect abuse favoritism crime : Bool) : Bool :=
  coveredStaff && inFireWork && (neglect || abuse || favoritism) && !crime
theorem crimeOutsideThisDisciplineBranch (staff work neglect abuse favoritism : Bool) :
    fireWorkDiscipline staff work neglect abuse favoritism true = false := by
  simp [fireWorkDiscipline]
example : fireWorkDiscipline true true false true false false = true := by decide
example : fireWorkDiscipline true false true true true false = false := by decide

/- 原文
第四十六条　本条例中下列用语的含义：
（一）公共消防设施：是指消防站、消防趸船、消防直升飞机停机场（坪）等消防训练和战勤保障设施，市政消火栓、消防水鹤、消防水池、消防水塔、消防取水码头、消防供水管网以及其他消防取水装置，消防车通道、消防安全疏散通道、防火间距、消防安全标志、户外消防安全宣传等设施，火警信号传输线路、户外通信机站及其配套设施，其他防火、灭火、抢险救援装备、器材。
（二）建筑消防设施：是指按照消防法律、法规和消防技术标准，配置在建筑物、构筑物中用于火灾报警、灭火、人员疏散、防火分隔、灭火救援设施的总称。具体包括：自动灭火系统、火灾自动报警以及消防联动控制系统、防烟排烟系统、消防通信以及火灾应急广播系统、消防供电配电系统，电气防火防爆设施、防火分隔设施、消防供水设施、火灾应急照明设施以及疏散通道、消防电梯、避难层、避难间、指示标志、消火栓、灭火器等设施和器材。
（三）消防控制室：是指设有火灾自动报警控制器和消防控制设备，专门用于接收、显示、处理火灾报警信号，控制有关消防设施的房间。
-/

/- 消防设施与消防控制室的用语分类。以用途类别和专用房间特征建模，保留三项定义。 -/
def publicFireFacility (responseSupport waterSupply accessOrEvacuation publicCommunication otherRescueEquipment : Bool) : Bool :=
  responseSupport || waterSupply || accessOrEvacuation || publicCommunication || otherRescueEquipment
def buildingFireFacility (installedInStructure standardsMet alarm suppression evacuation compartmentation rescue : Bool) : Bool :=
  installedInStructure && standardsMet && (alarm || suppression || evacuation || compartmentation || rescue)
def fireControlRoom (automaticAlarmController fireControlEquipment dedicatedSignalProcessingAndControl : Bool) : Bool :=
  automaticAlarmController && fireControlEquipment && dedicatedSignalProcessingAndControl
theorem controlRoomRequiresDedicatedPurpose (controller equipment : Bool) :
    fireControlRoom controller equipment false = false := by simp [fireControlRoom]
example : fireControlRoom true true true = true := by decide
example : buildingFireFacility false true true false false false false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市消防条例»
