import Std

/- 《铜川市城市生活饮用水二次供水管理条例》
铜川市人民代表大会常务委员会 · 索引公布日 2018-08-24，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市城市生活饮用水二次供水管理条例»

/- 原文
第二条　本条例所称城市生活饮用水二次供水（以下简称二次供水），是指通过二次供水设施将城市公共供水储存、加压后提供给用户的供水方式。
本条例所称二次供水设施，是指从城市公共供水管网取水点阀门位置至用户计量水表前设施的总称，包括泵房、水箱（池）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。
-/

/- 二次供水方式的定义。公共供水通过设施储存、加压后向用户提供，缺少加压不满足定义。 -/
def secondarySupplyRequiresPressureRule (publicSupply throughFacilities stored pressurized delivered : Bool) : Bool :=
  publicSupply && throughFacilities && stored && pressurized && delivered

theorem secondarySupplyRequiresPressure (a b c d : Bool) : secondarySupplyRequiresPressureRule a b c false d = false := by
  simp [secondarySupplyRequiresPressureRule]

example : secondarySupplyRequiresPressureRule true true true true true = true := by decide
example : secondarySupplyRequiresPressureRule true true true false true = false := by decide

/- 原文
第九条　二次供水设施的设计方案须经卫生主管部门和供水单位参与技术审查。
-/

/- 技术审查参与方。卫生主管部门与供水单位均须参与设计方案的技术审查。 -/
def designReviewRequiresSupplierRule (healthAuthority supplier : Bool) : Bool :=
  healthAuthority && supplier

theorem designReviewRequiresSupplier (a : Bool) : designReviewRequiresSupplierRule a false = false := by
  simp [designReviewRequiresSupplierRule]

example : designReviewRequiresSupplierRule true true = true := by decide
example : designReviewRequiresSupplierRule true false = false := by decide

/- 原文
第十条　二次供水设施的设计、施工，应当执行国家和本省有关规范和标准，并符合下列要求:
（一）水表出户、一户一表、计量到户；
（二）储水设施的容积、加压设施、管道口径符合与城市公共供水管网连接的条件和管理要求；
（三）储水设施应当独立设置，生活饮用水、消防用水不得合用储水设施；
（四）储水设施应当密封，防鼠、防尘、防渗漏、耐腐蚀；
（五）涉水材料应当符合国家和本省相关质量标准和饮用水卫生标准，不得使用国家和本省明令禁止或淘汰的管材、配件、设备以及其他非环保储水设施；
（六）储水设施和泵房周围2米范围内不得有污水管线，10米范围内不得设置化粪池、渗水井和其他有污染的设施，不得堆放有毒、有害、易腐蚀物质；
（七）二次供水设施周边应当设置必要的安防设施；
（八）法律、法规和规章规定的其他要求。
-/

/- 第一项计量要求。水表出户、一户一表和计量到户均是第一项的条件。 -/
def meteringRequiresHouseholdMeasurementRule (outside onePerHousehold householdMeasurement : Bool) : Bool :=
  outside && onePerHousehold && householdMeasurement

theorem meteringRequiresHouseholdMeasurement (a b : Bool) : meteringRequiresHouseholdMeasurementRule a b false = false := by
  simp [meteringRequiresHouseholdMeasurementRule]

example : meteringRequiresHouseholdMeasurementRule true true true = true := by decide
example : meteringRequiresHouseholdMeasurementRule true true false = false := by decide

/- 原文
第十一条　二次供水设施完工后，建设单位应当按照有关技术规范，进行冲洗、试压、消毒等，经具有法定资质的水质检测机构检测合格并出具《水质检测报告》。
-/

/- 完工后的水质检测报告。合格报告须由具备法定资质的检测机构在检测合格后出具。 -/
def waterReportRequiresQualifiedTesterRule (qualified passed reportIssued : Bool) : Bool :=
  qualified && passed && reportIssued

theorem waterReportRequiresQualifiedTester (a b : Bool) : waterReportRequiresQualifiedTesterRule false a b = false := by
  simp [waterReportRequiresQualifiedTesterRule]

example : waterReportRequiresQualifiedTesterRule true true true = true := by decide
example : waterReportRequiresQualifiedTesterRule false true true = false := by decide

/- 原文
第十四条　二次供水设施运行维护管理单位应当建立健全二次供水设施运行维护管理工作制度、服务规范和安全操作规程，并遵守下列规定：
（一）在用水低谷时间蓄水；
（二）水泵机组运行噪音不得高于国家规定的环境噪声标准；
（三）屋顶水箱及裸露在外的二次供水设施应当按照规范和异常寒冷天气正常供水的要求，采取防污、防腐、防冻措施；
（四）及时修复、更新锈蚀、损坏、老化的二次供水设施及部件；
（五）落实治安防范责任和突发事件应急管理措施，对二次供水设施实施封闭式管理；
（六）建立二次供水设施运行维护管理档案，对运行情况、故障处理、清洗、消毒、检验、更新改造等逐一记录归档。
-/

/- 运行维护档案。运行情况、故障处理、清洗、消毒、检验、更新改造须逐一记录归档。 -/
def maintenanceArchiveRequiresInspectionRule (operation faults cleaning disinfection inspection upgrades : Bool) : Bool :=
  operation && faults && cleaning && disinfection && inspection && upgrades

theorem maintenanceArchiveRequiresInspection (a b c d e : Bool) : maintenanceArchiveRequiresInspectionRule a b c d false e = false := by
  simp [maintenanceArchiveRequiresInspectionRule]

example : maintenanceArchiveRequiresInspectionRule true true true true true true = true := by decide
example : maintenanceArchiveRequiresInspectionRule true true true true false true = false := by decide

/- 原文
第十八条　直接从事二次供水设施运行维护、清洗消毒等工作的人员应当经卫生知识培训和健康检查，取得健康合格证明后方可上岗，并每年进行一次健康检查。
-/

/- 直接作业人员的上岗前资格。直接作业人员须完成卫生知识培训及健康检查并取得健康合格证明后才可上岗。 -/
def directWorkRequiresHealthCertificateRule (training examined certificate : Bool) : Bool :=
  training && examined && certificate

theorem directWorkRequiresHealthCertificate (a b : Bool) : directWorkRequiresHealthCertificateRule a b false = false := by
  simp [directWorkRequiresHealthCertificateRule]

example : directWorkRequiresHealthCertificateRule true true true = true := by decide
example : directWorkRequiresHealthCertificateRule true true false = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市城市生活饮用水二次供水管理条例»
