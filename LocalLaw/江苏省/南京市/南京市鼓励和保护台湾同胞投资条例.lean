import Std

/- 《南京市鼓励和保护台湾同胞投资条例》
南京市人民代表大会常务委员会 · 索引公布日 2010-11-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
-/

namespace LocalLaw.«江苏省».«南京市».«南京市鼓励和保护台湾同胞投资条例»

/- 原文
第十五条　对台湾同胞投资者投资1000万美元以上的基础设施建设或者生产性项目，有关部门应当在投资形式、控股比例、经营范围、产品内销比例方面适当放宽，并优先提供建设和生产经营所需的配套条件。
-/

/- 台湾同胞投资者投资的基础设施建设或生产性项目。项目属于基础设施建设或生产性项目且投资额达到一千万美元时，触发适当放宽和优先提供配套条件的要求。 -/
inductive InvestmentProject where
  | infrastructure | productive | other
  deriving DecidableEq

def enhancedInvestmentTreatmentTriggered (taiwanInvestor : Bool)
    (project : InvestmentProject) (amountUSD : Nat) : Bool :=
  taiwanInvestor && decide (project ≠ .other) && decide (10000000 ≤ amountUSD)

theorem infrastructureInvestmentAtThresholdQualifies :
    enhancedInvestmentTreatmentTriggered true .infrastructure 10000000 = true := by decide

example : enhancedInvestmentTreatmentTriggered true .productive 10000001 = true := by decide
example : enhancedInvestmentTreatmentTriggered true .productive 9999999 = false := by decide
example : enhancedInvestmentTreatmentTriggered true .other 10000000 = false := by decide

/- 原文
第三十三条　台湾同胞投资者、台湾同胞投资企业与其他单位或者个人之间发生的与投资有关的争议，当事人可以通过协商或者调解解决。
当事人不愿协商、调解的，或者经协商、调解不成的，可以依照合同的仲裁条　款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。
当事人未在合同中订立仲裁条　款，事后又未达成书面仲裁协议的，可以依法向人民法院提起诉讼。
-/

/- 台湾同胞投资者、台湾同胞投资企业与他方之间的投资争议。在条文所列投资争议中，当事人不愿协商、调解或协商、调解不成，可以凭合同仲裁条款或事后书面仲裁协议提交仲裁。合同无仲裁条款且事后未达成书面协议时，可以依法向人民法院起诉。 -/
inductive SettlementState where
  | unwilling | unsuccessful | other
  deriving DecidableEq

def investmentArbitrationAvailable (coveredDispute : Bool) (settlement : SettlementState)
    (contractClause laterWrittenAgreement : Bool) : Bool :=
  coveredDispute && decide (settlement ≠ .other) && (contractClause || laterWrittenAgreement)

def investmentCourtRouteWithoutAgreement (coveredDispute contractClause laterWrittenAgreement : Bool) :
    Bool :=
  coveredDispute && !contractClause && !laterWrittenAgreement

theorem laterWrittenAgreementExcludesNoAgreementCourtRoute (contractClause : Bool) :
    investmentCourtRouteWithoutAgreement true contractClause true = false := by
  cases contractClause <;> decide

example : investmentArbitrationAvailable true .unsuccessful false true = true := by decide
example : investmentArbitrationAvailable true .unwilling false false = false := by decide
example : investmentCourtRouteWithoutAgreement true false false = true := by decide

end LocalLaw.«江苏省».«南京市».«南京市鼓励和保护台湾同胞投资条例»
