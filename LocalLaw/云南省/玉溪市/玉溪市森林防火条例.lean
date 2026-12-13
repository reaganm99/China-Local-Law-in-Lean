import Std

/- 《玉溪市森林防火条例》
玉溪市人民代表大会常务委员会 · 索引公布日 2018-04-11，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市森林防火条例»

/- 原文
第一条　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源和生物多样性，维护生态安全，根据《中华人民共和国森林法》、国务院《森林防火条例》和《云南省森林防火条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列明火灾预防扑救、生命财产、森林与生物多样性保护和生态安全目的。 -/
def forestProtectionPurposes (preventionAndSuppression lifeAndProperty forestsAndBiodiversity ecologicalSafety : Bool) : Bool :=
  preventionAndSuppression && lifeAndProperty && forestsAndBiodiversity && ecologicalSafety

theorem forestProtectionPurposes_rule (preventionAndSuppression lifeAndProperty forestsAndBiodiversity ecologicalSafety : Bool) :
    forestProtectionPurposes preventionAndSuppression lifeAndProperty forestsAndBiodiversity ecologicalSafety = (preventionAndSuppression && lifeAndProperty && forestsAndBiodiversity && ecologicalSafety) := rfl

example : forestProtectionPurposes true true true true = true := by decide
example : forestProtectionPurposes true true true false = false := by decide

/- 原文
第三条　森林防火工作遵循预防为主、积极消灭的方针，坚持以人为本、科学扑救、专群结合、以专为主、属地管理、分级负责的原则。
-/

/- 工作方针原则。采用预防为主、积极消灭方针和六项原则。 -/
def forestPreventionPrinciples (preventionFirst activeSuppression peopleFirst scientificResponse professionalAndPublic professionalPriority territorialManagement gradedResponsibility : Bool) : Bool :=
  preventionFirst && activeSuppression && peopleFirst && scientificResponse && professionalAndPublic && professionalPriority && territorialManagement && gradedResponsibility

theorem forestPreventionPrinciples_rule (preventionFirst activeSuppression peopleFirst scientificResponse professionalAndPublic professionalPriority territorialManagement gradedResponsibility : Bool) :
    forestPreventionPrinciples preventionFirst activeSuppression peopleFirst scientificResponse professionalAndPublic professionalPriority territorialManagement gradedResponsibility = (preventionFirst && activeSuppression && peopleFirst && scientificResponse && professionalAndPublic && professionalPriority && territorialManagement && gradedResponsibility) := rfl

example : forestPreventionPrinciples true true true true true true true true = true := by decide
example : forestPreventionPrinciples true true true true true true true false = false := by decide

/- 原文
第四条　市、县（区）人民政府应当将森林防火工作纳入国民经济和社会发展规划，将森林防火经费纳入本级财政预算。
自然保护区、风景名胜区、森林公园、林场等管理机构应当安排专项经费用于森林防火工作，加强森林火灾的预防、扑救和保障等工作。
-/

/- 市县防火规划和预算。市县政府将防火纳入发展规划并纳入财政预算。 -/
def forestPlanningAndBudget (inDevelopmentPlan inFiscalBudget : Bool) : Bool :=
  inDevelopmentPlan && inFiscalBudget

theorem forestPlanningAndBudget_rule (inDevelopmentPlan inFiscalBudget : Bool) :
    forestPlanningAndBudget inDevelopmentPlan inFiscalBudget = (inDevelopmentPlan && inFiscalBudget) := rfl

example : forestPlanningAndBudget true true = true := by decide
example : forestPlanningAndBudget true false = false := by decide

/- 原文
第五条　森林防火工作涉及两个以上行政区域的，有关人民政府应当确定森林防火联防区域，建立联防机制，制定联防制度和措施，共同做好森林防火工作。
-/

/- 政府联防启动条件。涉及至少两个行政区域即适用联防义务。 -/
def jointPreventionRequired (regionCount : Nat) : Bool :=
  2 ≤ regionCount |> decide

