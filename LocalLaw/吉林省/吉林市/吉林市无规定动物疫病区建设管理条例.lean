import Std

/- 《吉林市无规定动物疫病区建设管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2011-10-09
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市无规定动物疫病区建设管理条例»

/- 原文
第一条　为有效预防、控制和扑灭动物疫病，保障吉林（中国—新加坡）食品区（以下简称食品区）建设的顺利进行，促进畜牧业、食品加工业发展，根据《中华人民共和国动物防疫法》和有关法律、法规，制定本条例。
-/

/- 立法目的。条例旨在保障食品区建设并促进畜牧和食品加工业发展。 -/
def supportsFoodZoneAndIndustry (supportsFoodZone promotesIndustry : Bool) : Bool :=
  supportsFoodZone && promotesIndustry

theorem supportsFoodZoneAndIndustryWhen (promotesIndustry : Bool) : supportsFoodZoneAndIndustry true promotesIndustry = promotesIndustry := by
  simp [supportsFoodZoneAndIndustry]

example : supportsFoodZoneAndIndustry true true = true := by decide
example : supportsFoodZoneAndIndustry true false = false := by decide

/- 原文
第二条　本市按照国家规定的条件和标准，以食品区（包括永吉县岔路河镇、万昌镇、一拉溪镇、金家乡、黄榆乡全部行政区域和双河镇、西阳镇部分行政区域，面积为1450平方公里）为核心，在永吉县行政区域内建设无规定动物疫病区（以下简称无疫区），在磐石市、桦甸市、船营区、丰满区的行政区域内建设无疫区的缓冲区。
-/

/- 缓冲区范围中的两市。磐石市和桦甸市行政区域均为条例所列缓冲区。 -/
def bufferAreaJurisdiction (inPanshi inHuadian : Bool) : Bool :=
  inPanshi || inHuadian

theorem bufferAreaJurisdictionWhen (inHuadian : Bool) : bufferAreaJurisdiction true inHuadian = true := by
  simp [bufferAreaJurisdiction]

example : bufferAreaJurisdiction false true = true := by decide
example : bufferAreaJurisdiction false false = false := by decide

/- 原文
第五条　永吉县人民政府和管委会兽医主管部门（以下简称兽医主管部门）按照职责分工负责无疫区建设、管理工作。
动物卫生监督机构负责动物、动物产品的检疫工作和其他有关动物防疫的监督管理执法工作。
动物疫病预防控制机构负责动物疫病的监测、检测、诊断、流行病学调查、疫情报告及其他预防、控制等技术工作。
交通运输、卫生等部门按照各自职责，依法做好无疫区建设、管理有关工作。
-/

/- 首款职责。永吉县人民政府及管委会兽医主管部门按分工负责建设、管理。 -/
def veterinaryDepartmentAssignment (listedDepartment withinAssignedDuties : Bool) : Bool :=
  listedDepartment && withinAssignedDuties

theorem veterinaryDepartmentAssignmentWhen (withinAssignedDuties : Bool) : veterinaryDepartmentAssignment true withinAssignedDuties = withinAssignedDuties := by
  simp [veterinaryDepartmentAssignment]

example : veterinaryDepartmentAssignment true true = true := by decide
example : veterinaryDepartmentAssignment true false = false := by decide

/- 原文
第六条　吉林市人民政府、永吉县人民政府和管委会应当建立稳定的投入机制，保证基础设施、设备建设和日常运转维护的经费投入，将规定动物疫病预防、控制、扑灭、检疫和监督管理等无疫区建设所需经费纳入本级财政预算，保证动物卫生监督机构和动物疫病预防控制机构的人员和设施设备的配置达到国家规定的标准，具备相应的动物卫生监督管理能力和动物疫病预防、控制能力。
-/

/- 财政投入。列明的政府与管委会应将无疫区建设所需经费纳入本级财政预算。 -/
def constructionBudgetDuty (listedGovernmentOrCommittee zoneConstructionExpenditure : Bool) : Bool :=
  listedGovernmentOrCommittee && zoneConstructionExpenditure

