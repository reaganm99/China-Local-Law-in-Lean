import Std

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2015-05-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农村集体经济承包合同管理条例»

/- 原文
第六条　具有生产经营能力的农村集体经济组织的成员或者村民承包经营本集体经济组织或者村民委员会发包项目的是承包方。本集体经济组织或者村民委员会以外的单位和个人，持有合法证明，由有担保能力的第三者担保或者有相应财产抵押，经发包方同意，也可以成为承包方。
在同等条件下，本集体经济组织成员或者本村村民有优先承包权。
-/

/- 外部单位和个人承包。合法证明、担保或抵押及发包方同意 -/
def outsideContractorEligible (proof guarantee mortgage consent : Bool) : Bool :=
  proof && (guarantee || mortgage) && consent

theorem outsideContractorConditions (proof guarantee mortgage consent : Bool) :
    outsideContractorEligible proof guarantee mortgage consent = true ↔
      proof = true ∧ (guarantee = true ∨ mortgage = true) ∧ consent = true := by
  cases proof <;> cases guarantee <;> cases mortgage <;> cases consent <;> decide

example : outsideContractorEligible true false true true = true := by decide
example : outsideContractorEligible true true false false = false := by decide

/- 原文
第十三条　当事人要求变更或者解除承包合同时，应当由双方协商达成书面协议，经合同管理机关审核同意。经过鉴证或者公证的承包合同变更或者解除还应向原鉴证或者公证机关备案。
-/

/- 申请变更或解除承包合同。双方达成书面协议并经管理机关审核同意，曾鉴证或公证的还须向原机关备案 -/
def changeProcedureComplete (writtenAgreement managementApproval previouslyCertifiedOrNotarized filedWithOriginalAuthority : Bool) : Bool :=
  writtenAgreement && managementApproval && (!previouslyCertifiedOrNotarized || filedWithOriginalAuthority)

theorem recordedContractNeedsFiling (agreement approval : Bool) :
    changeProcedureComplete agreement approval true false = false := by
  cases agreement <;> cases approval <;> decide

example : changeProcedureComplete true true false false = true := by decide
example : changeProcedureComplete true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农村集体经济承包合同管理条例»
