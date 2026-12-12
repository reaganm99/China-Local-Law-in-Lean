import Std

/- 《天津市网络安全和信息化条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-03-27，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
-/

namespace LocalLaw.«天津市».«天津市网络安全和信息化条例»

/- 原文
第二十四条　利用网络处理个人信息应当遵循合法、正当、必要和诚信原则，不得通过误导、欺诈、胁迫等方式处理个人信息。
处理个人信息应当具有明确、合理的目的，并应当与处理目的直接相关，采取对个人权益影响最小的方式。收集个人信息，应当限于实现处理目的的最小范围，不得过度收集个人信息。
除法律、行政法规另有规定外，处理个人信息应当取得个人同意。法律、行政法规规定处理个人信息应当取得个人单独同意或者书面同意的，从其规定。
-/

/- 利用网络处理个人信息的同意要求。分别建模一般同意、单独同意、书面同意及法律或行政法规另定免同意的情形。 -/
inductive ConsentRequirement where
  | ordinary
  | separate
  | written
  | exempt

def consentSatisfied (requirement : ConsentRequirement)
    (ordinary separate written : Bool) : Bool :=
  match requirement with
  | .ordinary => ordinary
  | .separate => separate
  | .written => written
  | .exempt => true

theorem writtenRequirementDependsOnWrittenConsent (ordinary separate written : Bool) :
    consentSatisfied .written ordinary separate written = written := by
  rfl

example : consentSatisfied .written false false true = true := by decide
example : consentSatisfied .written true true false = false := by decide
example : consentSatisfied .exempt false false false = true := by decide

/- 原文
第四十九条　本市建立网络安全和信息化专家咨询制度。网络安全和信息化的重大决策、规划编制、标准制定、重大项目建设，应当经过专家论证或者听取专家咨询意见。
-/

/- 网络安全和信息化专家咨询程序。对重大决策、规划编制、标准制定或重大项目建设，可以通过专家论证或听取专家咨询意见满足本条程序。 -/
def expertProcedureSatisfied (majorDecision planning standards majorProject reviewed consulted : Bool) : Bool :=
  !(majorDecision || planning || standards || majorProject) || reviewed || consulted

theorem consultationSufficesWithoutExpertReview
    (majorDecision standards majorProject consulted : Bool) :
    expertProcedureSatisfied majorDecision true standards majorProject false consulted = consulted := by
  cases majorDecision <;> rfl

example : expertProcedureSatisfied false false true false false true = true := by decide
example : expertProcedureSatisfied false false true false false false = false := by decide

end LocalLaw.«天津市».«天津市网络安全和信息化条例»