theorem constructionBudgetDutyWhen (zoneConstructionExpenditure : Bool) : constructionBudgetDuty true zoneConstructionExpenditure = zoneConstructionExpenditure := by
  simp [constructionBudgetDuty]

example : constructionBudgetDuty true true = true := by decide
example : constructionBudgetDuty true false = false := by decide

/- 原文
第八条　永吉县人民政府和管委会应当根据畜牧业生产现状，在准确掌握动物繁育、饲养、流通、进出口、屠宰、加工和疫情信息等基本情况的基础上，按照国家、省规定的条件和技术规范组织制定无疫区建设规划，经批准后实施。
-/

/- 规划批准程序。无疫区建设规划组织制定后，须经批准方可实施。 -/
def planImplementationAllowed (planFormulated planApproved : Bool) : Bool :=
  planFormulated && planApproved

theorem planImplementationAllowedWhen (planApproved : Bool) : planImplementationAllowed true planApproved = planApproved := by
  simp [planImplementationAllowed]

example : planImplementationAllowed true true = true := by decide
example : planImplementationAllowed true false = false := by decide

/- 原文
第十条　永吉县人民政府和管委会应当设立动物、动物产品过境和进入无疫区的指定通道。
在进入无疫区的主要交通道口及口岸设立动物卫生监督检查站，配备检疫、消毒、交通和信息传输的设施设备，完善运行机制，对动物及其产品实施严格的监督检查，并且向社会公布。
进入无疫区的主要公路和饲养、交易集中区应当在明显位置设置无疫区警示标志。
-/

/- 第三款警示标志。进区主要公路及饲养、交易集中区明显位置均须设置警示标志。 -/
def warningSignRequired (mainAccessRoad concentratedSite : Bool) : Bool :=
  mainAccessRoad || concentratedSite

theorem warningSignRequiredWhen (concentratedSite : Bool) : warningSignRequired true concentratedSite = true := by
  simp [warningSignRequired]

example : warningSignRequired false true = true := by decide
example : warningSignRequired false false = false := by decide

/- 原文
第十一条　无疫区建成后的申报工作，按照国家有关规定执行。
第3章 规定动物疫病的预防
-/

/- 建成后申报。建成后的无疫区申报执行国家有关规定。 -/
def nationalFilingRulesApply (zoneCompleted submittingApplication : Bool) : Bool :=
  zoneCompleted && submittingApplication

theorem nationalFilingRulesApplyWhen (submittingApplication : Bool) : nationalFilingRulesApply true submittingApplication = submittingApplication := by
  simp [nationalFilingRulesApply]

example : nationalFilingRulesApply true true = true := by decide
example : nationalFilingRulesApply true false = false := by decide

/- 原文
第十三条　动物饲养场所、隔离场所、屠宰加工场所、无害化处理场所，应当符合国家规定的动物防疫标准，并且取得动物防疫合格证。
-/

/- 场所合规条件。列明场所须达到国家规定标准且取得动物防疫合格证。 -/
def premisesConditionsSatisfied (meetsNationalStandard holdsCertificate : Bool) : Bool :=
  meetsNationalStandard && holdsCertificate

theorem premisesConditionsSatisfiedWhen (holdsCertificate : Bool) : premisesConditionsSatisfied true holdsCertificate = holdsCertificate := by
  simp [premisesConditionsSatisfied]

example : premisesConditionsSatisfied true true = true := by decide
example : premisesConditionsSatisfied true false = false := by decide

/- 原文
第十四条　兽医主管部门应当规范疫情确认程序，健全疫情报告制度，完善疫情测报预警体系；有针对性地开展区域内流行病学监测与调查，掌握相关基础情况，并且按照有关规定及时、准确报告疫情。
-/

/- 报告义务。依有关规定报告疫情应兼具及时性和准确性。 -/
def reportingDutyFulfilled (timely accurate : Bool) : Bool :=
  timely && accurate

theorem reportingDutyFulfilledWhen (accurate : Bool) : reportingDutyFulfilled true accurate = accurate := by
  simp [reportingDutyFulfilled]

example : reportingDutyFulfilled true true = true := by decide
example : reportingDutyFulfilled true false = false := by decide

