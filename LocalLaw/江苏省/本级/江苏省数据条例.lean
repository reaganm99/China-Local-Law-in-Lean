import Std

/- 《江苏省数据条例》
江苏省人民代表大会 · 索引公布日 2025-01-22，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
-/

namespace LocalLaw.«江苏省».«本级».«江苏省数据条例»

/- 原文
第十四条　省数据主管部门按照国家规定统筹建设全省数据产权登记体系，推进数据产权登记工作，负责数据产权登记管理。
鼓励个人、组织在依法设立的登记机构对数据的持有、使用、经营等权益进行登记。经登记机构审查后取得的数据权益登记凭证，可以作为开展或者参与数据流通交易、数据资产会计处理、数据企业认定、融资担保等活动的证明。法律、行政法规和国家另有规定的，从其规定。
数据主管部门应当对本行政区域内数据权益登记活动进行指导和监督。
-/

/- 第二款。登记机构审查后取得的登记凭证可以用于列举的证明活动，另有规定的从其规定。 -/
inductive RegistrationProofUse where
  | transaction | accounting | enterpriseRecognition | financingGuarantee | other
  deriving DecidableEq

def defaultProofUse (certificateAfterReview otherRules : Bool)
    (purpose : RegistrationProofUse) : Bool :=
  certificateAfterReview && !otherRules && decide (purpose ≠ .other)

theorem otherRulesDisplaceDefaultProofRule (reviewed : Bool) (purpose : RegistrationProofUse) :
    defaultProofUse reviewed true purpose = false := by
  cases reviewed <;> rfl

example : defaultProofUse true false .financingGuarantee = true := by decide
example : defaultProofUse true false .other = false := by decide

/- 原文
第十七条　网络平台服务提供者不得利用网络数据、算法以及平台规则等从事下列活动：
（一）通过误导、欺诈、胁迫等方式处理用户在平台上产生的网络数据；
（二）无正当理由限制用户访问、使用其自身在平台上产生的网络数据；
（三）对用户实施不合理的差别待遇，损害用户合法权益；
（四）法律、行政法规禁止的其他活动。
-/

/- 第三项。平台服务提供者不得利用网络数据、算法以及平台规则等对用户实施不合理差别待遇并损害其合法权益。 -/
def prohibitedDifferentialTreatment (unreasonable harmsLawfulRights : Bool) : Bool :=
  unreasonable && harmsLawfulRights

theorem differentialTreatmentRequiresHarm (unreasonable : Bool) :
    prohibitedDifferentialTreatment unreasonable false = false := by
  cases unreasonable <;> rfl

example : prohibitedDifferentialTreatment true true = true := by decide
example : prohibitedDifferentialTreatment false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省数据条例»
