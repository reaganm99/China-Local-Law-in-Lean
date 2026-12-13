import Std

/- 《淮安市文物保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市文物保护条例»

/- 原文
第十九条　不可移动文物按照下列规定确定保护管理责任人：
（一）国有不可移动文物的使用人为保护管理责任人；
（二）非国有不可移动文物的所有人为保护管理责任人，但所有人和使用人有合法约定的，从其约定；
（三）不可移动文物所有权不明确、国有不可移动文物无使用人或者使用人不明确的，由所在地县（区）人民政府指定保护管理责任人。
市、县（区）人民政府应当与不可移动文物保护管理责任人签订文物保护责任书。
-/

/- 第一款保护管理责任人的确定。所有权不明或国有文物没有明确使用人，由所在地县（区）政府指定。非国有文物依合法约定确定，无约定时由所有人承担。 -/
inductive HeritageOwnership where
  | unclear | stateOwned | nonStateOwned

inductive CustodianBasis where
  | countyDesignation | user | agreement | owner
  deriving DecidableEq

def custodianBasis (ownership : HeritageOwnership)
    (identifiedUser lawfulAgreement : Bool) : CustodianBasis :=
  match ownership with
  | .unclear => .countyDesignation
  | .stateOwned => if identifiedUser then .user else .countyDesignation
  | .nonStateOwned => if lawfulAgreement then .agreement else .owner

theorem countyDesignation (ownership : HeritageOwnership)
    (identifiedUser lawfulAgreement : Bool) :
    custodianBasis ownership identifiedUser lawfulAgreement = .countyDesignation ↔
      ownership = .unclear ∨ (ownership = .stateOwned ∧ identifiedUser = false) := by
  cases ownership <;> cases identifiedUser <;> cases lawfulAgreement <;> simp [custodianBasis]

example : custodianBasis .stateOwned false false = .countyDesignation := by decide

example : custodianBasis .nonStateOwned true true ≠ .owner := by decide

/- 原文
第二十四条　因工程建设需要，经依法批准同意迁移或者拆除不可移动文物的，建设单位应当在所在地文物行政部门指导监督下做好测绘、摄像和文字记录等资料收集工作。
经依法批准同意迁移不可移动文物的，建设单位应当事先制定科学的迁移保护方案，落实移建地址和经费，移建工程与不可移动文物迁移同步进行，并由文物行政部门组织专家进行验收。
-/

/- 依法批准的工程迁移或拆除。经依法批准因工程建设迁移或拆除不可移动文物时，应在当地文物行政部门指导监督下收集测绘、摄像及文字记录。迁移另须事先制定保护方案、落实移建地址和经费、同步移建并经文物行政部门组织专家验收。 -/
inductive HeritageWork where
  | relocation | demolition

def surveyedRecordsComply (supervised surveyed filmed written : Bool) : Prop :=
  supervised = true ∧ surveyed = true ∧ filmed = true ∧ written = true

def relocationMeasuresComply (advancePlan site funding simultaneous expertAcceptance : Bool) : Prop :=
  advancePlan = true ∧ site = true ∧ funding = true ∧ simultaneous = true ∧
    expertAcceptance = true

def approvedWorkComplies (work : HeritageWork) (records measures : Prop) : Prop :=
  match work with
  | .relocation => records ∧ measures
  | .demolition => records

theorem approvedRelocationNeedsBoth (records measures : Prop) :
    approvedWorkComplies .relocation records measures ↔ records ∧ measures := Iff.rfl

example : approvedWorkComplies .relocation
    (surveyedRecordsComply true true true true)
    (relocationMeasuresComply true true true true true) := by
  unfold approvedWorkComplies surveyedRecordsComply relocationMeasuresComply
  decide

example : ¬ approvedWorkComplies .relocation
    (surveyedRecordsComply true true true true)
    (relocationMeasuresComply true true false true true) := by
  unfold approvedWorkComplies surveyedRecordsComply relocationMeasuresComply
  decide

end LocalLaw.«江苏省».«淮安市».«淮安市文物保护条例»


/- 《淮安市文物保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市文物保护条例».Extra21

/- 原文
第二十一条　在文物保护单位的建设控制地带内，禁止建设、经营危险化学品项目，禁止存储危险化学品以及进行其他可能影响文物保护单位安全、历史风貌及其环境的活动。
-/

/- 建设控制地带禁止活动。禁止所列危险化学品项目的建设经营和储存，及其他可能影响文物单位安全风貌环境的活动 -/
def heritageControlAreaProhibition (inConstructionControlZone hazardousChemicalProject hazardousChemicalStorage threatensHeritage : Bool) : Bool :=
  inConstructionControlZone && (hazardousChemicalProject || hazardousChemicalStorage || threatensHeritage)

theorem heritageControlAreaProhibitionBoundary :
    heritageControlAreaProhibition true true true true = true ∧ heritageControlAreaProhibition false true true true = false := by decide

example : heritageControlAreaProhibition true true true true = true := by decide
example : heritageControlAreaProhibition false true true true = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市文物保护条例».Extra21
