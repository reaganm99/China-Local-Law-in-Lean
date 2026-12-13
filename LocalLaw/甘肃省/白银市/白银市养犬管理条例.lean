import Std

/- 《白银市养犬管理条例》
白银市人民代表大会常务委员会 · 索引公布日 2021-04-20，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的免疫、登记、饲养、留检、领养、经营以及相关管理活动，适用本条例。
军用、警用、应急救援以及动物园、科研机构等因特定工作需要饲养犬只和个人生活需要饲养辅助犬只的，按照有关法律、法规的规定执行。
-/

/- 属地及特殊饲养的适用。市域内属于条例所列活动，且未落入特殊用途另行规定的，适用条例 -/
def ordinaryScope (coveredActivityInCity outsideSpecialPurposeException : Bool) : Bool :=
  coveredActivityInCity && outsideSpecialPurposeException

theorem ordinaryScopeApplied (outsideSpecialPurposeException : Bool) :
    ordinaryScope true outsideSpecialPurposeException = outsideSpecialPurposeException := by
  rfl

example : ordinaryScope true true = true := by decide
example : ordinaryScope false true = false := by decide

/- 原文
第九条　城市管理综合执法部门履行下列职责：
（一）办理养犬登记、核发智能犬牌；
（二）建立、维护养犬管理服务电子信息系统；
（三）查处影响市容环境卫生行为；
（四）查处无证养犬、违法携犬出户行为；
（五）查处占道养犬、流动售犬等违法经营犬只行为;
（六）负责流浪犬捕捉、禁养犬没收投送、弃养犬收留和患有人畜共患传染性疾病的犬只犬尸无害化处理；
（七）负责建设、管理犬只收容留检场所;
（八）其他应当依法履行的职责。
-/

/- 登记和核发智能犬牌。城管综合执法部门同时负责养犬登记和核发智能犬牌 -/
def registrationDutiesMet (registrationHandled smartTagIssued : Bool) : Bool :=
  registrationHandled && smartTagIssued

theorem registrationDutiesMetApplied (smartTagIssued : Bool) :
    registrationDutiesMet true smartTagIssued = smartTagIssued := by
  rfl

example : registrationDutiesMet true true = true := by decide
example : registrationDutiesMet false true = false := by decide

/- 原文
第十条　公安机关履行下列职责:
（一）查处犬只扰民、伤人引起的治安案件;
（二）协助城管部门捕捉、没收投送禁养犬；
（三）其他应当依法履行的职责。
-/

/- 公安查处治安案件。对因扰民或伤人引起的治安案件依法查处 -/
def policeHandlesDogCase (publicOrderCaseFromDisturbance publicOrderCaseFromInjury : Bool) : Bool :=
  publicOrderCaseFromDisturbance || publicOrderCaseFromInjury

theorem policeHandlesDogCaseApplied (publicOrderCaseFromInjury : Bool) :
    policeHandlesDogCase false publicOrderCaseFromInjury = publicOrderCaseFromInjury := by
  rfl

example : policeHandlesDogCase true false = true := by decide
example : policeHandlesDogCase false false = false := by decide

/- 原文
第十一条　农业农村部门履行下列职责:
（一）负责犬只免疫和检疫，建立犬只免疫档案，核发动物免疫证和动物检疫合格证明；
（二）负责犬只电子标识（电子芯片）的植入，协助城管部门建立养犬管理服务电子信息系统；
（三）建立犬只疫情监测网络，监测、预防、控制犬只疫情；
（四）按照方便群众原则，合理设置犬只免疫点；
（五）其他应当依法履行的职责。
-/

/- 管理信息系统协作。农业农村部门协助城管部门建立养犬管理服务电子信息系统 -/
def systemAssistanceRequired (isAgricultureDepartment isCityManagementSystemProject : Bool) : Bool :=
  isAgricultureDepartment && isCityManagementSystemProject

theorem systemAssistanceRequiredApplied (isCityManagementSystemProject : Bool) :
    systemAssistanceRequired true isCityManagementSystemProject = isCityManagementSystemProject := by
  rfl

