import Std

/- 《辽宁省老年人权益保障条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省老年人权益保障条例»

/- 原文
第十九条　省、市、县人民政府应当健全和完善社会救助制度，依法对老年人给予基本生活、医疗、居住或者其他救助。
-/

/- 全条。省、市、县人民政府负有健全完善社会救助制度和依法对老年人给予基本生活、医疗、居住或其他救助的职责。 -/
inductive AssistanceGovernment where
  | province | municipality | county
  deriving DecidableEq

inductive AssistanceCategory where
  | basicLiving | medical | housing | other
  deriving DecidableEq

inductive AssistanceResponsibility where
  | improveSystem
  | provideAccordingToLaw (category : AssistanceCategory)
  deriving DecidableEq

def assistanceResponsibilities (_ : AssistanceGovernment) : List AssistanceResponsibility :=
  [.improveSystem, .provideAccordingToLaw .basicLiving, .provideAccordingToLaw .medical,
    .provideAccordingToLaw .housing, .provideAccordingToLaw .other]

theorem socialAssistanceResponsibilities (government : AssistanceGovernment) :
    .improveSystem ∈ assistanceResponsibilities government ∧
      ∀ category, .provideAccordingToLaw category ∈ assistanceResponsibilities government := by
  constructor
  · simp [assistanceResponsibilities]
  · intro category
    cases category <;> simp [assistanceResponsibilities]

example : .improveSystem ∈ assistanceResponsibilities .county := by decide
example : .provideAccordingToLaw .housing ∈ assistanceResponsibilities .province := by decide

/- 原文
第五十二条　违反本条例规定，不履行优待老年人义务的，由市、县教育、科技、民政、交通运输、文化和旅游、卫生健康、医疗保障、体育等部门按照各自职责责令改正。
-/

/- 全条。不履行本条例规定的优待老年人义务的，由市、县有关部门按照各自职责责令改正。 -/
inductive CorrectionLevel where
  | municipality | county
  deriving DecidableEq

inductive CorrectionDepartment where
  | education | scienceAndTechnology | civilAffairs | transport | cultureAndTourism
  | health | medicalSecurity | sports | other
  deriving DecidableEq

structure PreferentialTreatmentCase where
  violatedStatutoryDuty : Prop
  withinRemit : CorrectionLevel → CorrectionDepartment → Prop

def mustOrderCorrection (matter : PreferentialTreatmentCase)
    (level : CorrectionLevel) (department : CorrectionDepartment) : Prop :=
  matter.violatedStatutoryDuty ∧ matter.withinRemit level department

theorem correctionRequiresViolationAndRemit (matter : PreferentialTreatmentCase)
    (level : CorrectionLevel) (department : CorrectionDepartment) :
    mustOrderCorrection matter level department ↔
      matter.violatedStatutoryDuty ∧ matter.withinRemit level department := Iff.rfl

example (matter : PreferentialTreatmentCase) (violation : matter.violatedStatutoryDuty)
    (remit : matter.withinRemit .municipality .transport) :
    mustOrderCorrection matter .municipality .transport := ⟨violation, remit⟩

example (matter : PreferentialTreatmentCase)
    (outsideRemit : ¬ matter.withinRemit .county .education) :
    ¬ mustOrderCorrection matter .county .education :=
  fun duty => outsideRemit duty.2

end LocalLaw.«辽宁省».«本级».«辽宁省老年人权益保障条例»
