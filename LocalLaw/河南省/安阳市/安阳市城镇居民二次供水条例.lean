import Std

/- 《安阳市城镇居民二次供水条例》
安阳市人民代表大会常务委员会 · 索引公布日 2019-01-03，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市城镇居民二次供水条例»

/- 原文
第八条　新建、改建、扩建的居民住宅对水压要求超过城镇公共供水管网水压标准的，应当配套建设城镇居民二次供水设施。
城镇居民二次供水设施应当与建筑主体工程同时设计、同时施工、同时验收。
城镇公共供水企业应当参与城镇居民二次供水设施设计方案的技术审查。
-/

/- 配建设施的适用工程与同步环节。新建、改建、扩建住宅的水压需求超过管网水压标准时应当配建，设施应与主体同时设计、施工及验收，公共供水企业应参与设计方案技术审查。 -/
inductive HousingWork where
  | newBuild | alteration | extension
  deriving DecidableEq

def requiresSecondaryFacility (_work : HousingWork) (exceedsStandard : Bool) : Bool :=
  exceedsStandard

def secondaryFacilityRequirements (work : HousingWork)
    (exceedsStandard facilityBuilt designTogether constructionTogether acceptanceTogether
      utilityParticipated : Bool) : Bool :=
  (!requiresSecondaryFacility work exceedsStandard || facilityBuilt) &&
    (!facilityBuilt || (designTogether && constructionTogether && acceptanceTogether &&
      utilityParticipated))

theorem excess_demand_requires_facility (work : HousingWork)
    (design construction acceptance review : Bool) :
    secondaryFacilityRequirements work true false design construction acceptance review =
      false := by
  rfl

example : secondaryFacilityRequirements .extension true true true true true true = true := by decide
example : secondaryFacilityRequirements .alteration true true true true false true = false := by decide

/- 原文
第二十条　计量水表应当经法定计量检定机构检定合格，并按照国家规定的周期进行检定或者到期轮换。经检定不合格的，应当予以更换。
-/

/- 水表检定与不合格更换。水表应经法定机构检定合格，并按规定周期检定或到期轮换；检定不合格应予更换。 -/
inductive MeterVerification where
  | qualifiedByStatutoryBody | failed | other
  deriving DecidableEq

def meterRequirements (status : MeterVerification)
    (periodicVerification dueRotation replaced : Bool) : Bool :=
  match status with
  | .qualifiedByStatutoryBody => periodicVerification || dueRotation
  | .failed => replaced
  | .other => false

theorem failed_meter_requires_replacement (verified rotated : Bool) :
    meterRequirements .failed verified rotated false = false := by rfl

example : meterRequirements .qualifiedByStatutoryBody false true false = true := by decide
example : meterRequirements .qualifiedByStatutoryBody false false false = false := by decide
example : meterRequirements .failed false false true = true := by decide

end LocalLaw.«河南省».«安阳市».«安阳市城镇居民二次供水条例»


/- 《安阳市城镇居民二次供水条例》
安阳市人民代表大会常务委员会 · 索引公布日 2019-01-03，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市城镇居民二次供水条例».Extra17

/- 原文
第十七条　城镇居民二次供水设施运行管理单位应当建立健全运行维护管理工作制度、服务规范和安全操作规程，并遵守下列规定：
（一）配备专（兼）职管理人员；
（二）避开用水高峰期蓄水；
（三）定期巡检，保障城镇居民二次供水设施正常运行，发生故障及时抢修；
（四）定期对水池（箱）等各类储水设备进行清洗消毒，每半年不得少于一次；
（五）定期进行水质检测，每季度不得少于一次，检测结果向用户公示；
（六）定期进行水压检测，每半年不得少于一次；
（七）建立运行维护管理档案，对运行情况、故障处理、清洗、消毒、检测、更新改造等逐一记录归档，并向当地供水主管部门和卫生健康主管部门备案；
（八）制定突发事件应急处置预案并定期组织演练；
（九）处理对城镇居民二次供水设施管理的投诉；
（十）法律、法规规定的其他要求。
-/

/- 城镇居民二次供水设施运行管理单位的管理义务及周期性要求。设施运行管理单位建立健全工作制度、服务规范和安全操作规程，并满足人员配备、蓄水时段、巡检和及时抢修等管理要求。储水设备清洗消毒和水压检测按半年逐期核对，水质检测按季度逐期核对且结果向用户公示。其余条件包括档案和两部门备案、应急预案和定期演练、投诉处理及其他法定义务。 -/
structure OperationRecord where
  workRules : Bool
  serviceStandards : Bool
  safeOperatingProcedures : Bool
  fullOrPartTimeManagers : Bool
  storageOutsidePeak : Bool
  regularInspections : Bool
  normalOperationSafeguarded : Bool
  promptRepairsWhenFailuresOccur : Bool
  tankCleaningAndDisinfectionByHalfYear : List Nat
  waterQualityTestsByQuarter : List Nat
  resultsDisclosedToUsers : Bool
  pressureTestsByHalfYear : List Nat
  individualOperationRecords : Bool
  filedWithLocalWaterAuthority : Bool
  filedWithLocalHealthAuthority : Bool
  emergencyPlan : Bool
  regularDrills : Bool
  complaintsHandled : Bool
  otherLegalRequirementsMet : Bool

def eachPeriodHasAtLeastOne (counts : List Nat) : Bool :=
  counts.all fun count => count ≥ 1

def meetsOperationDuties (record : OperationRecord) : Bool :=
  record.resultsDisclosedToUsers &&
  record.workRules && record.serviceStandards && record.safeOperatingProcedures &&
  record.fullOrPartTimeManagers && record.storageOutsidePeak &&
  record.regularInspections && record.normalOperationSafeguarded &&
  record.promptRepairsWhenFailuresOccur &&
  eachPeriodHasAtLeastOne record.tankCleaningAndDisinfectionByHalfYear &&
  eachPeriodHasAtLeastOne record.waterQualityTestsByQuarter &&
  eachPeriodHasAtLeastOne record.pressureTestsByHalfYear &&
  record.individualOperationRecords && record.filedWithLocalWaterAuthority &&
  record.filedWithLocalHealthAuthority && record.emergencyPlan &&
  record.regularDrills && record.complaintsHandled && record.otherLegalRequirementsMet

theorem missingWaterQualityDisclosure (record : OperationRecord)
    (missing : record.resultsDisclosedToUsers = false) :
    meetsOperationDuties record = false := by
  simp [meetsOperationDuties, missing]

def compliantYear : OperationRecord :=
  ⟨true, true, true, true, true, true, true, true, [1, 1], [1, 1, 1, 1],
    true, [1, 1], true, true, true, true, true, true, true⟩

example : meetsOperationDuties compliantYear = true := by decide
example : meetsOperationDuties
    { compliantYear with waterQualityTestsByQuarter := [2, 0, 1, 1] } = false := by decide
example : meetsOperationDuties
    { compliantYear with filedWithLocalHealthAuthority := false } = false := by decide

end LocalLaw.«河南省».«安阳市».«安阳市城镇居民二次供水条例».Extra17