theorem jointPreventionRequired_rule (regionCount : Nat) :
    jointPreventionRequired regionCount = (2 ≤ regionCount |> decide) := rfl

example : jointPreventionRequired 2 = true := by decide
example : jointPreventionRequired 1 = false := by decide

/- 原文
第七条　森林防火工作实行各级人民政府行政首长负责制。各级人民政府主要负责人是森林防火工作第一责任人，承担主要领导责任；分管负责人是主要责任人，承担直接领导责任。
市、县（区）人民政府森林防火主管部门负责本行政区域内森林防火的监督和管理工作。
市、县（区）人民政府其他有关部门按照职能职责，负责有关的森林防火工作。
乡（镇）人民政府、街道办事处应当落实森林防火责任，组织人员巡山护林，开展森林火灾隐患排查等森林防火工作。
有森林防火任务的村（居）民委员会应当将森林防火纳入村规民约、居民公约，明确相关人员，协助做好森林防火工作。
自然保护区、风景名胜区、森林公园、林场等管理机构应当落实森林防火责任，配备专职人员，做好管理范围内的森林防火工作。
森林、林木、林地经营单位和个人在其经营范围内承担森林防火责任，落实森林防火管护人员和防火措施。
-/

/- 行政首长负责制。主要负责人承担主要领导责任，分管负责人承担直接领导责任。 -/
def leadershipResponsibilityAssigned (principalHasMainResponsibility deputyHasDirectResponsibility : Bool) : Bool :=
  principalHasMainResponsibility && deputyHasDirectResponsibility

theorem leadershipResponsibilityAssigned_rule (principalHasMainResponsibility deputyHasDirectResponsibility : Bool) :
    leadershipResponsibilityAssigned principalHasMainResponsibility deputyHasDirectResponsibility = (principalHasMainResponsibility && deputyHasDirectResponsibility) := rfl

example : leadershipResponsibilityAssigned true true = true := by decide
example : leadershipResponsibilityAssigned true false = false := by decide

/- 原文
第九条　市、县（区）人民政府应当设立森林防火指挥机构，负责组织、协调和指导本行政区域的森林防火工作，建立专职指挥制度。森林防火指挥机构办公室负责日常工作，其编制核定和人员配备按照国家有关规定执行。
乡（镇）人民政府、街道办事处应当设立森林防火指挥机构，负责本行政区域的森林防火工作。
-/

/- 市县指挥机构制度。设置指挥机构并建立专职指挥制度。 -/
def municipalCommandEstablished (commandBody dedicatedCommandSystem : Bool) : Bool :=
  commandBody && dedicatedCommandSystem

theorem municipalCommandEstablished_rule (commandBody dedicatedCommandSystem : Bool) :
    municipalCommandEstablished commandBody dedicatedCommandSystem = (commandBody && dedicatedCommandSystem) := rfl

example : municipalCommandEstablished true true = true := by decide
example : municipalCommandEstablished true false = false := by decide

/- 原文
第十八条　市、县（区）人民政府应当建设、配备下列森林防火设施、设备：
（一）警示宣传标志；
（二）森林防火通道、生物阻隔网络；
（三）森林防火瞭望台、检查站、物资储备库、森林消防队伍营房等；
（四）森林防火信息指挥、通讯网络、远程视频监控、护林员定位管理等系统；
（五）森林防火水池、水窖、储水罐等蓄水输水设施；
（六）交通运输工具、灭火机具；
（七）航空灭火水源地、飞机临时停机坪等；
（八）其他应当建设、配备的森林防火设施、设备。
-/

/- 警示宣传与设施配备主体。市、县（区）人民政府应配备警示宣传标志。 -/
def warningSignDutySatisfied (cityGovernment countyGovernment warningSignsProvided : Bool) : Bool :=
  !(cityGovernment || countyGovernment) || warningSignsProvided

theorem missingWarningSignsBreachDuty (countyGovernment : Bool) :
    warningSignDutySatisfied true countyGovernment false = false := rfl

example : warningSignDutySatisfied false true true = true := by decide
example : warningSignDutySatisfied false true false = false := by decide

