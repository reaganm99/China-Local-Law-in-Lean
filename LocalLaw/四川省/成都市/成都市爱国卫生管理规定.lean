import Std

/- 《成都市爱国卫生管理规定》
成都市人民代表大会常务委员会 · 施行日 2015-12-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
-/

namespace LocalLaw.«四川省».«成都市».«成都市爱国卫生管理规定»

/- 原文
第一条　为了加强爱国卫生工作，预防和减少疾病，保障公民身体健康，创造和保持整洁、优美、文明的城乡人居环境，促进经济社会可持续发展，根据国务院《公共场所卫生管理条例》等法律、法规，结合成都市实际，制定本规定。
-/

/- 人居环境目的。创造和保持整洁、优美、文明的人居环境属于立法目标 -/
def livingEnvironmentPurpose (clean pleasant civilized : Bool) : Bool :=
  clean && pleasant && civilized

theorem livingEnvironmentPurposeOfAllConditions (clean pleasant civilized : Bool) :
    livingEnvironmentPurpose clean pleasant civilized = true ↔ clean = true ∧ pleasant = true ∧ civilized = true := by
  cases clean <;> cases pleasant <;> cases civilized <;> decide

example : livingEnvironmentPurpose true true true = true := rfl
example : livingEnvironmentPurpose true true false = false := rfl

/- 原文
第四条　爱国卫生工作实行政府组织、部门协作、全民参与、属地管理、科学治理、社会监督的原则。
-/

/- 工作原则。爱国卫生工作的六项原则包括政府组织、部门协作、全民参与、属地管理、科学治理及社会监督 -/
def followsSanitationPrinciples (governmentOrganization departmentalCooperation universalParticipation territorialManagement scientificGovernance publicOversight : Bool) : Bool :=
  governmentOrganization && departmentalCooperation && universalParticipation && territorialManagement && scientificGovernance && publicOversight

theorem followsSanitationPrinciplesOfAllConditions (governmentOrganization departmentalCooperation universalParticipation territorialManagement scientificGovernance publicOversight : Bool) :
    followsSanitationPrinciples governmentOrganization departmentalCooperation universalParticipation territorialManagement scientificGovernance publicOversight = true ↔ governmentOrganization = true ∧ departmentalCooperation = true ∧ universalParticipation = true ∧ territorialManagement = true ∧ scientificGovernance = true ∧ publicOversight = true := by
  cases governmentOrganization <;> cases departmentalCooperation <;> cases universalParticipation <;> cases territorialManagement <;> cases scientificGovernance <;> cases publicOversight <;> decide

example : followsSanitationPrinciples true true true true true true = true := rfl
example : followsSanitationPrinciples true true true true true false = false := rfl

/- 原文
第十四条　病媒生物消杀药物的生产、经营、储存、使用，应当符合农药管理、危险化学品安全管理等有关规定。
-/

/- 两类管理规定的符合性。只核对条内列举的两个管理领域。以该事项适用本条为前提，农药管理和危险化学品安全管理方面各自适用的规定均须满足。其他有关规定及实体合规判断另核。 -/
def listedRegimesSatisfied (pesticideLaw chemicalSafetyLaw : Bool) : Bool :=
  pesticideLaw && chemicalSafetyLaw

theorem listedRegimesBoth (p c : Bool) :
    listedRegimesSatisfied p c = true ↔ p = true ∧ c = true := by
  cases p <;> cases c <;> decide

example : listedRegimesSatisfied true true = true := rfl
example : listedRegimesSatisfied true false = false := rfl
example : listedRegimesSatisfied false true = false := rfl

end LocalLaw.«四川省».«成都市».«成都市爱国卫生管理规定»