/- 原文
第十八条　无疫区内生产经营或者使用的动物饲料和饲料添加剂必须符合国家规定的标准，动物源性原料必须经检疫合格后，方可以使用。
-/

/- 饲料和饲料添加剂标准。无疫区中生产经营或使用的动物饲料及饲料添加剂须符合国家标准。 -/
def feedStandardApplies (inDiseaseFreeZone coveredFeedActivity : Bool) : Bool :=
  inDiseaseFreeZone && coveredFeedActivity

theorem feedStandardAppliesWhen (coveredFeedActivity : Bool) : feedStandardApplies true coveredFeedActivity = coveredFeedActivity := by
  simp [feedStandardApplies]

example : feedStandardApplies true true = true := by decide
example : feedStandardApplies true false = false := by decide

/- 原文
第十九条　从事动物饲养、屠宰、经营、隔离、运输及动物产品生产、经营、加工、贮藏等活动的单位和个人对动物疫病预防控制机构依法实施的动物疫病监测、检测和免疫，应当予以配合，不得拒绝或者阻碍。
第4章 规定动物疫病的控制和扑灭
-/

/- 配合义务。列明主体应配合机构依法开展的列明工作，不得拒绝或阻碍。 -/
def cooperationDutyApplies (coveredActor authorizedAgencyAction : Bool) : Bool :=
  coveredActor && authorizedAgencyAction

theorem cooperationDutyAppliesWhen (authorizedAgencyAction : Bool) : cooperationDutyApplies true authorizedAgencyAction = authorizedAgencyAction := by
  simp [cooperationDutyApplies]

example : cooperationDutyApplies true true = true := by decide
example : cooperationDutyApplies true false = false := by decide

/- 原文
第二十二条　任何单位和个人不得瞒报、谎报、迟报动物疫情，不得授意他人瞒报、谎报、迟报动物疫情，不得阻碍他人报告动物疫情。
动物疫情按照国家规定统一发布，任何单位和个人不得擅自发布。
-/

/- 第二款擅自发布。单位或个人未经授权不得发布动物疫情。 -/
def publicationProhibited (publishesOutbreak unauthorized : Bool) : Bool :=
  publishesOutbreak && unauthorized

theorem publicationProhibitedWhen (unauthorized : Bool) : publicationProhibited true unauthorized = unauthorized := by
  simp [publicationProhibited]

example : publicationProhibited true true = true := by decide
example : publicationProhibited true false = false := by decide

/- 原文
第二十三条　发生规定动物疫病时，兽医主管部门应当立即启动规定动物疫病控制应急预案，组织调查疫源，划定疫点、疫区和受威胁区，并且报请永吉县人民政府和管委会按照规定程序发布疫区封锁令，对疫点、疫区实行封锁。
-/

/- 报请程序。发生规定动物疫病时，兽医主管部门须报请永吉县人民政府和管委会依程序发布封锁令。 -/
def lockdownOrderRequestDuty (listedOutbreak responsibleVeterinaryAuthority : Bool) : Bool :=
  listedOutbreak && responsibleVeterinaryAuthority

theorem lockdownOrderRequestDutyWhen (responsibleVeterinaryAuthority : Bool) : lockdownOrderRequestDuty true responsibleVeterinaryAuthority = responsibleVeterinaryAuthority := by
  simp [lockdownOrderRequestDuty]

example : lockdownOrderRequestDuty true true = true := by decide
example : lockdownOrderRequestDuty true false = false := by decide

/- 原文
第二十四条　吉林市人民政府、永吉县人民政府和管委会应当组织有关部门对疫点、疫区采取下列控制、扑灭措施：
（一）在出入疫区的道路设立检疫消毒点，对出入人员、运输工具及有关物品采取消毒和其他限制性措施；
（二）禁止与疫情有关的动物、动物产品的交易活动；
（三）按照国家有关规定，对相关易感动物进行紧急免疫接种和疫情监测；
（四）对染疫动物产品和病死、死因不明的动物尸体进行无害化处理；
（五）对染疫和疑似染疫动物及同群动物进行扑杀，并且进行无害化处理；
（六）对疫点、疫区内的动物饲养圈舍、场地、运载工具等进行消毒，对粪便及污染物品进行无害化处理。
疫区内有关单位和个人，应当遵守依法作出的有关控制、扑灭动物疫病的规定，不得拒绝扑杀和无害化处理。
-/

