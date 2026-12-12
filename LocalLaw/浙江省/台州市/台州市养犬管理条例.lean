import Std

/- 《台州市养犬管理条例》
台州市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
-/

namespace LocalLaw.«浙江省».«台州市».«台州市养犬管理条例»

/- 原文
第十一条　鼓励相关行业协会、动物保护组织等社会团体参与文明养犬宣传、监督管理等活动。
任何单位和个人有权对不文明养犬行为进行劝阻和投诉举报，接受投诉举报的部门应当及时予以处理。
-/

/- 第二款接受投诉举报后的处理。就不文明养犬行为，单位或个人可劝阻、投诉举报。部门收到本款所指投诉举报即须及时处理，投诉内容是否已查实另核。 -/
inductive Complainant where
  | organization | individual

inductive Contact where
  | dissuasion | report

def availableSteps : Complainant → List Contact
  | .organization | .individual => [.dissuasion, .report]

def departmentMustHandlePromptly (step : Contact) (inScope received : Bool) : Bool :=
  match step with
  | .dissuasion => false
  | .report => inScope && received

theorem receivedUncivilDogConductReportRequiresAction (reporter : Complainant) :
    .report ∈ availableSteps reporter ∧
    departmentMustHandlePromptly .report true true = true ∧
    departmentMustHandlePromptly .dissuasion true true = false := by
  cases reporter <;> simp [availableSteps, departmentMustHandlePromptly]

example : departmentMustHandlePromptly .report true true = true := rfl
example : departmentMustHandlePromptly .report true false = false := rfl
example : departmentMustHandlePromptly .report false true = false := rfl
example : departmentMustHandlePromptly .dissuasion true true = false := rfl

/- 原文
第十五条　禁止在重点管理区内饲养、繁殖、经营烈性犬和大型犬，因导盲、导听、扶助等助残需要饲养大型服务犬的除外。
禁养犬标准和名录由市公安机关会同农业农村部门确定，并向社会公布。
-/

/- 第一款重点管理区禁养及例外。重点管理区禁止饲养、繁殖、经营烈性犬和大型犬，因助残需要饲养大型服务犬除外 -/
inductive RegulatedDog where
  | ordinary | fierce | large | largeService

inductive DogActivity where
  | keeping | breeding | business

def article15Prohibits (inKeyArea disabilityAssistanceNeeded : Bool)
    (dog : RegulatedDog) (activity : DogActivity) : Bool :=
  inKeyArea && (match dog, activity with
  | .ordinary, _ => false
  | .largeService, .keeping => !disabilityAssistanceNeeded
  | _, _ => true)

theorem largeAssistanceDogExceptionLimitedToKeeping :
    article15Prohibits true true .largeService .keeping = false ∧
    article15Prohibits true true .largeService .breeding = true ∧
    article15Prohibits true true .largeService .business = true :=
  ⟨rfl, rfl, rfl⟩

example : article15Prohibits true false .largeService .keeping = true := rfl
example : article15Prohibits false false .fierce .breeding = false := rfl

end LocalLaw.«浙江省».«台州市».«台州市养犬管理条例»
