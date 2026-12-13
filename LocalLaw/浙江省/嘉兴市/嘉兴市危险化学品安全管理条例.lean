import Std

/- 《嘉兴市危险化学品安全管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市危险化学品安全管理条例»

/- 原文
第二条　本市行政区域内危险化学品的生产、贮存、使用、经营、运输和废弃处置的安全管理，适用本条例。
危险化学品的具体范围，按照国务院应急管理部门会同有关部门确定、公布的目录执行。
-/

/- 行政区域适用范围。本市区域内属于条例所列事项的管理，按国务院应急管理部门会同有关部门确定并公布的目录判断对象是否属于范围 -/
def ordinanceApplies (withinCity coveredManagementMatter inOfficialCatalog : Bool) : Bool :=
  withinCity && coveredManagementMatter && inOfficialCatalog

theorem localCoveredMatterFollowsCatalog (inOfficialCatalog : Bool) :
    ordinanceApplies true true inOfficialCatalog = true ↔ inOfficialCatalog = true := by
  simp [ordinanceApplies]

example : ordinanceApplies true true true = true := rfl
example : ordinanceApplies false true true = false := rfl
example : ordinanceApplies true true false = false := rfl

/- 原文
第三条　市、县（市、区）人民政府，嘉兴经济技术开发区（国际商务区）、嘉兴港区管委会应当加强对危险化学品安全管理工作的领导，协调解决重大问题，并将所需经费纳入财政预算。
镇人民政府、街道办事处应当按照职责，加强对本区域内危险化学品安全状况的监督检查，协助人民政府有关部门依法履行危险化学品安全监督管理职责。
-/

/- 第一款所列机关的领导、协调和预算职责。市和县级人民政府及条例列明的两个管委会均有加强领导、协调解决重大问题和将所需经费纳入财政预算的职责 -/
inductive AdministrativeBody where
  | municipalGovernment | countyGovernment | developmentZoneCommittee | portZoneCommittee
  | townshipGovernment | subdistrictOffice
  deriving DecidableEq

def hasFirstParagraphDuties : AdministrativeBody → Bool
  | .municipalGovernment | .countyGovernment | .developmentZoneCommittee | .portZoneCommittee =>
    true
  | .townshipGovernment | .subdistrictOffice => false

def meetsFirstParagraphDuties (body : AdministrativeBody)
    (strengthensLeadership coordinatesMajorIssues budgetsFunds : Bool) : Bool :=
  !hasFirstParagraphDuties body ||
    (strengthensLeadership && coordinatesMajorIssues && budgetsFunds)

theorem budgetAuthorityMustDischargeAllThreeDuties (body : AdministrativeBody)
    (covered : hasFirstParagraphDuties body = true)
    (leadership coordination budget : Bool) :
    meetsFirstParagraphDuties body leadership coordination budget = true ↔
      leadership = true ∧ coordination = true ∧ budget = true := by
  simp [meetsFirstParagraphDuties, covered, and_assoc]

example : meetsFirstParagraphDuties .developmentZoneCommittee true true true = true := rfl
example : meetsFirstParagraphDuties .portZoneCommittee true true false = false := rfl
example : hasFirstParagraphDuties .townshipGovernment = false := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市危险化学品安全管理条例»


/- 《嘉兴市危险化学品安全管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市危险化学品安全管理条例».Extra1

/- 原文
第一条　为了加强危险化学品的安全管理，防止和减少危险化学品事故，保障人民群众生命财产安全，保护环境，根据《中华人民共和国安全生产法》、国务院《危险化学品安全管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。将管理、事故防控、生命财产安全和环境保护作为并列目的 -/
def coversLegislativePurposes (management accidentPrevention publicSafety environmentalProtection : Bool) : Bool :=
  management && accidentPrevention && publicSafety && environmentalProtection
theorem purposeIncludesEnvironmentalProtection :
    coversLegislativePurposes true true true false = false := rfl
example : coversLegislativePurposes true true true true = true := rfl
example : coversLegislativePurposes false true true true = false := rfl

/- 原文
第七条　市、县（市、区）人民政府应当统筹规划，合理布局用于危险化学品生产、贮存的化工园区（集聚区）。
鼓励工业园区划定区域，专门用于危险化学品使用单位装卸和贮存危险化学品。
-/

/- 政府规划职责与园区鼓励事项。市级及县级政府承担统筹规划和合理布局职责，工业园区划区属于鼓励事项 -/
inductive PlanningActor where
  | municipalGovernment
  | countyLevelGovernment
  | industrialPark
  | other
  deriving DecidableEq

