import Std

/- 《广州市生猪屠宰和生猪产品流通管理条例》
广州市人民代表大会常务委员会 · 索引公布日 2015-12-23
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
-/

namespace LocalLaw.«广东省».«广州市».«广州市生猪屠宰和生猪产品流通管理条例»

/- 原文
第二条　本条例所称生猪产品是指生猪屠宰后未经加工的胴体、肉、脂、骨、脏器、血液、头、尾、蹄、皮等。
-/

/- 定义中共同的加工状态和来源。本条列举的生猪产品应来源于生猪屠宰且未经加工。 -/
def meetsProductOriginAndProcessing (fromSlaughter unprocessed : Bool) : Bool :=
  unprocessed && fromSlaughter

theorem processedFailsProductConditions (origin : Bool) :
    meetsProductOriginAndProcessing origin false = false := by rfl

example : meetsProductOriginAndProcessing true true = true := by decide
example : meetsProductOriginAndProcessing false true = false := by decide

/- 原文
第十一条　屠宰厂（场）的选址、设立条件和建设标准应当符合国务院《生猪屠宰管理条例》的规定和国家关于生猪屠宰与分割车间设计规范、肉类加工厂卫生规范、动物防疫条件等方面的要求。
-/

/- 屠宰厂（场）选址、设立与建设的合规要求。须同时符合国务院条例和国家有关要求，将其具体内容视为外部事实。 -/
def meetsEstablishmentStandards (nationalRequirements stateCouncilRules : Bool) : Bool :=
  nationalRequirements && stateCouncilRules

theorem meetsEstablishmentStandardsBoundary (rules : Bool) : meetsEstablishmentStandards false rules = false := by
  rfl

example : meetsEstablishmentStandards true true = true := by decide
example : meetsEstablishmentStandards false true = false := by decide

/- 原文
第十二条　屠宰厂（场）屠宰生猪，应当符合国家规定的操作规程和技术要求，保证生猪产品质量安全。
-/

/- 屠宰厂（场）的合规及质量安全义务。应符合国家规定的操作规程、技术要求，并保证产品质量安全。 -/
def meetsSlaughterDuties (qualityAssured proceduresMet technicalRequirementsMet : Bool) : Bool :=
  qualityAssured && (proceduresMet && technicalRequirementsMet)

theorem meetsSlaughterDutiesBoundary (procedures technical : Bool) : meetsSlaughterDuties false procedures technical = false := by
  rfl

example : meetsSlaughterDuties true true true = true := by decide
example : meetsSlaughterDuties false true true = false := by decide

/- 原文
第十六条　屠宰厂（场）屠宰的生猪，应当由动物防疫监督机构进行检疫，并由农业（畜牧兽医）行政管理部门对违禁药物含量等组织检测；未经检疫或者经检疫、检测不合格的生猪不得屠宰。
待宰的生猪应当在规定的时间内运抵屠宰厂（场）进行检疫和检测。具体时间由市农业（畜牧兽医）行政管理部门根据检测技术水平确定。
-/

/- 第一款准宰前置条件。生猪须经检疫且检疫、检测合格。 -/
def meetsPreSlaughterChecks (testPassed quarantined quarantinePassed : Bool) : Bool :=
  testPassed && (quarantined && quarantinePassed)

theorem meetsPreSlaughterChecksBoundary (q p : Bool) : meetsPreSlaughterChecks false q p = false := by
  rfl

example : meetsPreSlaughterChecks true true true = true := by decide
example : meetsPreSlaughterChecks false true true = false := by decide

/- 原文
第十七条　屠宰厂（场）生产生猪产品应当按照国家有关法律、法规以及有关的国家标准、行业标准的规定进行检疫、违禁药物含量等的检测和品质检验。
-/

/- 产品检疫、检测与品质检验义务。应按相关法律法规及国家、行业标准执行检疫、有关检测和品质检验。 -/
def meetsProductionInspectionDuties (qualityInspection quarantine prohibitedDrugTesting : Bool) : Bool :=
  qualityInspection && (quarantine && prohibitedDrugTesting)

