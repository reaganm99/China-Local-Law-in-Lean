import Std

/- 《深圳市畜禽屠宰与检疫检验管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2020-07-06，施行日 2020-07-06
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市畜禽屠宰与检疫检验管理条例»

/- 原文
第一条　为了加强畜禽屠宰与检疫检验管理，防止畜禽传染病的传播，减少畜禽产品中有害物质对人体的危害，保障人体健康和生命安全，根据有关法律、法规，结合深圳市实际，制定本条例。
-/

/- 立法目的中的管理和民生事项。条例以加强畜禽屠宰和检疫检验管理、保障人体健康和生命安全为制定目的。 -/
def regulatoryPurposeCheck (strengthenManagement protectHealthAndLife : Bool) : Bool :=
  strengthenManagement && protectHealthAndLife

theorem regulatoryPurpose  :
    regulatoryPurposeCheck true true = true := by
  decide

example : regulatoryPurposeCheck true true = true := by decide
example : regulatoryPurposeCheck true false = false := by decide

/- 原文
第二条　本市行政区域内的畜禽屠宰与检疫检验适用本条例。
畜禽及其产品的进出口检疫检验和畜禽食品的卫生检验，依照有关法律、法规的规定执行。
-/

/- 地域与事项范围。深圳市行政区域内的屠宰与检疫检验适用本条例，特别事项依相关法律法规。 -/
def localRegulatoryScopeCheck (withinShenzhen coveredSlaughterOrInspection outsideSpecialReferences : Bool) : Bool :=
  withinShenzhen && coveredSlaughterOrInspection && outsideSpecialReferences

theorem localRegulatoryScope  :
    localRegulatoryScopeCheck true true true = true := by
  decide

example : localRegulatoryScopeCheck true true true = true := by decide
example : localRegulatoryScopeCheck true true false = false := by decide

/- 原文
第三条　本条例所称畜，是指猪、牛、羊及其他家畜；禽，是指鸡、鸭、鹅及其他家禽；畜禽产品，是指未经加工的畜禽的肉、脏器、骨、头、蹄、血液、皮张等。
本条例所称检疫，是指依法对畜禽及其产品是否染上或者携带检疫对象所进行的检查；检验，是指依法对畜禽及其产品是否含有盐酸克伦特罗(俗称瘦肉精)及其他有害成分进行的检测。
本条例所称其他有害成分，是指国家规定的食品动物禁用的兽药和其他物质。
-/

/- 法规用语畜和禽。猪牛羊和其他家畜为畜，鸡鸭鹅和其他家禽为禽。 -/
inductive AnimalClass
  | livestock
  | poultry
  deriving DecidableEq

inductive NamedAnimal
  | pig | cattle | sheep | otherLivestock
  | chicken | duck | goose | otherPoultry

def classOfAnimal : NamedAnimal → AnimalClass
  | .pig | .cattle | .sheep | .otherLivestock => .livestock
  | .chicken | .duck | .goose | .otherPoultry => .poultry

theorem livestockAndPoultryClassification :
    classOfAnimal .pig = .livestock ∧ classOfAnimal .chicken = .poultry := by decide

example : classOfAnimal .duck = .poultry := by decide
example : classOfAnimal .sheep ≠ .poultry := by decide

/- 原文
第四条　市、区市场监管部门主管本行政区域内的畜禽检疫检验工作，负责畜禽屠宰加工行业的管理、制定行业发展规划、操作规程和技术要求、市场内畜禽及其产品加工、销售的监督管理和对私设屠宰场（点）、非法屠宰畜禽行为的查处工作；市、区动物卫生监督机构负责畜禽检疫检验和监督工作。
市、区公安、规划和自然资源、生态环境、住房建设、卫生健康等部门，按照各自职能，做好有关畜禽屠宰与检疫检验的管理工作。
各街道办事处、居民委员会等应当配合有关部门，做好有关畜禽屠宰与检疫检验的管理工作。
-/

/- 监管职责分配。市区市场监管部门主管，街道办事处及居民委员会应配合有关部门。 -/
def administrativeCoordinationCheck (marketRegulatorLeads streetOfficeCooperates residentsCommitteeCooperates : Bool) : Bool :=
  marketRegulatorLeads && streetOfficeCooperates && residentsCommitteeCooperates

theorem administrativeCoordination  :
    administrativeCoordinationCheck true true true = true := by
  decide

example : administrativeCoordinationCheck true true true = true := by decide
example : administrativeCoordinationCheck true true false = false := by decide

/- 原文
第五条　畜的屠宰及其检疫检验实行定点屠宰、集中检疫检验和屠宰、检疫检验、经营三分开的原则。
-/

