import Std

/- 《唐山市物业管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市物业管理条例»

/- 原文
第五十一条　倡导物业服务合同双方当事人实行“点单式”服务，协商约定差异化物业服务事项及收费标准，满足业主多样化的需求，提高物业服务的针对性和有效性。
业主和物业服务人在签订物业服务合同时，对空置房收费有约定的从其约定；未约定的，按照公平原则，经业主与物业服务人协商一致，可以适当降低空置房业主的物业服务费。
-/

/- 空置房物业服务收费。有约定的从其约定；未约定时，符合公平原则且协商一致方可适当降低 -/
inductive VacancyFeeTreatment where
  | followAgreement
  | reductionPermitted
  | noReductionUnderThisRule
  deriving DecidableEq

def vacancyFeeTreatment (hasAgreement fair mutualConsent : Bool) : VacancyFeeTreatment :=
  if hasAgreement then .followAgreement
  else if fair && mutualConsent then .reductionPermitted
  else .noReductionUnderThisRule

theorem agreedFeeTakesPriority (fair mutualConsent : Bool) :
    vacancyFeeTreatment true fair mutualConsent = .followAgreement := by rfl

example : vacancyFeeTreatment false true true = .reductionPermitted := by decide
example : vacancyFeeTreatment false true false = .noReductionUnderThisRule := by decide
example : vacancyFeeTreatment false false true = .noReductionUnderThisRule := by decide

/- 原文
第六十条　发生下列情形的，物业服务人应当退出物业管理区域，并按照第五十八条规定履行交接义务：
（一）经人民法院判决或者仲裁机构裁决物业服务人应当退出的；
（二）物业服务人营业执照被依法吊销的；
（三）依法不得继续从事物业服务活动的其他情形。
-/

/- 物业服务人的退出与交接。法院判决或仲裁裁决应当退出、依法吊销营业执照、其他依法不得继续从事服务的任一情形触发退出和交接 -/
def exitAndHandoverRequired (courtOrdersExit arbitrationOrdersExit
    licenseLawfullyRevoked otherwiseLegallyBarred : Bool) : Bool :=
  courtOrdersExit || arbitrationOrdersExit || licenseLawfullyRevoked || otherwiseLegallyBarred

theorem licenseRevocationRequiresExitAndHandover :
    exitAndHandoverRequired false false true false = true := by decide

example : exitAndHandoverRequired false true false false = true := by decide
example : exitAndHandoverRequired false false false true = true := by decide
example : exitAndHandoverRequired false false false false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市物业管理条例»
