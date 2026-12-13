import Std

/- 《广州市科技创新条例》
广州市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
-/

namespace LocalLaw.«广东省».«广州市».«广州市科技创新条例»

/- 原文
第十九条　坚持围绕产业链的核心环节和城市建设服务的重大问题，支持人工智能、集成电路、智能网联汽车、生物医药、脑科学与类脑研究、新能源、新材料等关键领域核心技术开发，积极参与国家战略性科学计划和科学工程，加强科学探索和技术攻关，突出关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新，形成持续创新的系统能力。
-/

/- 创新扶持原则。围绕产业链关键环节及城市建设重大问题，支持所列关键领域，参与国家战略计划工程，突出共性、前沿、工程和颠覆性创新并构建持续创新能力。 -/
def municipalInnovationSupport (focusesOnIndustryAndCityPriorities supportsKeyFields participatesInNationalPlansAndProjects strengthensResearch promotesKeySharedTechnology promotesFrontierTechnology promotesEngineering promotesDisruptiveInnovation buildsSustainedCapacity : Bool) : Bool :=
  focusesOnIndustryAndCityPriorities && supportsKeyFields && participatesInNationalPlansAndProjects && strengthensResearch && promotesKeySharedTechnology && promotesFrontierTechnology && promotesEngineering && promotesDisruptiveInnovation && buildsSustainedCapacity

theorem municipalInnovationSupportIff (focusesOnIndustryAndCityPriorities supportsKeyFields participatesInNationalPlansAndProjects strengthensResearch promotesKeySharedTechnology promotesFrontierTechnology promotesEngineering promotesDisruptiveInnovation buildsSustainedCapacity : Bool) :
    municipalInnovationSupport focusesOnIndustryAndCityPriorities supportsKeyFields participatesInNationalPlansAndProjects strengthensResearch promotesKeySharedTechnology promotesFrontierTechnology promotesEngineering promotesDisruptiveInnovation buildsSustainedCapacity = true ↔ focusesOnIndustryAndCityPriorities = true ∧ supportsKeyFields = true ∧ participatesInNationalPlansAndProjects = true ∧ strengthensResearch = true ∧ promotesKeySharedTechnology = true ∧ promotesFrontierTechnology = true ∧ promotesEngineering = true ∧ promotesDisruptiveInnovation = true ∧ buildsSustainedCapacity = true := by
  simp [municipalInnovationSupport, Bool.and_eq_true, and_assoc]

example : municipalInnovationSupport true true true true true true true true true = true := by decide
example : municipalInnovationSupport false true true true true true true true true = false := by decide
example : municipalInnovationSupport true false true true true true true true true = false := by decide
example : municipalInnovationSupport true true false true true true true true true = false := by decide
example : municipalInnovationSupport true true true false true true true true true = false := by decide
example : municipalInnovationSupport true true true true false true true true true = false := by decide
example : municipalInnovationSupport true true true true true false true true true = false := by decide
example : municipalInnovationSupport true true true true true true false true true = false := by decide
example : municipalInnovationSupport true true true true true true true false true = false := by decide
example : municipalInnovationSupport true true true true true true true true false = false := by decide

/- 原文
第五十二条　高等学校、科研机构等事业单位职务科技成果转化所得收益用于在编在职人员的奖励部分，纳入事业单位绩效工资管理并进行绩效工资总量申报核定，但不纳入单位绩效工资总量基数调控。
国有企业对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出，计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。
-/

/- 转化奖励的工资核算。事业单位编内在职人员相应奖励纳入绩效及申报核定而不进基数；国企重要贡献者相关支出计入当年度工资总额，但不受总额限制且不计入基数。 -/
inductive ResearchEmployer where
  | publicInstitution | stateEnterprise | other
structure RewardAccounting where
  performancePay : Bool
  performanceDeclaration : Bool
  currentPayroll : Bool
  limitedByCurrentPayroll : Bool
  contributesToPayrollBase : Bool
  deriving DecidableEq
def researchRewardAccounting (unit : ResearchEmployer) (qualifying : Bool) : Option RewardAccounting :=
  if qualifying then
    match unit with
    | .publicInstitution => some ⟨true, true, false, false, false⟩
    | .stateEnterprise => some ⟨false, false, true, false, false⟩
    | .other => none
  else none
theorem stateEnterpriseRewardAccounting :
    researchRewardAccounting .stateEnterprise true = some ⟨false, false, true, false, false⟩ := by rfl
example : researchRewardAccounting .publicInstitution true = some ⟨true, true, false, false, false⟩ := by decide
example : researchRewardAccounting .stateEnterprise false = none := by decide

/- 原文
第九十四条　本条例有关高等学校、科研机构的规定，适用于医疗卫生和文化机构。
-/

/- 条款适用主体扩展。关于高校和科研机构的有关规定亦适用于医疗卫生和文化机构。 -/
inductive InstitutionKind where
  | educationOrResearch | healthCare | culture | other
  deriving DecidableEq
def researchInstitutionRulesApply (kind : InstitutionKind) : Bool := kind != .other
theorem researchRulesExpandedInstitutions :
    researchInstitutionRulesApply .healthCare = true ∧ researchInstitutionRulesApply .culture = true := by decide
example : researchInstitutionRulesApply .culture = true := by decide
example : researchInstitutionRulesApply .other = false := by decide

end LocalLaw.«广东省».«广州市».«广州市科技创新条例»
