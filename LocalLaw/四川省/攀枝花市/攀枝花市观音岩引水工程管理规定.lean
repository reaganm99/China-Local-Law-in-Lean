import Std

/- 《攀枝花市观音岩引水工程管理规定》
攀枝花市人民代表大会常务委员会 · 索引公布日 2021-08-02，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市观音岩引水工程管理规定»

/- 原文
第三条　观音岩引水工程是指以观音岩水库为水源向本市辖区供应原水的引水管线工程，包括观音岩水库大坝右岸取水口至水厂、工矿企业等原水用户的引水管道，阀门、自动化系统、计量设施等设备设施，隧洞、管桥等建构筑物和附属设施。
-/

/- 引水管线工程的定义。引水管线工程以观音岩水库为水源，并向本市辖区供应原水。 -/
def guanyinyanDiversion (pipelineProject guanyinyanSource rawWaterForCity : Bool) : Bool :=
  pipelineProject && guanyinyanSource && rawWaterForCity

theorem guanyinyanDiversionRule (pipelineProject guanyinyanSource : Bool) :
    guanyinyanDiversion pipelineProject guanyinyanSource false = false := by
  simp [guanyinyanDiversion, Bool.and_false]

example : guanyinyanDiversion true true true = true := by decide
example : guanyinyanDiversion true true false = false := by decide

/- 原文
第四条　观音岩引水工程的管理范围和保护范围，在市人民政府组织下，由观音岩引水工程沿线县（区）人民政府，本着有利于观音岩引水工程的管理和安全运行的原则，依照省人民政府的有关规定并结合实际情况，合理划定并向社会公告。
-/

/- 市政府组织、沿线县区政府划定、向社会公告。工程管理范围和保护范围由市人民政府组织沿线县（区）人民政府划定，并向社会公告。 -/
def boundaryProcedure (cityOrganizes routeCountiesDelimit publicAnnouncement : Bool) : Bool :=
  cityOrganizes && routeCountiesDelimit && publicAnnouncement

theorem boundaryProcedureRule (cityOrganizes routeCountiesDelimit : Bool) :
    boundaryProcedure cityOrganizes routeCountiesDelimit false = false := by
  simp [boundaryProcedure, Bool.and_false]

example : boundaryProcedure true true true = true := by decide
example : boundaryProcedure true true false = false := by decide

/- 原文
第七条　观音岩引水工程运营管理单位具体承担观音岩引水工程的日常管理和维护工作。主要职责是：
（一）贯彻执行有关的法律、法规和方针政策，依法管理、保护、维修、养护观音岩引水工程，确保工程安全和正常运行；
（二）按照水利工程管理要求，制定观音岩引水工程的日常管理制度，建立、健全安全生产责任制，做好工程的检查、巡查、观测，建立健全工程技术档案，加强标准化管理;
（三）维修养护观音岩引水工程以及设施设备，保持工程设备完好，确保工程设施安全运行；
（四）编制观音岩引水工程应急预案并定期进行应急演练,对发生的突发事件及时报告、做好应急处理工作；
（五）按照节约用水的有关要求，编制年度用水计划，并按照批准的计划严格用水管理，实行计划供水；\
（六）做好水资源保护和水生态建设工作；
（七）按照规定计收并管理、使用水费；
（八）做好业务培训，做好水利科技创新，推广应用水利先进技术，加强水利信息化建设与管理;
（九）其他相关工作。
-/

/- 编制年度用水计划、按批准计划管理用水、实行计划供水。工程运营管理单位应编制年度用水计划、按批准的计划严格管理用水并实行计划供水。 -/
def annualWaterManagement (annualPlan useFollowsApprovedPlan plannedSupply : Bool) : Bool :=
  annualPlan && useFollowsApprovedPlan && plannedSupply

theorem annualWaterManagementRule (annualPlan useFollowsApprovedPlan : Bool) :
    annualWaterManagement annualPlan useFollowsApprovedPlan false = false := by
  simp [annualWaterManagement, Bool.and_false]

example : annualWaterManagement true true true = true := by decide
example : annualWaterManagement true true false = false := by decide

/- 原文
第十三条　建设项目需要占用观音岩引水工程及其附属设施，或者对供水水源有不利影响的，建设单位或者个人应当事先征得观音岩引水工程运营管理单位同意，报有管辖权的水行政主管部门审批，并采取相应的补救措施;造成运行成本增加以及其他损失的，应当依法评估作价后给予补偿。
-/

/- 占用或不利影响触发程序。建设项目需占用工程及其附属设施或对供水水源有不利影响时，应先征得运营单位同意，再报有管辖权的水行政主管部门审批，采取相应补救措施。 -/
def projectProcedureSatisfied (occupiesWorks adverseWaterSourceImpact priorConsent competentApproval remedialMeasures : Bool) : Bool :=
  !(occupiesWorks || adverseWaterSourceImpact) || (priorConsent && competentApproval && remedialMeasures)

theorem projectProcedureSatisfiedRule (priorConsent remedialMeasures : Bool) :
    projectProcedureSatisfied false true priorConsent false remedialMeasures = false := by
  simp [projectProcedureSatisfied, Bool.and_false]

example : projectProcedureSatisfied true false true true true = true := by decide
example : projectProcedureSatisfied false true true false true = false := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市观音岩引水工程管理规定»


/- 《攀枝花市观音岩引水工程管理规定》
攀枝花市人民代表大会常务委员会 · 索引公布日 2021-08-02，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市观音岩引水工程管理规定».Extra17

/- 原文
第十七条　在观音岩引水工程保护范围内，不得从事危及观音岩引水工程安全的爆破、打井、采(砂)石、开矿、取土、陡坡开荒、建造建筑物等活动。
-/

/- 引水工程保护范围。工程保护范围内，危及工程安全的所列及类似活动受禁止。 -/
def waterProjectActivityBanned (insideProtectedArea endangersProjectSafety : Bool) : Bool :=
  insideProtectedArea && endangersProjectSafety
theorem waterProjectSafetyProhibitionIff (insideProtectedArea endangersProjectSafety : Bool) :
    waterProjectActivityBanned insideProtectedArea endangersProjectSafety = true ↔
    insideProtectedArea = true ∧ endangersProjectSafety = true := by
  simp [waterProjectActivityBanned, Bool.and_eq_true]
example : waterProjectActivityBanned true true = true := by decide
example : waterProjectActivityBanned true false = false := by decide
example : waterProjectActivityBanned false true = false := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市观音岩引水工程管理规定».Extra17