/- 屠宰检验管理原则。对畜实行定点屠宰、集中检疫检验，屠宰、检疫检验和经营实行分离。 -/
def slaughterAdministrationPrinciplesCheck (designatedSlaughter centralizedInspection threeActivitiesSeparated : Bool) : Bool :=
  designatedSlaughter && centralizedInspection && threeActivitiesSeparated

theorem slaughterAdministrationPrinciples  :
    slaughterAdministrationPrinciplesCheck true true true = true := by
  decide

example : slaughterAdministrationPrinciplesCheck true true true = true := by decide
example : slaughterAdministrationPrinciplesCheck true true false = false := by decide

/- 原文
第八条　畜屠宰场应当具备下列条件：
（一）选址、建设应当符合城市规划、环境保护及防疫要求；
（二）场区结构布局合理，屠宰工艺流程应当符合屠宰检疫检验要求；具有与屠宰量相适应的候宰间、屠宰间、病畜隔离间、急宰间和肉品预冷车间等基本设施。上述设施应当光照充足，通风良好。其中屠宰间、急宰间、肉品预冷车间内的墙壁、操作台应当贴上白色光滑、易清洗的建筑材料；
（三）水源充足，水质符合国家规定的饮用水标准；
（四）有污物、污水无害化处理、处置设施；
（五）有健全的卫生和消毒管理制度；
（六）运载工具和盛器应当符合卫生防疫要求；
（七）畜屠宰从业人员身体健康，并持有健康证明；
（八）法律、法规规定的其他条件。
-/

/- 选址建设规定中的城市规划与环保条件。屠宰场选址建设须符合城市规划及环境保护要求。 -/
def planningAndEnvironmentalPrerequisitesCheck (compliesWithCityPlanning compliesWithEnvironmentalRequirements : Bool) : Bool :=
  compliesWithCityPlanning && compliesWithEnvironmentalRequirements

theorem planningAndEnvironmentalPrerequisites  :
    planningAndEnvironmentalPrerequisitesCheck true true = true := by
  decide

example : planningAndEnvironmentalPrerequisitesCheck true true = true := by decide
example : planningAndEnvironmentalPrerequisitesCheck true false = false := by decide

/- 原文
第九条　畜屠宰场建成后，由市人民政府按照《生猪屠宰管理条例》的规定组织有关部门进行审查，审查合格的，颁发定点屠宰证，由市、区动物卫生监督机构发给《动物防疫合格证》；未取得《动物防疫合格证》的，不得开业或者投产使用。
-/

/- 开业前证件条件。畜屠宰场应具备动物防疫合格证方可开业或投产。 -/
def operationDocumentGateCheck (slaughterFacility hasAnimalPreventionCertificate : Bool) : Bool :=
  slaughterFacility && hasAnimalPreventionCertificate

theorem operationDocumentGate  :
    operationDocumentGateCheck true true = true := by
  decide

example : operationDocumentGateCheck true true = true := by decide
example : operationDocumentGateCheck true false = false := by decide

/- 原文
第十二条　禁止健康畜与病畜混宰。对病畜，应当根据疫病性质按照国家有关规定进行处理；发现人畜共患烈性传染病时，应当在二十四小时内报告市、区市场监管部门和卫生健康部门，并按照国家有关规定进行处理。
-/

/- 报告程序。触发报告义务时，应于二十四小时内报告市场监管和卫生健康部门。 -/
def timelyJointReportingCheck (withinTwentyFourHours marketRegulatorNotified healthDepartmentNotified : Bool) : Bool :=
  withinTwentyFourHours && marketRegulatorNotified && healthDepartmentNotified

theorem timelyJointReporting  :
    timelyJointReportingCheck true true true = true := by
  decide

example : timelyJointReportingCheck true true true = true := by decide
example : timelyJointReportingCheck true true false = false := by decide

/- 原文
第十六条　市、区动物卫生监督机构应当严格按照国家有关规定，派出动物检疫员到畜屠宰现场进行屠宰检疫检验工作。
经检疫检验合格的，由动物卫生监督机构在畜胴体上加盖验讫印章并出具畜产品检疫合格证明，由屠宰场出具肉品品质检验合格证；经检疫检验不合格的，该抽样批的畜和畜产品应当予以封存、销毁。
-/

/- 合格后出具凭证。经检疫检验合格时，动物卫生监督机构出具检疫合格证明，屠宰场出具肉品品质检验合格证。 -/
def passingInspectionDocumentsCheck (inspectionPassed quarantineDocumentIssuedByAuthority qualityDocumentIssuedBySlaughterhouse : Bool) : Bool :=
  inspectionPassed && quarantineDocumentIssuedByAuthority && qualityDocumentIssuedBySlaughterhouse

theorem passingInspectionDocuments  :
    passingInspectionDocumentsCheck true true true = true := by
  decide

example : passingInspectionDocumentsCheck true true true = true := by decide
example : passingInspectionDocumentsCheck true true false = false := by decide

