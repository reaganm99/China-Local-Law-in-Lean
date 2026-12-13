import Std

/- 《宁德市矛盾纠纷多元化解条例》
宁德市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市矛盾纠纷多元化解条例»

/- 原文
第十四条　涉及房屋征收、社会保障、治安管理、交通事故损害赔偿、医疗卫生、消费者权益等依法可以由行政机关调解的行政争议或者民事纠纷，当事人可以向有关行政机关提交行政调解申请。
行政机关裁决民事纠纷应当先行调解，达成调解协议的，由行政机关制作调解协议书；调解不成或者法定不适用调解的，行政机关应当及时作出裁决。
当事人对行政裁决不服的，属于人民法院受案范围的，可以依法提起民事诉讼，或者对行政裁决行为提起行政诉讼并依法申请人民法院一并解决相关民事纠纷。
-/

/- 行政调解申请与民事纠纷裁决程序。依法可由行政机关调解时当事人可申请。民事纠纷先行调解，达成协议则制作协议书，调解失败或法定不适用则及时裁决 -/
def mayApplyForAdministrativeMediation (legallyMediable : Bool) : Prop :=
  legallyMediable = true

inductive MediationStatus where
  | pending | agreement | unsuccessful | legallyInapplicable

inductive CivilDisputeStep where
  | mediateFirst | prepareAgreement | decidePromptly
  deriving DecidableEq

def civilDisputeStep : MediationStatus → CivilDisputeStep
  | .pending => .mediateFirst
  | .agreement => .prepareAgreement
  | .unsuccessful | .legallyInapplicable => .decidePromptly

def maySeekJudicialRelief (challengesDecision withinCourtJurisdiction : Bool) : Bool :=
  challengesDecision && withinCourtJurisdiction

theorem unsuccessfulMediationRequiresDecision :
    civilDisputeStep .unsuccessful = .decidePromptly := rfl

example : civilDisputeStep .agreement = .prepareAgreement := by decide
example : civilDisputeStep .pending ≠ .decidePromptly := by decide
example : maySeekJudicialRelief true false = false := by decide

end LocalLaw.«福建省».«宁德市».«宁德市矛盾纠纷多元化解条例»
