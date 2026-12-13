import Std

/- 《济宁市优化营商环境条例》
济宁市人民代表大会常务委员会 · 索引公布日 2023-01-10，施行日 2023-04-01
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市优化营商环境条例»

/- 原文
第十四条　市、县（市、区）人民政府及其有关部门应当推进"证照分离"改革，持续精简涉企经营许可事项，依法采取直接取消审批、审批改为备案、实行告知承诺、优化审批服务等方式，对所有涉企经营许可事项进行分类管理，推行证照联办，为企业取得营业执照后开展相关经营活动提供便利。
-/

/- 市县两级政府及有关部门对涉企经营许可的分类管理。以四种列明方式检验涉企经营许可的分类，证照联办为独立要求 -/
inductive LicenseTreatment where
  | cancelApproval | replaceWithFiling | notificationCommitment | improveApprovalService | other
  deriving DecidableEq

def listedLicenseTreatment (businessPermit : Bool) (treatment : LicenseTreatment) : Bool :=
  businessPermit && decide (treatment ≠ .other)

def classificationAndJointProcessing (allPermitsClassified jointProcessingPromoted : Bool) : Bool :=
  allPermitsClassified && jointProcessingPromoted

theorem filingIsListed : listedLicenseTreatment true .replaceWithFiling = true := by decide

example : classificationAndJointProcessing true true = true := by decide
example : classificationAndJointProcessing true false = false := by decide
example : listedLicenseTreatment true .other = false := by decide

/- 原文
第四十条　市、县（市、区）人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，创新监管理念，分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。
-/

/- 市县两级政府及有关部门对新技术等的监管。结合分类规则和标准、发展空间及质量要求检验程序，并排除简单化禁止和不予监管 -/
def qualifiedNewSectorOversight (categorizedRules allowDevelopment ensureQualityAndSafety
    simpleBan noOversight : Bool) : Bool :=
  categorizedRules && allowDevelopment && ensureQualityAndSafety && !simpleBan && !noOversight

theorem simpleBanFails : qualifiedNewSectorOversight true true true true false = false := by decide

example : qualifiedNewSectorOversight true true true false false = true := by decide
example : qualifiedNewSectorOversight true true true false true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市优化营商环境条例»