example : systemAssistanceRequired true true = true := by decide
example : systemAssistanceRequired false true = false := by decide

/- 原文
第十二条　卫生健康部门负责狂犬病等疾病的预防宣传教育，人患狂犬病等疫情的监测，人用狂犬病等疫苗的供应、运输、保存、使用和狂犬病患者的诊治工作，并对犬只犬尸无害化处理进行指导。
-/

/- 主管部门宣传教育职责。卫生健康部门承担有关疾病的预防宣传教育 -/
def publicEducationDuty (isHealthDepartment isCoveredPreventionEducation : Bool) : Bool :=
  isHealthDepartment && isCoveredPreventionEducation

theorem publicEducationDutyApplied (isCoveredPreventionEducation : Bool) :
    publicEducationDuty true isCoveredPreventionEducation = isCoveredPreventionEducation := by
  rfl

example : publicEducationDuty true true = true := by decide
example : publicEducationDuty false true = false := by decide

/- 原文
第二十三条　养犬人应当遵守下列规定：
（一）不得放任犬吠影响他人正常生活；
（二）不得放任、驱使犬只恐吓伤害他人；
（三）不得放任犬只在城市道路上影响交通秩序和安全；
（四）不得携带犬只乘坐公共交通工具（小型出租车除外）。携犬乘坐小型出租汽车时，应当征得驾驶员同意；
（五）不得随意遗弃（虐待）或擅自处死犬只；
（六）不得自行组织、参与斗犬活动；
（七）不得伪造、变造、买卖、转借、冒用养犬登记证、犬牌以及免疫检疫证明；
（八）法律、法规的其他规定。
-/

/- 小型出租汽车。携犬乘坐小型出租汽车须征得驾驶员同意 -/
def taxiExceptionMet (isSmallTaxi driverConsents : Bool) : Bool :=
  isSmallTaxi && driverConsents

theorem taxiExceptionMetApplied (driverConsents : Bool) :
    taxiExceptionMet true driverConsents = driverConsents := by
  rfl

example : taxiExceptionMet true true = true := by decide
example : taxiExceptionMet false true = false := by decide

/- 原文
第二十五条　除盲人携带导盲犬和肢体重残人携带扶助犬外，本条例规定的禁止养犬区域内禁止携带犬只进入。
前款规定以外区域的单位和场所管理者可以自主决定是否允许携带犬只进入。禁止犬只进入的，管理者应当在入口处设置明显的禁入标识。
-/

/- 禁养区域以外场所入口标识。禁养区域以外场所自主禁止犬只进入时，管理者须设置明显入口标识 -/
def entranceSignRequired (outsideDogKeepingBanArea managerProhibitsEntry : Bool) : Bool :=
  outsideDogKeepingBanArea && managerProhibitsEntry

theorem entranceSignRequiredApplied (managerProhibitsEntry : Bool) :
    entranceSignRequired true managerProhibitsEntry = managerProhibitsEntry := by
  rfl

example : entranceSignRequired true true = true := by decide
example : entranceSignRequired false true = false := by decide

/- 原文
第二十八条　犬只伤害他人的，养犬人或者携犬人应当立即将被伤害人送至医疗机构诊治，接种狂犬病疫苗。给他人造成人身伤害或者财产损失的，依法承担责任。
-/

/- 损害责任。犬只造成他人人身伤害或财产损失的，依法承担责任 -/
def liabilityTriggered (causedPersonalInjury causedPropertyLoss : Bool) : Bool :=
  causedPersonalInjury || causedPropertyLoss

theorem liabilityTriggeredApplied (causedPropertyLoss : Bool) :
    liabilityTriggered false causedPropertyLoss = causedPropertyLoss := by
  rfl

example : liabilityTriggered true false = true := by decide
example : liabilityTriggered false false = false := by decide

/- 原文
第三十条　发生狂犬病等人畜共患传染性疾病疫情的，市、县（区）人民政府应当根据疫情划定疫点、疫区、受威胁区，并依法组织有关部门和单位采取隔离、扑杀、销毁、消毒、无害化处理、紧急免疫接种、限制易感染的动物和动物产品及有关物品出入等措施，养犬人应当予以配合。
-/

