import Std

/- 《大连市经营主体服务条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市经营主体服务条例»

/- 原文
第二十四条　市公共资源交易主管部门应当优化公共资源交易服务流程，并按照国家有关规定公开公共资源交易信息，但是涉及国家秘密、商业秘密、个人隐私以及其他依法应当保密的信息除外，推进公共资源交易全程电子化，提高公共资源交易的透明度，促进经营主体公平竞争。
-/

/- 公共资源交易信息公开义务及保密例外。按照国家有关规定公开公共资源交易信息，依法应当保密的信息除外 -/
def TransactionDisclosureRequired (transactionInformation confidential : Prop) : Prop :=
  transactionInformation ∧ ¬ confidential

theorem confidentialInformationExcluded (transactionInformation confidential : Prop)
    (mustKeepConfidential : confidential) :
    ¬ TransactionDisclosureRequired transactionInformation confidential :=
  fun h => h.2 mustKeepConfidential

example : TransactionDisclosureRequired True False := ⟨trivial, id⟩
example : ¬ TransactionDisclosureRequired True True :=
  confidentialInformationExcluded True True trivial

/- 原文
第二十八条　涉及经营主体的政策措施需要调整的，应当结合实际，确定是否为经营主体留出必要的适应调整期，但是涉及国家安全、重大公共利益的需要，或者公布后不立即施行将有碍法律、法规、规章和国家政策执行的除外。
市、区（市）县人民政府及其有关部门应当定期评估涉及经营主体的政策措施的执行情况和实施效果，并根据评估结果及时对违反市场规律、严重侵害经营主体合法权益的政策措施予以修改、废止。
-/

/- 第一款确定是否留出调整期的义务及例外。涉及经营主体的政策需调整时，除列举的例外外，应结合实际确定是否留出调整期 -/
def AdjustmentPeriodDecisionRequired
    (needsAdjustment nationalSecurity majorPublicInterest delayedImplementationObstructs : Prop) :
    Prop :=
  needsAdjustment ∧ ¬ (nationalSecurity ∨ majorPublicInterest ∨ delayedImplementationObstructs)

theorem implementationException (needsAdjustment security publicInterest obstruction : Prop)
    (blocked : obstruction) :
    ¬ AdjustmentPeriodDecisionRequired needsAdjustment security publicInterest obstruction :=
  fun h => h.2 (Or.inr (Or.inr blocked))

example : AdjustmentPeriodDecisionRequired True False False False :=
  ⟨trivial, fun h => h.elim id (fun tail => tail.elim id id)⟩
example : ¬ AdjustmentPeriodDecisionRequired True False False True :=
  implementationException True False False True trivial

end LocalLaw.«辽宁省».«大连市».«大连市经营主体服务条例»
