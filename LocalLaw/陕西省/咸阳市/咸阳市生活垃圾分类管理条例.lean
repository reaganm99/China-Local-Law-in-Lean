import Std

/- 《咸阳市生活垃圾分类管理条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2023-05-08，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
-/

/- 生活垃圾定义。固体废物来自日常生活、服务日常生活的活动，或依法视为生活垃圾的，属于该定义。 -/
def is_domestic_waste (solidWaste qualifyingOriginOrLegalDeeming : Bool) : Bool :=
  solidWaste && qualifyingOriginOrLegalDeeming

theorem is_domestic_waste_requires_qualifyingOriginOrLegalDeeming (solidWaste : Bool) :
    is_domestic_waste solidWaste false = false := by
  simp [is_domestic_waste]

example : is_domestic_waste true true = true := by decide
example : is_domestic_waste true false = false := by decide

/- 原文
第八条　环境卫生主管部门是本行政区域内生活垃圾分类管理的主管部门，负责生活垃圾管理工作的督促指导以及生活垃圾分类投放、分类收集、分类运输、分类处理的监督管理等工作。
发展与改革、工业和信息化、教育、科技、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、商务、文化旅游、市场监督管理、机关事务管理、邮政管理等部门按照各自职责做好生活垃圾分类管理相关工作。
-/

/- 环境卫生主管部门。条文安排行政区域内的环境卫生主管部门对分类投放、收集、运输和处理实施监督管理。 -/
def is_sanitation_supervision_stage (sortedDisposal sortedCollection sortedTransport sortedTreatment : Bool) : Bool :=
  sortedDisposal || sortedCollection || sortedTransport || sortedTreatment

theorem is_sanitation_supervision_stage_accepts_sortedTreatment (sortedDisposal sortedCollection sortedTransport : Bool) :
    is_sanitation_supervision_stage sortedDisposal sortedCollection sortedTransport true = true := by
  simp [is_sanitation_supervision_stage, Bool.or_assoc]

example : is_sanitation_supervision_stage false false false true = true := by decide
example : is_sanitation_supervision_stage false false false false = false := by decide

/- 原文
第二十条　纳入本市城乡规划的生活垃圾收集、转运、处理、应急处置设施建设用地，未经法定程序，任何单位和个人不得擅自占用或者改变用途。
-/

/- 规划设施用地保护。规划纳入的设施建设用地未经法定程序，禁止擅自占用或者改变用途。 -/
def is_land_use_violation (plannedFacilityLand lacksLegalProcedure occupationOrRepurposing : Bool) : Bool :=
  plannedFacilityLand && lacksLegalProcedure && occupationOrRepurposing

theorem is_land_use_violation_requires_occupationOrRepurposing (plannedFacilityLand lacksLegalProcedure : Bool) :
    is_land_use_violation plannedFacilityLand lacksLegalProcedure false = false := by
  simp [is_land_use_violation]

example : is_land_use_violation true true true = true := by decide
example : is_land_use_violation true true false = false := by decide

/- 原文
第三十五条　本市生活垃圾分为以下四类：
（一）可回收物，是指适宜回收和资源利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废充电电池、废灯管、弃置药品、废水银产品、废日用化学品等；
（三）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾。主要包括食材废料、剩菜剩饭、菜根菜叶、果皮、废弃食用油脂等；
（四）其他垃圾，是指除可回收物、有害垃圾和厨余垃圾外的生活垃圾，包括卫生用纸、一次性餐具、烟蒂、清扫渣土等。
农村地区的生活垃圾分类可以根据国家有关标准并结合本地实际适当调整。
-/

/- 农村分类的适当调整。农村地区的分类调整可以根据国家有关标准并结合本地实际进行。 -/
def is_rural_classification_adjustment (ruralArea basedOnNationalStandards reflectsLocalConditions : Bool) : Bool :=
  ruralArea && basedOnNationalStandards && reflectsLocalConditions

theorem is_rural_classification_adjustment_requires_reflectsLocalConditions (ruralArea basedOnNationalStandards : Bool) :
    is_rural_classification_adjustment ruralArea basedOnNationalStandards false = false := by
  simp [is_rural_classification_adjustment]

example : is_rural_classification_adjustment true true true = true := by decide
example : is_rural_classification_adjustment true true false = false := by decide

/- 原文
第四十五条　生活垃圾收集、运输单位应当按照技术标准、行业规范和操作规程进行收集、运输，并遵守下列作业要求：
（一）向社会公布服务电话以及分类收集、分类运输时间及运输去向等信息；
（二）配备符合要求的收集、运输设备和作业人员，并保持运输工具功能完好、标识明显、外观整洁；
（三）按照规定的时间、路线和要求分类收集、分类运输生活垃圾；
（四）及时将生活垃圾运送至集中收集设施或者符合规定的中转、处理场所，不得遗撒、滴漏污水，不得随意倾倒、丢弃、堆放生活垃圾；
（五）建立管理台账，记录生活垃圾来源、种类、数量、去向等；
（六）国家、省和本市的其他规定。
-/

