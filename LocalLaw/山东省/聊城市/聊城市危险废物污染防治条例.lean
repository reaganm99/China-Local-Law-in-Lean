import Std

/- 《聊城市危险废物污染防治条例》
聊城市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市危险废物污染防治条例»

/- 原文
第一条　为了加强危险废物管理，防治危险废物污染，保障公众健康，维护生态安全，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强危险废物管理和防治危险废物污染均属立法目的 -/
def wasteManagementPurposes (strengthenManagement preventPollution : Bool) : Bool := strengthenManagement && preventPollution

theorem wasteManagementPurposesApplies : wasteManagementPurposes true true = true := by decide

example : wasteManagementPurposes true true = true := by decide
example : wasteManagementPurposes true false = false := by decide

/- 原文
第二条　本市行政区域内危险废物污染的防治及其监督管理，适用本条例。法律、法规对危险废物管理另有规定的，从其规定。
-/

/- 属地适用。本市的危险废物污染防治及监督管理适用本条例，另有规定时从其规定 -/
def localWasteScope (withinCity pollutionControlOrOversight otherProvision : Bool) : Bool := withinCity && pollutionControlOrOversight && !otherProvision

theorem localWasteScopeApplies : localWasteScope true true false = true := by decide

example : localWasteScope true true false = true := by decide
example : localWasteScope true true true = false := by decide

/- 原文
第三条　危险废物污染防治坚持预防为主、防治结合、全程控制、分类管理、污染担责，遵循减量化、资源化、无害化原则。
-/

/- 管理原则。污染防治坚持全程控制、分类管理和污染担责 -/
def wasteControlPrinciples (fullProcess classified polluterResponsibility : Bool) : Bool := fullProcess && classified && polluterResponsibility

theorem wasteControlPrinciplesApplies : wasteControlPrinciples true true true = true := by decide

example : wasteControlPrinciples true true true = true := by decide
example : wasteControlPrinciples true false true = false := by decide

/- 原文
第四条　本市各级人民政府对本行政区域内危险废物污染防治工作负责。
市人民政府生态环境主管部门对危险废物污染防治工作实施统一监督管理。
市、县（市、区）人民政府其他有关部门按照下列规定做好本行政区域内的危险废物污染防治监督管理工作：
（一）卫生健康部门对医疗废物收集、运送、贮存、处置活动中的疾病防治工作实施监督管理；
（二）交通运输部门负责危险废物道路运输的监督管理；
（三）农业农村部门负责农药生产者、经营者、使用者履行农药包装废弃物回收处理义务的监督管理；
（四）发展改革、教育体育、科学技术、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、商务、投资促进、应急管理、城市管理（综合行政执法）等部门，在各自职责范围内负责危险废物污染防治的监督管理工作。
-/

/- 统一监督机关。市生态环境主管部门实施统一监督管理 -/
def unifiedWasteOversight (municipal ecologyDepartment : Bool) : Bool := municipal && ecologyDepartment

theorem unifiedWasteOversightApplies : unifiedWasteOversight true true = true := by decide

example : unifiedWasteOversight true true = true := by decide
example : unifiedWasteOversight false true = false := by decide

/- 原文
第十条　生态环境主管部门和市、县（市、区）人民政府负有危险废物污染防治监督管理职责的其他部门，应当对下列危险废物加强监督管理，定期开展排查，全面掌握其产生、贮存、利用、处置以及环境管理现状：
（一）易燃、易爆、剧毒和易产生化学反应的危险废物；
（二）金属表面处理、有色金属冶炼所产生的危险废物；
（三）精（蒸）馏残渣、焚烧处置残渣等危险废物。
-/

/- 定期排查。主管部门对金属表面处理产生的危险废物定期排查 -/
def metalWasteInspection (responsibleDepartment metalTreatmentWaste : Bool) : Bool := responsibleDepartment && metalTreatmentWaste

theorem metalWasteInspectionApplies : metalWasteInspection true true = true := by decide

example : metalWasteInspection true true = true := by decide
example : metalWasteInspection false true = false := by decide

/- 原文
第十三条　对危险废物产生、收集、贮存、运输、利用或者处置中违反本条例规定的行为，应予处罚的，依照有关法律、法规的规定处置；构成犯罪的，依法追究刑事责任。
生态环境主管部门或者市、县（市、区）人民政府其他有关部门，在履行危险废物污染防治监督管理职责时，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 监管失职处分。监管履职存在条文列举行为时对负有责任的领导及其他直接责任人员依法处分 -/
def wasteOversightDiscipline (oversightDuty specifiedMisconduct responsiblePerson : Bool) : Bool := oversightDuty && specifiedMisconduct && responsiblePerson

theorem wasteOversightDisciplineApplies : wasteOversightDiscipline true true true = true := by decide

example : wasteOversightDiscipline true true true = true := by decide
example : wasteOversightDiscipline true true false = false := by decide

/- 原文
第十四条　新建、改建、扩建产生、贮存、利用、处置危险废物的建设项目，应当依法进行生态环境影响评价。生态环境影响评价文件确定需要配套建设的危险废物污染防治设施，应当与主体工程同时设计、同时施工、同时投入使用。
建设单位应当依照有关法律、法规的规定，对配套建设的危险废物污染防治设施进行验收，编制验收报告，并向社会公开。
-/

/- 验收及公开。配套污染防治设施由建设单位验收，编制验收报告并向社会公开 -/
def facilityAcceptanceRecord (accepted reportPrepared publicized : Bool) : Bool := accepted && reportPrepared && publicized

theorem facilityAcceptanceRecordApplies : facilityAcceptanceRecord true true true = true := by decide

example : facilityAcceptanceRecord true true true = true := by decide
example : facilityAcceptanceRecord true true false = false := by decide

/- 原文
第二十条　收集、贮存危险废物，应当根据危险废物的特性，选择安全的包装材料和包装方式分类包装。
危险废物包装物和盛装危险废物的容器应当设置危险废物识别标志，包装物和容器外表层应当标明危险废物的形态、性质和安全防护要求。
-/

/- 包装容器标识。危险废物包装物和容器设置识别标志并标明形态、性质和安全防护要求 -/
def wasteContainerMarking (identifier form properties protectionRequirements : Bool) : Bool := identifier && form && properties && protectionRequirements

theorem wasteContainerMarkingApplies : wasteContainerMarking true true true true = true := by decide

example : wasteContainerMarking true true true true = true := by decide
example : wasteContainerMarking true true true false = false := by decide

/- 原文
第二十二条　本条例自2024年1月1日起施行。
-/

/- 施行日。条文所载施行起点为2024年1月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def wasteTextCommencement (yyyymmdd : Nat) : Bool :=
  decide (20240101 ≤ yyyymmdd)

theorem wasteCommencementBoundary : wasteTextCommencement 20240101 = true := by decide

example : wasteTextCommencement 20240101 = true := by decide
example : wasteTextCommencement 20231231 = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市危险废物污染防治条例»
