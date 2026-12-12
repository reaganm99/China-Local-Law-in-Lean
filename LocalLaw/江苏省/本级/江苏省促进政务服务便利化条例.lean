import Std

/- 《江苏省促进政务服务便利化条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
-/

namespace LocalLaw.«江苏省».«本级».«江苏省促进政务服务便利化条例»

/- 原文
第十六条　行政机关办理政务服务事项，除法律、法规或者国务院决定另有规定外，不得要求申请人提供证明材料。
对可以通过一体化在线政务服务平台共享、核验的证照批文等材料和信息，不得要求申请人提供需要由行政机关或者相关组织出具的证明材料。
行政机关应当在办事指南中列示法律、法规或者国务院决定规定的证明材料，接受社会监督。
-/

/- 第一款、第二款。提出证明材料要求须有法定例外，在线可共享核验时另有限制 -/
def proofRequestPermitted (hasStatutoryException onlineShareableAndVerifiable
    issuedByAuthorityOrOrganization : Bool) : Bool :=
  hasStatutoryException && !(onlineShareableAndVerifiable && issuedByAuthorityOrOrganization)

theorem cannotRequestShareableProof (hasStatutoryException : Bool) :
    proofRequestPermitted hasStatutoryException true true = false := by
  cases hasStatutoryException <;> decide

example : proofRequestPermitted true false true = true := by decide
example : proofRequestPermitted false false true = false := by decide
example : proofRequestPermitted true true true = false := by decide

/- 原文
第十九条　申请材料齐全、符合法定形式，且政务服务事项依法不需要现场勘验、鉴定、技术审查、集体讨论、听证论证、考试等，行政机关能够当场作出决定的，应当当场作出书面决定。
-/

/- 当场书面决定的条件。要求申请材料齐全、符合法定形式，依法无额外审查等程序且能够当场决定 -/
def immediateWrittenDecisionRequired (materialsComplete legalForm
    additionalProcedureRequired canDecideOnSite : Bool) : Bool :=
  materialsComplete && legalForm && !additionalProcedureRequired && canDecideOnSite

theorem requiredProcedurePrecludesImmediateDuty (materialsComplete legalForm
    canDecideOnSite : Bool) :
    immediateWrittenDecisionRequired materialsComplete legalForm true canDecideOnSite = false := by
  cases materialsComplete <;> cases legalForm <;> cases canDecideOnSite <;> decide

example : immediateWrittenDecisionRequired true true false true = true := by decide
example : immediateWrittenDecisionRequired true false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省促进政务服务便利化条例»