/- 分类收运台账。收集运输单位应建立台账，记录生活垃圾来源、种类、数量、去向。 -/
def has_transport_ledger_fields (sourceRecorded categoryRecorded amountRecorded destinationRecorded : Bool) : Bool :=
  sourceRecorded && categoryRecorded && amountRecorded && destinationRecorded

theorem has_transport_ledger_fields_requires_destinationRecorded (sourceRecorded categoryRecorded amountRecorded : Bool) :
    has_transport_ledger_fields sourceRecorded categoryRecorded amountRecorded false = false := by
  simp [has_transport_ledger_fields, Bool.and_assoc]

example : has_transport_ledger_fields true true true true = true := by decide
example : has_transport_ledger_fields true true true false = false := by decide

/- 原文
第四十六条　生活垃圾处理单位应当按照国家、省和本市有关规定和技术标准分类处理生活垃圾：
（一）可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处理；
（二）有害垃圾按照相关规定进行无害化处理；属于危险废物的，按照危险废物处理；
（三）厨余垃圾采用生化处理、脱水后焚烧等方式进行资源化利用、无害化处理；
（四）其他垃圾应当由符合规定的生活垃圾终端处理单位进行处理。
-/

/- 其他垃圾终端处理。第四项要求其他垃圾由符合规定的生活垃圾终端处理单位处理。 -/
def uses_compliant_residual_treatment (residualWaste compliantTerminalOperator : Bool) : Bool :=
  residualWaste && compliantTerminalOperator

theorem uses_compliant_residual_treatment_requires_compliantTerminalOperator (residualWaste : Bool) :
    uses_compliant_residual_treatment residualWaste false = false := by
  simp [uses_compliant_residual_treatment]

example : uses_compliant_residual_treatment true true = true := by decide
example : uses_compliant_residual_treatment true false = false := by decide

/- 原文
第四十七条　生活垃圾处理单位应当按照技术标准、行业规范和操作规程进行处理，并遵守下列作业要求：
（一）按照规定配置处理设施以及管理、操作人员；
（二）保持生活垃圾处理设施、设备正常运行，对接收的生活垃圾及时进行处理，防止或者减少对周边环境造成污染；
（三）按照技术标准分类处理生活垃圾，不得将已分类的生活垃圾混合处理；
（四）对废水、废气、废渣、噪声、土壤采取污染防治措施，对周边环境造成污染的，按照规定进行修复；
（五）建立管理台账，定期向环境卫生主管部门报送接收、处理生活垃圾的来源、数量、类别等信息；
（六）定期向社会公开年度环境报告书、生活垃圾处理设施主要污染物排放数据、环境检测等信息；
（七）有关生活垃圾分类处理的其他作业要求。
-/

/- 处理信息定期报送。第五项要求将接收和处理的生活垃圾来源、数量、类别等信息，定期报送环境卫生主管部门。 -/
def has_treatment_reporting_elements (sourceAmountCategory periodicReport sanitationAuthority : Bool) : Bool :=
  sourceAmountCategory && periodicReport && sanitationAuthority

theorem has_treatment_reporting_elements_requires_sanitationAuthority (sourceAmountCategory periodicReport : Bool) :
    has_treatment_reporting_elements sourceAmountCategory periodicReport false = false := by
  simp [has_treatment_reporting_elements]

example : has_treatment_reporting_elements true true true = true := by decide
example : has_treatment_reporting_elements true true false = false := by decide

/- 原文
第六十九条　建筑垃圾、工业固体废物、农业固体废物和危险废物的管理依照相关法律、法规执行。
-/

/- 其他废物管理依据。条文将建筑垃圾、工业固体废物、农业固体废物、危险废物指向相关法律法规。 -/
def is_separately_regulated_waste (constructionWaste industrialSolidWaste agricultureSolidWaste hazardousWaste : Bool) : Bool :=
  constructionWaste || industrialSolidWaste || agricultureSolidWaste || hazardousWaste

theorem is_separately_regulated_waste_accepts_hazardousWaste (constructionWaste industrialSolidWaste agricultureSolidWaste : Bool) :
    is_separately_regulated_waste constructionWaste industrialSolidWaste agricultureSolidWaste true = true := by
  simp [is_separately_regulated_waste, Bool.or_assoc]

example : is_separately_regulated_waste false false false true = true := by decide
example : is_separately_regulated_waste false false false false = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市生活垃圾分类管理条例»