theorem meetsProductionInspectionDutiesBoundary (q t : Bool) : meetsProductionInspectionDuties false q t = false := by
  rfl

example : meetsProductionInspectionDuties true true true = true := by decide
example : meetsProductionInspectionDuties false true true = false := by decide

/- 原文
第十九条　屠宰环节生猪产品的检疫和品质检验，必须与屠宰同步进行。经检疫、检验合格的生猪产品，由动物防疫监督机构和屠宰厂（场）分别出具动物产品检疫合格证明和畜产品检验合格证明，同时加盖或者加封验讫标志。
未经检疫、检验或者经检疫、检验以及检测不合格的生猪产品不得出厂（场）。
经检疫、检验、检测不合格的生猪和生猪产品，应当在检疫、检验、检测人员的监督下，按照国家有关规定处理。
-/

/- 第二款出厂（场）前置条件。产品未经检疫、检验或检疫、检验、检测不合格的，不得出厂。 -/
def meetsFactoryReleaseChecks (testPassed quarantined inspected quarantinePassed inspectionPassed : Bool) : Bool :=
  testPassed && (quarantined && inspected && quarantinePassed && inspectionPassed)

theorem meetsFactoryReleaseChecksBoundary (q i qp ip : Bool) : meetsFactoryReleaseChecks false q i qp ip = false := by
  rfl

example : meetsFactoryReleaseChecks true true true true true = true := by decide
example : meetsFactoryReleaseChecks true true false true true = false := by decide

/- 原文
第二十一条　禁止伪造、转让、涂改、冒用生猪屠宰许可证、动物产品检疫合格证明和畜产品检验合格证明。
3.  生猪产品流通管理
-/

/- 证件禁止行为。禁止伪造、转让、涂改、冒用所列证件。 -/
inductive DocumentAct where
  | forge | transfer | alter | impersonate | display

inductive CoveredDocument where
  | slaughterLicense | quarantineCertificate | inspectionCertificate | other

def prohibitedDocumentAct (doc : CoveredDocument) (act : DocumentAct) : Bool :=
  match doc, act with
  | .other, _ | _, .display => false
  | _, _ => true

theorem listedActsProhibitedForSlaughterLicense :
    prohibitedDocumentAct .slaughterLicense .forge = true ∧
    prohibitedDocumentAct .slaughterLicense .transfer = true ∧
    prohibitedDocumentAct .slaughterLicense .alter = true ∧
    prohibitedDocumentAct .slaughterLicense .impersonate = true := by decide

example : prohibitedDocumentAct .inspectionCertificate .alter = true := by decide
example : prohibitedDocumentAct .quarantineCertificate .display = false := by decide

/- 原文
第二十二条　在本市流通的生猪产品应当是依法设立的屠宰厂（场）生产的，经检疫、检验合格的生猪产品。
生猪产品经营者、食堂，以及从事餐饮服务、肉制品加工的经营者不得经营、采购、使用有下列情形的生猪产品：
（一）没有检疫、检验合格证明的；
（二）腐败变质、污秽不洁或者有其他感官性状异常可能对人体健康有害的；
（三）非法屠宰厂（场）生产的或者没有明确的生猪产品生产厂家标示的；
（四）注水或者注入、涂抹了有毒、有害物质的；
（五）法律、法规规定的有其他不得流通情形的生猪产品。
-/

/- 第一款市内流通前置条件。产品须由依法设立的屠宰厂（场）生产，且检疫、检验合格。 -/
def meetsCirculationConditions (lawfulPlant quarantinePassed inspectionPassed : Bool) : Bool :=
  lawfulPlant && (quarantinePassed && inspectionPassed)

theorem meetsCirculationConditionsBoundary (q i : Bool) : meetsCirculationConditions false q i = false := by
  rfl

example : meetsCirculationConditions true true true = true := by decide
example : meetsCirculationConditions false true true = false := by decide

