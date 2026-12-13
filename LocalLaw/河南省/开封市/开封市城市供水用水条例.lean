import Std

/- 《开封市城市供水用水条例》
开封市人民代表大会常务委员会 · 索引公布日 2024-04-27，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
-/

namespace LocalLaw.«河南省».«开封市».«开封市城市供水用水条例»

/- 原文
第二条　本市行政区域内城市供水用水及相关管理活动，适用本条例。
本条例所称城市供水，是指城市公共供水、自建设施供水和二次供水。
本条例所称城市供水单位，包括城市公共供水单位、自建设施供水单位和二次供水运行管理单位。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 适用范围。核对城市供水用水或相关管理活动位于本市行政区域。 -/
def cityWaterScopeRule (withinCity urbanWaterActivity : Bool) : Bool := withinCity && urbanWaterActivity
theorem cityWaterScope (urbanWaterActivity : Bool) (h : cityWaterScopeRule false urbanWaterActivity = true) : False := by
  simp [cityWaterScopeRule] at h
example : cityWaterScopeRule true true = true := by decide
example : cityWaterScopeRule true false = false := by decide

/- 原文
第五条　市人民政府城市管理部门和县、祥符区人民政府确定的城市供水行政主管部门，负责本行政区域内城市供水的监督管理工作。
市人民政府城市管理部门对各县、祥符区城市供水工作进行监督指导。
发展改革、财政、自然资源和规划、住房城乡建设、水利、生态环境、卫生健康、公安、应急管理、市场监管等部门应当按照各自职责，共同做好城市供水监督管理工作。
-/

/- 市级监督指导。对县、祥符区城市供水工作实行市级监督指导。 -/
def cityOversightRule (countyOrXiangfuWaterWork cityOversightProvided : Bool) : Bool := !countyOrXiangfuWaterWork || cityOversightProvided
theorem cityOversight (cityOversightProvided : Bool) (h : cityOversightRule true cityOversightProvided = true) : cityOversightProvided = true := by
  simpa [cityOversightRule] using h
example : cityOversightRule false false = true := by decide
example : cityOversightRule true false = false := by decide

/- 原文
第九条　城市供水单位应当建立供水设施的管理、维护、巡查、事故处理等制度，对供水设施定期检测，发现供水设施因老化、损坏等原因致使漏损或者供水水质、水压不符合标准的，应当及时维修、更新或者改造，确保供水设施安全运行。
城市公共供水单位应当实行智慧水务管理，建立供水管线信息系统，将供水管线信息接入城市智慧管理平台，并将新建、改建、扩建、废弃的供水管线信息档案及时报送城市建设档案管理机构。
城市供水单位因办理管线选址及规划手续需要地下管线综合管理信息的，城市建设档案管理机构应当及时提供。
-/

/- 管线档案报送。公共供水单位对所列变动的管线档案应及时报送。 -/
def pipelineArchiveFilingRule (listedPublicPipelineChange timelyFiling : Bool) : Bool := !listedPublicPipelineChange || timelyFiling
theorem pipelineArchiveFiling (timelyFiling : Bool) (h : pipelineArchiveFilingRule true timelyFiling = true) : timelyFiling = true := by
  simpa [pipelineArchiveFilingRule] using h
example : pipelineArchiveFilingRule false false = true := by decide
example : pipelineArchiveFilingRule true false = false := by decide

/- 原文
第十二条　新建住宅小区竣工验收合格，且其供水设施符合有关技术标准和专业技术规范的，建设单位应当无偿将物业管理区域内的供水设施移交给城市公共供水单位运行管理，同时移交配套设备、地下管网工程图等资料，城市公共供水单位应当接收。
已建住宅小区的供水设施尚未移交城市公共供水单位运行管理的，由城市供水行政主管部门组织城市公共供水单位、有相关资质的专业检测机构等对供水设施进行检测评估。经检测评估符合前款规定移交条件的，移交城市公共供水单位运行管理；不符合移交条件的，在更新改造完成后，按照前款规定移交城市公共供水单位运行管理。
住宅小区居民二次供水设施更新改造与移交的具体办法，由市、县、祥符区人民政府制定。
-/

/- 新建小区移交。新建住宅小区在竣工验收合格且设施符合相关标准和规范时进入移交流程。 -/
def newEstateTransferRule (acceptancePassed facilityCompliant : Bool) : Bool := acceptancePassed && facilityCompliant
theorem newEstateTransfer (facilityCompliant : Bool) (h : newEstateTransferRule false facilityCompliant = true) : False := by
  simp [newEstateTransferRule] at h
