import Std

/- 《上海市知识产权保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-12-30，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
-/

namespace LocalLaw.«上海市».«上海市知识产权保护条例»

/- 原文
第三十八条　本市推动建立知识产权合规性承诺制度。参加政府采购和招标投标、政府资金扶持、参评奖项等活动的，应当向有关主管部门提交不存在侵犯他人知识产权的书面承诺，并在签订协议时约定违背承诺的责任。
鼓励自然人、法人和非法人组织在合同中约定知识产权合规性承诺的内容以及相应的违约责任。
-/

/- 所列活动的知识产权书面承诺及协议约定。参加政府采购和招标投标、政府资金扶持、参评奖项活动，应向主管部门提交不存在侵权的书面承诺；签订协议时还应约定违背承诺的责任。 -/
def meetsListedActivityCommitment
    (writtenPromiseSubmitted agreementSigned liabilitySpecified : Bool) : Bool :=
  writtenPromiseSubmitted && (!agreementSigned || liabilitySpecified)

theorem submittedPromiseLeavesAgreementCondition (liabilitySpecified : Bool) :
    meetsListedActivityCommitment true false liabilitySpecified = true ∧
    meetsListedActivityCommitment true true liabilitySpecified = liabilitySpecified := by
  simp [meetsListedActivityCommitment]

example : meetsListedActivityCommitment true true true = true := by decide
example : meetsListedActivityCommitment true true false = false := by decide
example : meetsListedActivityCommitment false false false = false := by decide

end LocalLaw.«上海市».«上海市知识产权保护条例»
