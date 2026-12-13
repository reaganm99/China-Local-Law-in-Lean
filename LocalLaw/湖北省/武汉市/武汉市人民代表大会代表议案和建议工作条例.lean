import Std

/- 《武汉市人民代表大会代表议案和建议工作条例》
武汉市人民代表大会 · 索引公布日 2004-04-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市人民代表大会代表议案和建议工作条例»

/- 原文
第十七条　代表对涉及本人及亲属的诉讼案件的问题或者本人作为一方当事人的法定代表人、代理人、辩护人的诉讼案件的问题，不宜以建议的方式提出。
-/

/- 利益相关案件不宜用代表建议提出。涉及本人亲属的诉讼或本人任一方的法定代表人代理人辩护人的案件不宜作为建议 -/
def personalCaseProposalInappropriate (deputyProposal litigationCase deputyOrRelativeInvolved deputyRepresentsParty deputyAgentOrDefender : Bool) : Bool :=
  deputyProposal && litigationCase && (deputyOrRelativeInvolved || deputyRepresentsParty || deputyAgentOrDefender)

theorem personalCaseProposalInappropriateBoundary :
    personalCaseProposalInappropriate true true true true true = true ∧ personalCaseProposalInappropriate true false true true true = false := by decide

example : personalCaseProposalInappropriate true true true true true = true := by decide
example : personalCaseProposalInappropriate true false true true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市人民代表大会代表议案和建议工作条例»