/- 地方政府组织职责。出现本条规定的疫情时，市县区政府负有依法组织有关部门和单位的职责 -/
def administrativeCoordinationRequired (isCityOrCountyDistrictGovernment coveredOutbreakOccurred : Bool) : Bool :=
  isCityOrCountyDistrictGovernment && coveredOutbreakOccurred

theorem administrativeCoordinationRequiredApplied (coveredOutbreakOccurred : Bool) :
    administrativeCoordinationRequired true coveredOutbreakOccurred = coveredOutbreakOccurred := by
  rfl

example : administrativeCoordinationRequired true true = true := by decide
example : administrativeCoordinationRequired false true = false := by decide

/- 原文
第三十八条　经营者从事犬只饲养、销售、诊疗、美容、寄养、训练、展览、表演等活动的，应当遵守下列规定，并接受相关行政管理部门的监督：
（一）场所应当符合动物防疫条件和环境保护要求，并按规定配备冲洗、消毒和污水、污物无害化处理等设施；
（二）按照规定对犬只进行强制免疫、检疫；
（三）采取有效措施防止犬只扰乱公共秩序、影响环境卫生；
（四）除免疫、诊疗、训练、配种和销售外，不得将所养犬只带出饲养场所；
（五）对死亡犬只或者摘除的犬只组织、器官及对犬只进行诊疗、美容产生的废弃物进行无害化处理。
-/

/- 行政监督。从事本条所列经营活动的经营者接受相关行政管理部门监督 -/
def supervisionApplies (isOperator engagesInListedBusiness : Bool) : Bool :=
  isOperator && engagesInListedBusiness

theorem supervisionAppliesApplied (engagesInListedBusiness : Bool) :
    supervisionApplies true engagesInListedBusiness = engagesInListedBusiness := by
  rfl

example : supervisionApplies true true = true := by decide
example : supervisionApplies false true = false := by decide

/- 原文
第四十一条　违反本条例第二十三条第一、二、七项规定的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
-/

/- 行为条项和处罚机关。公安机关处罚第二十三条第一、二、七项违法行为 -/
def policeHasPenaltyDuty (violatesArticle23ItemsOneOrTwo violatesArticle23ItemSeven : Bool) : Bool :=
  violatesArticle23ItemsOneOrTwo || violatesArticle23ItemSeven

theorem policeHasPenaltyDutyApplied (violatesArticle23ItemSeven : Bool) :
    policeHasPenaltyDuty false violatesArticle23ItemSeven = violatesArticle23ItemSeven := by
  rfl

example : policeHasPenaltyDuty true false = true := by decide
example : policeHasPenaltyDuty false false = false := by decide

/- 原文
第四十二条　违反本条例规定，有下列行为之一的，由农业农村部门予以处罚：
（一）违反本条例第十六条规定的，责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担；
（二）违反本条例第二十九条规定的，给予警告，并处五百元以上二千元以下罚款;
-/

/- 第二十九条违法的行政处罚。农业农村部门给予警告，并处五百至二千元罚款 -/
def article29Penalty (warned : Bool) (fine : Nat) : Bool :=
  warned && decide (500 ≤ fine ∧ fine ≤ 2000)

theorem article29LowerFineBoundary :
    article29Penalty true 500 = true ∧ article29Penalty true 499 = false := by
  decide

example : article29Penalty true 2000 = true := by decide
example : article29Penalty true 2001 = false := by decide
example : article29Penalty false 500 = false := by decide

/- 原文
第四十六条　本条例所称期间有关“日”的规定，指工作日，不含法定节假日。
-/

/- 期间的日数计算。日按工作日计算并排除法定节假日 -/
def countsForPeriod (isWorkday isNotStatutoryHoliday : Bool) : Bool :=
  isWorkday && isNotStatutoryHoliday

theorem countsForPeriodApplied (isNotStatutoryHoliday : Bool) :
    countsForPeriod true isNotStatutoryHoliday = isNotStatutoryHoliday := by
  rfl

example : countsForPeriod true true = true := by decide
example : countsForPeriod false true = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市养犬管理条例»
