import Std

/- 《菏泽市餐厨废弃物管理条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市餐厨废弃物管理条例»

/- 原文
第二十一条　任何单位和个人都有权对违反餐厨废弃物管理规定的行为进行投诉举报，城市管理行政主管部门应当及时受理并依法查处。
-/

/- 餐厨废弃物管理违规投诉举报。对违反餐厨废弃物管理规定的行为，任何单位和个人可以投诉或举报。城市管理行政主管部门对这类投诉举报负有及时受理和依法查处的义务。 -/
inductive Article21Reporter where
  | unit
  | individual

inductive Article21Submission where
  | complaint
  | report

def article21MaySubmit (_reporter : Article21Reporter)
    (_submission : Article21Submission) (allegesViolation : Bool) : Prop :=
  allegesViolation = true

inductive Article21Duty where
  | timelyAcceptance
  | lawfulInvestigationAndHandling

def article21AuthorityOwes (_submission : Article21Submission)
    (allegesViolation : Bool) (duty : Article21Duty) : Prop :=
  match duty with
  | .timelyAcceptance | .lawfulInvestigationAndHandling => allegesViolation = true

theorem article21_violation_reports (reporter : Article21Reporter)
    (submission : Article21Submission) :
    article21MaySubmit reporter submission true ∧
      article21AuthorityOwes submission true .timelyAcceptance ∧
      article21AuthorityOwes submission true .lawfulInvestigationAndHandling :=
  ⟨rfl, rfl, rfl⟩

example : article21MaySubmit .individual .report true := rfl

example : ¬ article21AuthorityOwes .complaint false .timelyAcceptance := by
  unfold article21AuthorityOwes
  decide

end LocalLaw.«山东省».«菏泽市».«菏泽市餐厨废弃物管理条例»