inductive PlanningRule where
  | coordinatePlanningAndLayout
  | encourageDesignatedArea
  | noRule
  deriving DecidableEq

def planningRule : PlanningActor → PlanningRule
  | .municipalGovernment | .countyLevelGovernment => .coordinatePlanningAndLayout
  | .industrialPark => .encourageDesignatedArea
  | .other => .noRule

theorem industrialParkHasEncouragement :
    planningRule .industrialPark = .encourageDesignatedArea := rfl
example : planningRule .municipalGovernment = .coordinatePlanningAndLayout := rfl
example : planningRule .countyLevelGovernment = .coordinatePlanningAndLayout := rfl
example : planningRule .other ≠ .coordinatePlanningAndLayout := by decide

/- 原文
第八条　禁止在化工园区（集聚区）外新建、改建、扩建危险化学品生产、贮存项目，加油（气、氢）站、港口（铁路、航空）危险化学品建设项目、危险化学品输送管道和危险化学品使用单位的配套项目除外。
-/

/- 项目区位禁止。将原文适用的新建、改建或扩建项目及法定例外资格作为已判定的输入 -/
def projectLocationProhibited (coveredProject outsidePark statutoryException : Bool) : Bool :=
  coveredProject && outsidePark && !statutoryException
theorem coveredOutsideProjectProhibited :
    projectLocationProhibited true true false = true := rfl
example : projectLocationProhibited true false false = false := rfl
example : projectLocationProhibited true true true = false := rfl
example : projectLocationProhibited false true false = false := rfl

/- 原文
第十二条　贮存危险化学品的场所（包括专用仓库、专用场地、专用贮存室）设置应当符合国家规定，并经过安全评价。市应急管理部门根据法律、行政法规和有关国家标准、行业标准，会同有关部门制定专用场地和专用贮存室安全管理的具体规范，报市人民政府批准后公布实施。
贮存剧毒、易制爆危险化学品的场所，还应当符合法律、法规、规章以及有关公共安全行业标准的要求。
-/

/- 场所行政要求与规范制定程序。以符合国家规定和通过安全评价为一般条件，特殊类别另须满足适用标准要求，专题规范由应急管理部门会同有关部门制定并经市政府批准后公布实施 -/
def storageAdministrativeRequirements
    (nationalCompliance assessment specialCategory additionalCompliance : Bool) : Bool :=
  nationalCompliance && assessment && (!specialCategory || additionalCompliance)

def municipalStandardsProcedure
    (draftedJointly municipalApprovalBeforePublication publishedForImplementation : Bool) : Bool :=
  draftedJointly && municipalApprovalBeforePublication && publishedForImplementation

theorem specialStorageRequiresAdditionalCompliance :
    storageAdministrativeRequirements true true true false = false := rfl
example : storageAdministrativeRequirements true true false false = true := rfl
example : storageAdministrativeRequirements true false false true = false := rfl
example : municipalStandardsProcedure true true true = true := rfl
example : municipalStandardsProcedure true false true = false := rfl

/- 原文
第十三条　从事危险化学品运输的，应当依法取得有关运输许可证，配备专职安全管理人员，并向市场监督管理部门办理登记手续。
禁止危险化学品运输车辆挂靠经营。
-/

/- 运输经营行政条件。运输经营须具备依法取得的运输许可、专职安全管理人员和市场监督管理登记，并排除挂靠经营 -/
def transportAdministrativeRequirements
    (licensed fullTimeSafetyStaff marketRegistration affiliatedOperation : Bool) : Bool :=
  licensed && fullTimeSafetyStaff && marketRegistration && !affiliatedOperation

theorem affiliationFailsTransportRequirements :
    transportAdministrativeRequirements true true true true = false := rfl
example : transportAdministrativeRequirements true true true false = true := rfl
example : transportAdministrativeRequirements true false true false = false := rfl
example : transportAdministrativeRequirements true true false false = false := rfl

/- 原文
第二十条　本条例自2022年5月1日起施行。
—
1
—
—
1
—
-/

/- 施行日。以年月日的八位整数比较施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachesCommencement (yyyymmdd : Nat) : Bool :=
  20220501 ≤ yyyymmdd
theorem commencementIncludesMayFirst : reachesCommencement 20220501 = true := by decide
example : reachesCommencement 20220430 = false := by decide
example : reachesCommencement 20220502 = true := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市危险化学品安全管理条例».Extra1