/- 第一款第二项交易禁止。疫点、疫区禁止与疫情有关的动物、动物产品交易。 -/
def transactionProhibited (inAffectedArea outbreakRelatedTrade : Bool) : Bool :=
  inAffectedArea && outbreakRelatedTrade

theorem transactionProhibitedWhen (outbreakRelatedTrade : Bool) : transactionProhibited true outbreakRelatedTrade = outbreakRelatedTrade := by
  simp [transactionProhibited]

example : transactionProhibited true true = true := by decide
example : transactionProhibited true false = false := by decide

/- 原文
第二十六条　疫情扑灭并符合国家的有关规定后，逐级上报申请恢复无疫区资格。
第5章 动物和动物产品检疫
-/

/- 资格恢复申请。疫情扑灭且符合国家有关规定后逐级上报申请恢复资格。 -/
def restorationApplicationCondition (outbreakEnded nationalConditionsMet : Bool) : Bool :=
  outbreakEnded && nationalConditionsMet

theorem restorationApplicationConditionWhen (nationalConditionsMet : Bool) : restorationApplicationCondition true nationalConditionsMet = nationalConditionsMet := by
  simp [restorationApplicationCondition]

example : restorationApplicationCondition true true = true := by decide
example : restorationApplicationCondition true false = false := by decide

/- 原文
第二十八条　屠宰、出售或者运输动物及出售或者运输动物产品前，货主应当申报检疫。
动物卫生监督机构检疫合格的，出具检疫证明、加施检疫标志，并且对检疫结果负责。
禁止转让、涂改或者伪造检疫证明、检疫标志。
-/

/- 第三款证明与标志。禁止涂改检疫证明和检疫标志。 -/
def documentAlterationProhibited (quarantineDocumentOrMark altered : Bool) : Bool :=
  quarantineDocumentOrMark && altered

theorem documentAlterationProhibitedWhen (altered : Bool) : documentAlterationProhibited true altered = altered := by
  simp [documentAlterationProhibited]

example : documentAlterationProhibited true true = true := by decide
example : documentAlterationProhibited true false = false := by decide

/- 原文
第三十条　动物、动物产品经检疫不合格的，应当按照国家有关规定，进行无害化处理。
第6章 监督管理
-/

/- 检疫不合格后的规则。动物、动物产品检疫不合格的，按国家规定进行无害化处理。 -/
def nationalDispositionRulesApply (animalOrAnimalProduct failedInspection : Bool) : Bool :=
  animalOrAnimalProduct && failedInspection

theorem nationalDispositionRulesApplyWhen (failedInspection : Bool) : nationalDispositionRulesApply true failedInspection = failedInspection := by
  simp [nationalDispositionRulesApply]

example : nationalDispositionRulesApply true true = true := by decide
example : nationalDispositionRulesApply true false = false := by decide

/- 原文
第三十一条　动物卫生监督机构依照本条例规定，对动物饲养、屠宰、经营、隔离、运输及动物产品生产、经营、加工、贮藏、运输等活动中的动物防疫实施监督管理。
-/

/- 监督管理职责。动物卫生监督机构依条例对列明活动中的动物防疫实施监督管理。 -/
def oversightMandateApplies (coveredActivity animalHealthOversightBody : Bool) : Bool :=
  coveredActivity && animalHealthOversightBody

theorem oversightMandateAppliesWhen (animalHealthOversightBody : Bool) : oversightMandateApplies true animalHealthOversightBody = animalHealthOversightBody := by
  simp [oversightMandateApplies]

example : oversightMandateApplies true true = true := by decide
example : oversightMandateApplies true false = false := by decide