/- 原文
第十七条　动物检疫员应当具有相应的专业知识，并取得省农业农村部门统一考核、颁发的动物检疫员证书，实行持证上岗。
动物检疫员应当按照国家有关规定履行其职责。
-/

/- 持证上岗条件。动物检疫员须具备相应专业知识和省农业农村部门统一考核颁发的证书。 -/
def inspectorCredentialsCheck (relevantProfessionalKnowledge certificateFromProvincialAuthority : Bool) : Bool :=
  relevantProfessionalKnowledge && certificateFromProvincialAuthority

theorem inspectorCredentials  :
    inspectorCredentialsCheck true true = true := by
  decide

example : inspectorCredentialsCheck true true = true := by decide
example : inspectorCredentialsCheck true false = false := by decide

/- 原文
第十九条　畜产品上市应当提供有效的验讫印章、检疫合格证明和肉品品质检验合格证；未经检疫检验或者检疫检验不合格的畜产品，不得加工、销售。
由市外运入本市的畜产品应当向市动物卫生监督机构报验，并接受监督。具体报验办法由市市场监管部门另行制定。
任何组织和个人不得对已检疫检验合格的畜及其产品灌注泥沙、水或者其他物质。
-/

/- 上市凭证。畜产品上市应提供有效验讫印章、检疫合格证明及肉品品质检验合格证。 -/
def marketDocumentsCheck (validInspectionStamp validQuarantineCertificate validQualityCertificate : Bool) : Bool :=
  validInspectionStamp && validQuarantineCertificate && validQualityCertificate

theorem marketDocuments  :
    marketDocumentsCheck true true true = true := by
  decide

example : marketDocumentsCheck true true true = true := by decide
example : marketDocumentsCheck true true false = false := by decide

/- 原文
第二十二条　进入屠宰场（点）的禽应当提供产地县级以上动物卫生监督机构出具的产地检疫证明。
-/

/- 进场证明。进入屠宰场点的禽应提供产地县级以上动物卫生监督机构出具的产地检疫证明。 -/
def poultryEntryDocumentCheck (certificateIdentifiesOrigin issuerIsOriginAuthorityAtCountyLevelOrAbove : Bool) : Bool :=
  certificateIdentifiesOrigin && issuerIsOriginAuthorityAtCountyLevelOrAbove

theorem poultryEntryDocument  :
    poultryEntryDocumentCheck true true = true := by
  decide

example : poultryEntryDocumentCheck true true = true := by decide
example : poultryEntryDocumentCheck true false = false := by decide

/- 原文
第二十五条　禽的屠宰与检疫检验，本章没有规定的，参照本条例第二、三章有关规定执行。
-/

/- 章节参照条件。属于禽屠宰或检疫检验且本章没有规定时，参照第二、三章相关规定。 -/
def chapterCrossReferenceCheck (concernsPoultrySlaughterOrInspection currentChapterLacksProvision : Bool) : Bool :=
  concernsPoultrySlaughterOrInspection && currentChapterLacksProvision

theorem chapterCrossReference  :
    chapterCrossReferenceCheck true true = true := by
  decide

example : chapterCrossReferenceCheck true true = true := by decide
example : chapterCrossReferenceCheck true false = false := by decide

/- 原文
第三十四条　违反本条例第二十二条规定，屠宰无检疫证明的禽的，由市、区动物卫生监督机构责令改正，处同类检疫合格动物、动物产品货值金额百分之十以上百分之五十以下罚款。
-/

/- 行政罚款比例。屠宰无检疫证明的禽的，按同类合格动物或动物产品货值的百分之十至百分之五十罚款。 -/
def article34FineWithinRange (value fine : Nat) : Bool :=
  decide (10 * value ≤ 100 * fine ∧ 100 * fine ≤ 50 * value)

theorem fineRateEndpoints (value : Nat) :
    article34FineWithinRange (100 * value) (10 * value) = true ∧
    article34FineWithinRange (100 * value) (50 * value) = true := by
  unfold article34FineWithinRange
  constructor <;> simp only [decide_eq_true_eq] <;> omega

example : article34FineWithinRange 100 30 = true := by decide
example : article34FineWithinRange 100 51 = false := by decide

/- 原文
第三十九条　本条例自2004年7月1日起施行。
PAGE
-/

/- 施行日。原文规定自2004年7月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def slaughterOrdinanceStartCheck (yyyymmdd : Nat) : Bool :=
  decide (20040701 ≤ yyyymmdd)

theorem slaughterOrdinanceStart :
    slaughterOrdinanceStartCheck 20040701 = true ∧ slaughterOrdinanceStartCheck 20040630 = false := by decide

example : slaughterOrdinanceStartCheck 20040702 = true := by decide
example : slaughterOrdinanceStartCheck 20040630 = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市畜禽屠宰与检疫检验管理条例»