example : newEstateTransferRule true true = true := by decide
example : newEstateTransferRule true false = false := by decide

/- 原文
第十五条　城市公共供水设施的管理维护责任以城市公共供水单位的注册水表为界，注册水表出水端之前的供水设施由城市公共供水单位负责管理和维护；注册水表出水端之后的供水设施由用户或者产权人负责管理和维护。
-/

/- 设施维护责任。注册水表出水端之前归公共供水单位管理维护，之后归用户或产权人。 -/
def meterMaintenanceRule (beforeOutlet assignedToUtility : Bool) : Bool := beforeOutlet == assignedToUtility
theorem meterMaintenance (assignedToUtility : Bool) (h : meterMaintenanceRule false assignedToUtility = true) : assignedToUtility = false := by
  simpa [meterMaintenanceRule] using h
example : meterMaintenanceRule false false = true := by decide
example : meterMaintenanceRule false true = false := by decide

/- 原文
第三十条　任何单位或者个人不得实施下列行为：
（一）在安全保护范围内，修建建（构）筑物、挖坑取土、开沟挖渠，堆放易燃、易爆、有毒、有害等物质；
（二）擅自改装、拆除或者迁移供水设施，擅自启闭供水阀门；
（三）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接；
（四）未经城市公共供水单位同意，擅自将自建设施等供水用水管网系统与城市公共供水管网系统连接；
（五）在城市公共供水管网系统上直接装泵抽水或者安装影响正常供水的其他设施；
（六）盗用或者转供城市公共供水；
（七）其他损害城市公共供水设施、影响城市公共供水管网使用功能或者危害城市公共供水安全的行为。
-/

/- 自建设施管网接入。对接城市公共供水管网须取得公共供水单位同意。 -/
def selfBuiltNetworkConsentRule (selfBuiltConnection utilityConsent : Bool) : Bool := !selfBuiltConnection || utilityConsent
theorem selfBuiltNetworkConsent (utilityConsent : Bool) (h : selfBuiltNetworkConsentRule true utilityConsent = true) : utilityConsent = true := by
  simpa [selfBuiltNetworkConsentRule] using h
example : selfBuiltNetworkConsentRule false false = true := by decide
example : selfBuiltNetworkConsentRule true false = false := by decide

/- 原文
第三十三条　二次供水是指通过二次供水设施将城市公共供水经过储存、加压，再次供给使用的供水方式。
二次供水设施，是指为二次供水设置的泵房、储水池（箱）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。
二次供水设施应当与建筑物主体工程同时设计、同时施工、同时验收。二次供水设施经验收合格后方可投入使用。
-/

/- 二次供水设施投入使用。设施投入使用以已通过验收为条件。 -/
def secondarySupplyUseRule (inUse acceptancePassed : Bool) : Bool := !inUse || acceptancePassed
theorem secondarySupplyUse (acceptancePassed : Bool) (h : secondarySupplyUseRule true acceptancePassed = true) : acceptancePassed = true := by
  simpa [secondarySupplyUseRule] using h
example : secondarySupplyUseRule false false = true := by decide
example : secondarySupplyUseRule true false = false := by decide

/- 原文
第三十四条　二次供水设施的设计和施工应当符合国家有关建设标准和工程技术规范，其设计方案应当满足与城市公共供水管网连接的条件和要求，不得影响城市公共供水管网的正常供水。
二次供水设施及泵房应当独立设置，配套建设监控、入侵报警等安全技术防范系统，实行封闭式管理，不得与消防、非生活用水等设施混用；与城市公共供水管网连接时，应当加装符合国家标准的防倒流装置，并按照规定落实其他安全保障措施。
-/

/- 二次供水设计方案。设计方案应满足接入条件，且不得影响公共管网正常供水。 -/
def secondarySupplyDesignRule (connectionConditionsMet normalSupplyPreserved : Bool) : Bool := connectionConditionsMet && normalSupplyPreserved
theorem secondarySupplyDesign (normalSupplyPreserved : Bool) (h : secondarySupplyDesignRule false normalSupplyPreserved = true) : False := by
  simp [secondarySupplyDesignRule] at h
example : secondarySupplyDesignRule true true = true := by decide
example : secondarySupplyDesignRule true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市城市供水用水条例»
