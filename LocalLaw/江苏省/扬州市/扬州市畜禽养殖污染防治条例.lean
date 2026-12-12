import Std

/- 《扬州市畜禽养殖污染防治条例》
扬州市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市畜禽养殖污染防治条例»

/- 原文
第八条　任何单位和个人对违反畜禽养殖污染防治规定、污染和破坏环境的行为有权举报，生态环境等有关部门接到举报后应当及时调查处理。
-/

/- 违反污染防治规定、污染和破坏环境行为的举报。单位或个人均享有举报权；有关部门收到该类举报后应当及时调查处理。 -/
inductive Reporter where
  | organization
  | individual

def mayReport (reporter : Reporter) (coveredConduct : Bool) : Bool :=
  match reporter with
  | .organization | .individual => coveredConduct

def handlingComplete (investigated handled timely : Bool) : Bool :=
  investigated && handled && timely

def timelyInvestigationAndHandlingRequired (coveredConduct received : Bool) : Bool :=
  coveredConduct && received

theorem equalReportingRights (reporter : Reporter) (coveredConduct received : Bool) :
    mayReport reporter coveredConduct = mayReport .individual coveredConduct ∧
    (timelyInvestigationAndHandlingRequired coveredConduct received = true ↔
      mayReport reporter coveredConduct = true ∧ received = true) := by
  cases reporter <;> cases coveredConduct <;> cases received <;> decide

theorem handlingRequiresBothSteps (investigated handled timely : Bool) :
    handlingComplete investigated handled timely = true ↔
    investigated = true ∧ handled = true ∧ timely = true := by
  simp [handlingComplete, and_assoc]

example : handlingComplete true true true = true := by decide
example : handlingComplete true false true = false := by decide
example : handlingComplete true true false = false := by decide
example : timelyInvestigationAndHandlingRequired true true = true := by decide
example : timelyInvestigationAndHandlingRequired true false = false := by decide

/- 原文
第十四条　畜禽养殖禁止区域内，禁止建设畜禽养殖场（小区）、新增畜禽养殖户；已有的畜禽养殖场（小区）、畜禽养殖户，由县（市、区）人民政府以及功能区管委会制定计划依法关闭或者搬迁，并依法补偿其经济损失。
-/

/- 禁养区域内既有养殖场（小区）及养殖户的行政处置。对禁养区域内的既有养殖场（小区）和养殖户，县（市、区）政府以及功能区管委会制定计划依法关闭或搬迁，并依法补偿经济损失。 -/
def needsClosureOrRelocationPlan (inProhibitedZone existingOperation : Bool) : Bool :=
  inProhibitedZone && existingOperation

def economicLossCompensationRequired
    (inProhibitedZone existingOperation economicLoss : Bool) : Bool :=
  needsClosureOrRelocationPlan inProhibitedZone existingOperation && economicLoss

theorem existingOperationDisposition (inProhibitedZone existingOperation economicLoss : Bool) :
    economicLossCompensationRequired inProhibitedZone existingOperation economicLoss = true ↔
      inProhibitedZone = true ∧ existingOperation = true ∧ economicLoss = true := by
  cases inProhibitedZone <;> cases existingOperation <;> cases economicLoss <;> decide

example : economicLossCompensationRequired true true true = true := by decide
example : economicLossCompensationRequired true false true = false := by decide
example : economicLossCompensationRequired true true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市畜禽养殖污染防治条例»