/- 原文
第十九条　在森林防火区内依法开办工矿企业、设立旅游区、新建开发区、50公顷以上成片造林或者建设其他可能影响森林防火安全的项目，应当开设防火隔离带或者营造生物防火林带，建设森林消防水池。森林防火设施应当与项目同步规划、同步设计、同步施工、同步验收。
在森林防火区内架设电力、通讯设施和铺设石油、天然气管道以及生产、存储、装卸易燃易爆危险物品等单位应当采取防火措施，消除火灾隐患。
-/

/- 项目防火设施程序。防火区内适用本条的项目须将防火设施与项目同步规划、设计、施工及验收。 -/
def projectFacilitiesSynchronized (coveredProject planning design construction acceptance : Bool) : Bool :=
  !coveredProject || (planning && design && construction && acceptance)

theorem projectFacilitiesSynchronized_rule (coveredProject planning design construction acceptance : Bool) :
    projectFacilitiesSynchronized coveredProject planning design construction acceptance = (!coveredProject || (planning && design && construction && acceptance)) := rfl

example : projectFacilitiesSynchronized true true true true true = true := by decide
example : projectFacilitiesSynchronized true true true true false = false := by decide

/- 原文
第二十二条　市、县（区）人民政府按照属地原则划定森林防火责任区，确定责任单位和责任人，实行森林防火网格化管理。
-/

/- 防火责任区划定。按照属地划定责任区，确定责任单位和责任人，并实施网格化管理。 -/
def territorialGridAssigned (territorialZones responsibleUnit responsiblePerson gridManagement : Bool) : Bool :=
  territorialZones && responsibleUnit && responsiblePerson && gridManagement

theorem territorialGridAssigned_rule (territorialZones responsibleUnit responsiblePerson gridManagement : Bool) :
    territorialGridAssigned territorialZones responsibleUnit responsiblePerson gridManagement = (territorialZones && responsibleUnit && responsiblePerson && gridManagement) := rfl

example : territorialGridAssigned true true true true = true := by decide
example : territorialGridAssigned true true true false = false := by decide

/- 原文
第二十三条　森林防火期内，县（区）人民政府可以设置临时性入山森林防火检查站（点）。执行森林防火检查任务的人员应当佩戴专用标志，对进入森林防火区的车辆和人员进行实名登记、安全检查，对携带的火种、易燃易爆物品以及其他可能引起森林火灾的物品，实行集中保管，任何单位和个人不得拒绝、阻碍。
-/

/- 临时性入山森林防火检查站的设置主体和时段。在森林防火期内，县（区）人民政府可以设置临时性站点。 -/
def temporaryPointAuthorized (countyGovernment inFireSeason : Bool) : Bool :=
  countyGovernment && inFireSeason

theorem fireSeasonRequiredForTemporaryPoint (countyGovernment : Bool) :
    temporaryPointAuthorized countyGovernment false = false := by
  cases countyGovernment <;> decide

example : temporaryPointAuthorized true true = true := by decide
example : temporaryPointAuthorized true false = false := by decide

/- 原文
第二十六条　市、县（区）人民政府应当购买公益林森林火灾保险，鼓励和支持商品林林权所有者参加森林火灾保险，提高林业防灾减灾能力。
市、县（区）、乡（镇）人民政府和街道办事处应当为森林消防队员购买人身意外伤害保险。
-/

/- 森林火灾相关保险。市县政府购买公益林森林火灾保险和森林消防队员人身意外伤害保险。 -/
def countyInsurancePurchased (publicForestFireInsurance firefighterAccidentInsurance : Bool) : Bool :=
  publicForestFireInsurance && firefighterAccidentInsurance

theorem countyInsurancePurchased_rule (publicForestFireInsurance firefighterAccidentInsurance : Bool) :
    countyInsurancePurchased publicForestFireInsurance firefighterAccidentInsurance = (publicForestFireInsurance && firefighterAccidentInsurance) := rfl

example : countyInsurancePurchased true true = true := by decide
example : countyInsurancePurchased true false = false := by decide