/- 原文
第二十五条　生猪产品经营者应当在其经营店档的显著位置如实明示所销售生猪产品质量安全的有关信息，包括：生猪产品生产厂家和检疫、检验合格证明等。
-/

/- 经营店档主要公示义务。经营者应在显著位置如实明示生产厂家、检疫和检验合格证明等。 -/
def meetsListedDisplayDuties (prominent truthful producerShown quarantineProofShown inspectionProofShown : Bool) : Bool :=
  prominent && (truthful && producerShown && quarantineProofShown && inspectionProofShown)

theorem meetsListedDisplayDutiesBoundary (t p q i : Bool) : meetsListedDisplayDuties false t p q i = false := by
  rfl

example : meetsListedDisplayDuties true true true true true = true := by decide
example : meetsListedDisplayDuties true false true true true = false := by decide

/- 原文
第二十七条　肉菜市场开办者、超市经营者应当在每月5日前，统一将上月登记的本市场内所经营生猪产品的来源、数量、品种等与生猪产品质量安全有关的信息，如实告知所在地的区生猪屠宰和生猪产品流通行政主管部门或者其派出机构。
生猪产品经营者应当按照本条例第二十三条规定登记的内容依照前款规定进行告知，但市场内的生猪产品零售者除外。
4.  其他规定
-/

/- 告知义务的主体与每月期限。肉菜市场开办者、超市经营者及市场内零售者以外的生猪产品经营者应于每月五日前告知。 -/
inductive MonthlyReporter where
  | marketOperator | supermarketOperator | marketRetailer | otherPorkOperator

def requiredReporter : MonthlyReporter → Bool
  | .marketRetailer => false
  | _ => true

def monthlyReportTimely (dayOfMonth : Nat) : Bool :=
  decide (1 ≤ dayOfMonth ∧ dayOfMonth < 5)

theorem fifthDayDoesNotMeetDeadline : monthlyReportTimely 5 = false := by decide

example : (requiredReporter .marketOperator && monthlyReportTimely 4) = true := by decide
example : (requiredReporter .marketRetailer && monthlyReportTimely 4) = false := by decide

/- 原文
第三十九条　从事餐饮服务的经营者以及食堂违反本条例第二十二条第二款规定，采购非法屠宰的生猪产品以及未经检疫、检验或者经检疫、检验不合格的生猪产品的，由卫生行政管理部门没收不合格生猪产品，处以一万元以上十万元以下罚款。
从事肉制品加工的经营者违反本条例第二十二条第二款规定，采购非法屠宰的生猪产品以及未经检疫、检验或者经检疫、检验不合格的生猪产品的，由质量监督行政管理部门没收不合格生猪产品，处以一万元以上十万元以下罚款。
-/

/- 符合本条违法采购情形后的行政处理。餐饮经营者和食堂由卫生行政管理部门处理，肉制品加工经营者由质量监督行政管理部门处理，均没收不合格产品且罚款一万至十万元。 -/
inductive PurchasingOperator where
  | catering | canteen | meatProcessor
inductive ConfiscatingAuthority where
  | health | qualitySupervision
  deriving DecidableEq

def confiscatingAuthority : PurchasingOperator → ConfiscatingAuthority
  | .catering | .canteen => .health
  | .meatProcessor => .qualitySupervision

def procurementFineInRange (yuan : Nat) : Bool :=
  decide (10000 ≤ yuan ∧ yuan ≤ 100000)

theorem fineEndpointsIncluded :
    procurementFineInRange 10000 = true ∧ procurementFineInRange 100000 = true := by decide

example : confiscatingAuthority .meatProcessor = .qualitySupervision ∧
    procurementFineInRange 10001 = true := by decide
example : confiscatingAuthority .canteen ≠ .qualitySupervision ∧
    procurementFineInRange 100001 = false := by decide

end LocalLaw.«广东省».«广州市».«广州市生猪屠宰和生猪产品流通管理条例»