/- 原文
第三十二条　动物卫生监督机构执行监督检查任务，可以采取下列措施，有关单位和个人不得拒绝或者阻碍：
（一）对动物、动物产品按照规定采样、留验、抽检；
（二）对感染规定动物疫病或者疑似感染规定动物疫病的动物、动物产品及相关物品进行隔离、查封、扣押和处理；
（三）对依法应当检疫而未经检疫的动物实施补检；
（四）对依法应当检疫而未经检疫的动物产品，具备补检条件的实施补检，不具备补检条件的予以没收销毁；
（五）查验检疫证明、检疫标志和畜禽标识；
（六）进入有关场所调查取证，查阅、复制与动物防疫有关的资料。
-/

/- 第五项查验权。动物卫生监督机构执行监督检查任务时可以查验检疫证明。 -/
def inspectCertificateAuthorityApplies (animalHealthOversightBody performingInspection : Bool) : Bool :=
  animalHealthOversightBody && performingInspection

theorem inspectCertificateAuthorityAppliesWhen (performingInspection : Bool) : inspectCertificateAuthorityApplies true performingInspection = performingInspection := by
  simp [inspectCertificateAuthorityApplies]

example : inspectCertificateAuthorityApplies true true = true := by decide
example : inspectCertificateAuthorityApplies true false = false := by decide

/- 原文
第三十三条　经无疫区内公路运输动物、动物产品的，托运人必须取得检疫合格证明，承运人必须凭检疫合格证明承运。检疫证明必须随货同行。
-/

/- 检疫合格证明随货。托运人须取得证明，承运人凭证明承运，证明随货同行。 -/
def roadTransportDocumentsCompliant (shipperHasCertificate carrierReliesOnCertificate certificateAccompaniesCargo : Bool) : Bool :=
  shipperHasCertificate && carrierReliesOnCertificate && certificateAccompaniesCargo

theorem roadTransportDocumentsCompliantWhen (certificateAccompaniesCargo : Bool) : roadTransportDocumentsCompliant true true certificateAccompaniesCargo = certificateAccompaniesCargo := by
  simp [roadTransportDocumentsCompliant]

example : roadTransportDocumentsCompliant true true true = true := by decide
example : roadTransportDocumentsCompliant true true false = false := by decide

/- 原文
第三十七条　当事人对行政处罚决定不服的,可以依法申请行政复议或者提起行政诉讼。
-/

/- 救济方式。不服行政处罚的当事人可依法申请行政复议或者提起行政诉讼。 -/
def selectsStatutoryRemedy (seeksReconsideration filesAdministrativeSuit : Bool) : Bool :=
  seeksReconsideration || filesAdministrativeSuit

theorem selectsStatutoryRemedyWhen (filesAdministrativeSuit : Bool) : selectsStatutoryRemedy true filesAdministrativeSuit = true := by
  simp [selectsStatutoryRemedy]

example : selectsStatutoryRemedy false true = true := by decide
example : selectsStatutoryRemedy false false = false := by decide

/- 原文
第三十八条　动物卫生监督机构、动物疫病预防控制机构及其工作人员有下列行为之一的,由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：
（一）未按照规定实施检疫、检测的；
（二）出具虚假检疫证明或者动物疫病检测健康证明的；
（三）未履行动物防疫、检疫、防疫监督、动物疫病监测、检测职责的；
（四）其他玩忽职守、滥用职权、徇私舞弊等行为。
第8章 附则
-/

/- 责令改正。所列机构及人员有列明行为之一，由有关部门责令改正。 -/
def orderToCorrectRequired (listedInstitutionOrStaff listedMisconduct : Bool) : Bool :=
  listedInstitutionOrStaff && listedMisconduct

theorem orderToCorrectRequiredWhen (listedMisconduct : Bool) : orderToCorrectRequired true listedMisconduct = listedMisconduct := by
  simp [orderToCorrectRequired]

example : orderToCorrectRequired true true = true := by decide
example : orderToCorrectRequired true false = false := by decide

/- 原文
第四十条　本条例自2012年1月1日起施行。
PAGE
- 1 -
-/

/- 施行日。本条例自2012年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced (calendarDate : Nat) : Bool :=
  decide (20120101 ≤ calendarDate)

theorem commencementBoundary : hasCommenced 20120101 = true ∧ hasCommenced 20111231 = false := by
  decide

example : hasCommenced 20120101 = true := by decide
example : hasCommenced 20111231 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市无规定动物疫病区建设管理条例»
