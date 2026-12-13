import Std

/- 《上海市安全生产条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-10-28，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
-/

namespace LocalLaw.«上海市».«本级».«上海市安全生产条例»

/- 原文
第十二条　本市强化安全生产的数字化管控，推动"一网通办""一网统管"平台融合赋能安全生产，运用大数据、物联网、人工智能等现代信息技术，依托大数据资源平台，汇聚涉及安全生产的各类基础信息以及风险管控与隐患排查治理、事故查处、应急救援、行政执法等信息资源，加强数据共享和专业应用开放，提升对安全风险隐患实时动态感知、科学高效研判、快速响应处置的能力和水平。
本市依托"随申码"企业服务功能（企业码），支持各区、各部门在安全生产及应急管理场景应用。
-/

/- 全文。市安全生产平台汇聚法定信息并共享。 -/
def safetyInfoGovernance12 (municipalPlatform collectsRiskAndIncidentInformation sharesData : Bool) : Bool := municipalPlatform && collectsRiskAndIncidentInformation && sharesData
theorem safetyInfoGovernance12Positive : safetyInfoGovernance12 true true true = true := rfl
example : safetyInfoGovernance12 true true true = true := rfl
example : safetyInfoGovernance12 true true false = false := rfl

/- 原文
第二十三条　市应急管理部门应当会同市经济信息化、发展改革、公安、交通、海事、生态环境等部门，制定本市禁止、限制、管控危险化学品生产、储存、经营、使用、运输等的目录，并向社会公布。
本市建立危险化学品全过程监管信息系统，对生产、储存、运输、经营、使用、废弃处置等各环节进行全过程信息化管理和监控，并实现企业、监管部门以及应急救援相关部门之间信息互联互通。
-/

/- 行政职责。市应急部门会同有关部门制定并公开危险化学品分类管理目录。 -/
def hazardDirectoryPublication23 (cityEmergencyDepartment coordinatesListedDepartments publishesDirectory : Bool) : Bool := cityEmergencyDepartment && coordinatesListedDepartments && publishesDirectory
theorem hazardDirectoryPublication23Positive : hazardDirectoryPublication23 true true true = true := rfl
example : hazardDirectoryPublication23 true true true = true := rfl
example : hazardDirectoryPublication23 true true false = false := rfl

/- 原文
第九十条　本条例第三十八条、第三十九条涉及的生产经营单位从业人员的人数，包括接受其作业指令的劳务派遣人员、灵活用工人员的人数。
-/

/- 全文。计入受指令的劳务派遣和灵活用工人员。 -/
def workerHeadcountInclusion90 (coveredArticle obeysOperationsInstruction dispatchedWorker flexibleWorker : Bool) : Bool := coveredArticle && obeysOperationsInstruction && (dispatchedWorker || flexibleWorker)
theorem workerHeadcountInclusion90Positive : workerHeadcountInclusion90 true true false true = true := rfl
example : workerHeadcountInclusion90 true true false true = true := rfl
example : workerHeadcountInclusion90 true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市安全生产条例»