/- 原文
第三十一条　发生下列森林火灾，县（区）人民政府森林防火指挥机构应当立即报告市人民政府森林防火指挥机构：
（一）发生在州（市）、县（区）交界地区的；
（二）发生在自然保护区、风景名胜区、森林公园、城市面山的；
（三）威胁居民区或者重要设施的；
（四）6小时尚未得到有效控制的；
（五）预计受害森林面积达到10公顷以上的；
（六）出现人员伤亡的；
（七）需要上级或者辖区外支援扑救的；
（八）其他需要报告的情形。
-/

/- 森林火灾报告面积条件。预计受害森林面积达到10公顷即触发立即报告。 -/
def reportByEstimatedArea (hectares : Nat) : Bool :=
  10 ≤ hectares |> decide

theorem reportByEstimatedArea_rule (hectares : Nat) :
    reportByEstimatedArea hectares = (10 ≤ hectares |> decide) := rfl

example : reportByEstimatedArea 10 = true := by decide
example : reportByEstimatedArea 9 = false := by decide

/- 原文
第三十四条　发生森林火灾时，有关部门应当协同配合，认真履职。
财政部门负责筹措扑救森林火灾所需资金。
公安机关负责维护火灾现场及周边秩序。
森林公安负责查处森林火灾案件。
交通运输部门负责人员、物资的运输。
卫生部门负责医疗救护和卫生防疫。
气象部门负责气象情况分析，设置火场移动气象台，及时提供火场气象数据，适时组织人工增雨。
通信部门负责保证现场通信畅通。
电力部门负责电力保障和线路运行安全。
民政部门负责受灾群众生活的保障。
-/

/- 森林火灾中的财政、交通与民政职责。发生森林火灾时核对财政筹资、交通运输和民政生活保障。 -/
def civilDepartmentsRespond (forestFire funding transport livingSupport : Bool) : Bool :=
  !forestFire || (funding && transport && livingSupport)

theorem civilDepartmentsRespond_rule (forestFire funding transport livingSupport : Bool) :
    civilDepartmentsRespond forestFire funding transport livingSupport = (!forestFire || (funding && transport && livingSupport)) := rfl

example : civilDepartmentsRespond true true true true = true := by decide
example : civilDepartmentsRespond true true false true = false := by decide

/- 原文
第三十六条　森林火灾信息由市、县（区）人民政府森林防火指挥机构或者森林防火主管部门按照规定权限统一向社会发布，任何单位和个人不得自行发布。
-/

/- 森林火灾信息统一发布。按规定权限由防火指挥机构或主管部门统一发布。 -/
def fireInformationRelease (commandBody competentDepartment withinAuthority unifiedRelease : Bool) : Bool :=
  (commandBody || competentDepartment) && withinAuthority && unifiedRelease

theorem fireInformationRelease_rule (commandBody competentDepartment withinAuthority unifiedRelease : Bool) :
    fireInformationRelease commandBody competentDepartment withinAuthority unifiedRelease = ((commandBody || competentDepartment) && withinAuthority && unifiedRelease) := rfl

example : fireInformationRelease false true true true = true := by decide
example : fireInformationRelease false true false true = false := by decide

/- 原文
第三十九条　在扑救森林火灾中受伤、致残或者死亡的人员，由市、县（区）人民政府按照有关规定给予医疗保障、评残和抚恤；符合烈士评定条件的，由有关部门按照规定办理。因森林火灾造成生活困难的群众，当地政府和相关部门应当给予基本生活救济。
-/

/- 受灾群众基本生活救济。森林火灾造成生活困难时，当地政府和相关部门应给予基本生活救济。 -/
def basicReliefDue (forestFireCaused livingDifficulty : Bool) : Bool :=
  forestFireCaused && livingDifficulty

theorem basicReliefDue_rule (forestFireCaused livingDifficulty : Bool) :
    basicReliefDue forestFireCaused livingDifficulty = (forestFireCaused && livingDifficulty) := rfl

example : basicReliefDue true true = true := by decide
example : basicReliefDue true false = false := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市森林防火条例»
