import Std

/- 《温州市企业商业秘密保护规定》
温州市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
-/

namespace LocalLaw.«浙江省».«温州市».«温州市企业商业秘密保护规定»

/- 原文
第六条　企业应当对本单位合法拥有的技术信息、经营信息等商业信息进行核查、识别，确定需要纳入商业秘密管理的商业信息范围，并可以根据需要采取文字、数据、符号、图形、图像、视频和音频等方式记录商业秘密。
-/

/- 核查识别及确定管理范围。以依法持有商业信息为前提，检查核查、识别、确定管理范围三项步骤 -/
def managementScopeComplete (verified identified scopeSet : Bool) : Bool :=
  verified && identified && scopeSet

theorem managementScopeRequiresThreeSteps (verified identified scopeSet : Bool) :
    managementScopeComplete verified identified scopeSet = true ↔
    verified = true ∧ identified = true ∧ scopeSet = true := by
  cases verified <;> cases identified <;> cases scopeSet <;> decide

example : managementScopeComplete true true true = true := by decide
example : managementScopeComplete true true false = false := by decide

/- 原文
第十条　企业向行政机关、依法具有管理公共事务职能的组织提供的资料、信息中涉及商业秘密的，应当予以显著标识或者书面说明，并可以提出明确的保密要求；商业秘密不属于必须提供内容的，企业有权不予提供，也可以采取隐藏或者删除涉密信息、对涉密信息进行模糊化处理等隐密措施。
行政机关、依法具有管理公共事务职能的组织应当对行政管理过程中获取的涉及企业商业秘密的资料、信息依法履行保密义务。
-/

/- 提供涉商业秘密资料时的标识或书面说明。适用第一款所列提供场景时，显著标识与书面说明为可选的两种方式 -/
def identificationRequirementMet (coveredDisclosure marked written : Bool) : Bool :=
  !coveredDisclosure || marked || written

theorem identificationAllowsEitherMethod (marked written : Bool) :
    identificationRequirementMet true marked written = true ↔
    marked = true ∨ written = true := by
  cases marked <;> cases written <;> decide

example : identificationRequirementMet true false true = true := by decide
example : identificationRequirementMet true false false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市企业商业秘密保护规定»


/- 《温州市企业商业秘密保护规定》
温州市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
-/

namespace LocalLaw.«浙江省».«温州市».«温州市企业商业秘密保护规定».Extra12

/- 原文
第十二条　市场监督管理部门会同经济和信息化、科技、公安、司法行政、商务、国际贸易促进、工商联等部门和单位统筹相关领域涉外专家、信息、沟通渠道等资源，向企业提供国际公约和境外法律咨询、政策指导、跟踪研判、风险预警、维权支持等服务，指导企业开展商业秘密境外保护，支持其维护合法权益。
-/

/- 境外保护支持服务。市场监管部门会同相关部门和单位统筹境外专家、信息与沟通资源，为企业提供相关法律政策咨询、跟踪研判、预警和维权支持等服务。 -/
def overseasTradeSecretProtectionServices (marketRegulationLeadsCoordination coordinatesWithRelevantBodies coordinatesForeignExperts coordinatesInformation coordinatesCommunicationChannels offersInternationalAndForeignLegalAdvice offersPolicyGuidance tracksAndAssesses warnsOfRisk supportsProtectionAndEnforcement : Bool) : Bool :=
  marketRegulationLeadsCoordination && coordinatesWithRelevantBodies && coordinatesForeignExperts && coordinatesInformation && coordinatesCommunicationChannels && offersInternationalAndForeignLegalAdvice && offersPolicyGuidance && tracksAndAssesses && warnsOfRisk && supportsProtectionAndEnforcement

theorem overseasTradeSecretProtectionServicesIff (marketRegulationLeadsCoordination coordinatesWithRelevantBodies coordinatesForeignExperts coordinatesInformation coordinatesCommunicationChannels offersInternationalAndForeignLegalAdvice offersPolicyGuidance tracksAndAssesses warnsOfRisk supportsProtectionAndEnforcement : Bool) :
    overseasTradeSecretProtectionServices marketRegulationLeadsCoordination coordinatesWithRelevantBodies coordinatesForeignExperts coordinatesInformation coordinatesCommunicationChannels offersInternationalAndForeignLegalAdvice offersPolicyGuidance tracksAndAssesses warnsOfRisk supportsProtectionAndEnforcement = true ↔ marketRegulationLeadsCoordination = true ∧ coordinatesWithRelevantBodies = true ∧ coordinatesForeignExperts = true ∧ coordinatesInformation = true ∧ coordinatesCommunicationChannels = true ∧ offersInternationalAndForeignLegalAdvice = true ∧ offersPolicyGuidance = true ∧ tracksAndAssesses = true ∧ warnsOfRisk = true ∧ supportsProtectionAndEnforcement = true := by
  simp [overseasTradeSecretProtectionServices, Bool.and_eq_true, and_assoc]

example : overseasTradeSecretProtectionServices true true true true true true true true true true = true := by decide
example : overseasTradeSecretProtectionServices false true true true true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true false true true true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true false true true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true false true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true false true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true false true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true false true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true true false true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true true true false true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true true true true false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市企业商业秘密保护规定».Extra12
