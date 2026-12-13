import Std

/- 《鸡西市城市二次供水管理条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市城市二次供水管理条例»

/- 原文
第十条　城市新建、改建、扩建工程项目需要增加城市公共供水，并需要接入已有城市二次供水泵站的，按照建筑面积和实际用水量合理确定城市二次供水泵站改扩建工程量。
-/

/- 已有泵站的改扩建工程量。新改扩建项目同时需要增加公共供水和接入已有泵站时，以建筑面积和实际用水量合理确定工程量 -/
def pumpExpansionAssessment (newOrAlteredOrExpanded additionalSupply existingStationConnection : Bool)
    (buildingArea actualWaterUse : Nat) : Option (Nat × Nat) :=
  if newOrAlteredOrExpanded && additionalSupply && existingStationConnection
  then some (buildingArea, actualWaterUse)
  else none
theorem existingConnectionRequired (area water : Nat) :
    pumpExpansionAssessment true true false area water = none := by rfl
example : pumpExpansionAssessment true true true 800 30 = some (800, 30) := by decide
example : pumpExpansionAssessment true false true 800 30 = none := by decide

/- 原文
第十三条　城市二次供水工程设计和施工应当符合国家和地方二次供水设施卫生标准、二次供水工程技术规程，并符合下列规定：
（一）应当独立设置、封闭管理，不得与消防、非饮用水等设施混用；
（二）应当设置防倒流污染、饮用水消毒等安全供水设施；
（三）储水设施符合内壁光洁、不渗漏、加盖加锁、防冻保暖、防潮防涝等要求；
（四）法律、法规规定的其他要求。
-/

/- 一般合规与设施分设要求。工程设计和施工应符合相应标准规程，设施独立设置、封闭管理且不得混用 -/
def secondarySupplySeparation (standards followedTechnicalRules independent closed shared otherLegalRequirements : Bool) :
    Bool :=
  standards && followedTechnicalRules && independent && closed && !shared && otherLegalRequirements
theorem sharedFacilitiesFail (standards rules independent closed other : Bool) :
    secondarySupplySeparation standards rules independent closed true other = false := by
  simp [secondarySupplySeparation]
example : secondarySupplySeparation true true true true false true = true := by decide
example : secondarySupplySeparation true true false true false true = false := by decide

/- 原文
第十八条　城市二次供水运行管理单位应当严格执行安全操作、卫生管理、治安保卫、优质服务等有关法规、标准规范和安全规程，并遵守下列规定：
（一）配备专（兼）职卫生管理人员，加强日常管理，提供优质服务；
（二）避开用水高峰期蓄水；
（三）对城市二次供水设施实施封闭式管理；
（四）落实人防技防措施，制定突发事件应急处置预案并定期组织演练；
（五）按规定定期对水池（箱）等各类储水设备进行清洗消毒；
（六）建立城市二次供水设施运行维护管理档案和卫生管理档案，对运行情况、故障处理、清洗消毒、检验检测、更新改造等逐一记录归档备案；
（七）直接从事供、管水人员应当经过卫生知识培训及体检合格后方可上岗工作，并每年进行一次健康检查；
（八）及时修复、更新锈蚀、损坏、老化的二次供水设施及部件；
（九）凡患有可能影响生活饮用水卫生的疾病的人员和病原携带者，不得直接从事城市二次供水相关工作；
（十）法律、法规规定的其他要求。
-/

/- 日常管理、档案及人员管理要件。落实人员配备、服务、蓄水时段、管理、演练、档案、上岗和设施更新要求 -/
inductive SupplyRecord where
  | operation | faults | scheduledSanitation | inspection | renovation
deriving DecidableEq
def requiredSupplyRecords (operationsArchive hygieneArchive : Bool) (filed : List SupplyRecord) : Bool :=
  operationsArchive && hygieneArchive &&
    ([.operation, .faults, .scheduledSanitation, .inspection, .renovation] : List SupplyRecord).all
      (fun entry => filed.contains entry)
def routineSupplyManagement (hygieneStaff dailyManagement qualityService filledOffPeak
    closedManagement contingencyPlan periodicDrills repairedOrRenewed : Bool) : Bool :=
  hygieneStaff && dailyManagement && qualityService && filledOffPeak && closedManagement &&
    contingencyPlan && periodicDrills && repairedOrRenewed
def directSupplyWork (hygieneTraining medicallyCleared annualCheck excludedByHealthRule : Bool) : Bool :=
  hygieneTraining && medicallyCleared && annualCheck && !excludedByHealthRule
theorem directWorkRequiresMedicalClearance (training annual excluded : Bool) :
    directSupplyWork training false annual excluded = false := by
  simp [directSupplyWork]
example : directSupplyWork true true true false = true := by decide
example : directSupplyWork true true false false = false := by decide
example : requiredSupplyRecords true true [.operation, .faults, .scheduledSanitation, .inspection] = false := by decide

/- 原文
第二十八条　本条例相关用语的含义如下：
（一）城市供水单位是指采取由水源集中取水，经统一净化处理和消毒后，由输水管网送至用户的供水方式的单位。其职责是向用户供应符合国家相关标准的生活、生产用水。
（二）城市二次供水运行管理单位是指城市供水单位、二次供水设施产权单位、二次供水设施使用单位、物业及其他对城市二次供水设施进行维修维护的运行管理单位。
-/

/- 单位分类与供水职责。界定城市供水单位和二次供水运行管理单位，前者须供应符合国家相关标准的生活、生产用水 -/
inductive SupplyOperatorKind where
  | citySupplier | facilityOwner | facilityUser | propertyService | other
def municipalSupplyModel (centralIntake uniformTreatment distributedThroughNetwork : Bool) : Bool :=
  centralIntake && uniformTreatment && distributedThroughNetwork
def municipalSupplyDuty (lifeWaterMeetsStandard productionWaterMeetsStandard : Bool) : Bool :=
  lifeWaterMeetsStandard && productionWaterMeetsStandard
def secondarySupplyOperator (kind : SupplyOperatorKind) (operatesAndMaintains : Bool) : Bool :=
  match kind with
  | .citySupplier | .facilityOwner | .facilityUser | .propertyService => true
  | .other => operatesAndMaintains
theorem maintenanceOperatorIncluded : secondarySupplyOperator .other true = true := by rfl
example : secondarySupplyOperator .facilityOwner true = true := by decide
example : secondarySupplyOperator .other false = false := by decide
example : municipalSupplyDuty true false = false := by decide

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市城市二次供水管理条例»
