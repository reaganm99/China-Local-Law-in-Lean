import Std

/- 《广西壮族自治区体育场地管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-03-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区体育场地管理条例»

/- 原文
第十三条　未经体育行政主管部门或者体育场地的所属部门同意和土地管理部门、城市规划部门批准，任何单位和个人不得擅自改变体育场地的使用性质。
-/

/- 体育场地使用性质变更。须取得两类同意之一及两个部门批准 -/
def changeApprovals (sportsConsent ownerDepartmentConsent landApproval planningApproval : Bool) : Bool :=
  (sportsConsent || ownerDepartmentConsent) && landApproval && planningApproval

theorem change_requires_consent_and_approvals
    (sportsConsent ownerDepartmentConsent landApproval planningApproval : Bool) :
    changeApprovals sportsConsent ownerDepartmentConsent landApproval planningApproval = true ↔
      (sportsConsent = true ∨ ownerDepartmentConsent = true) ∧
      landApproval = true ∧ planningApproval = true := by
  cases sportsConsent <;> cases ownerDepartmentConsent <;> cases landApproval <;>
    cases planningApproval <;> decide

example : changeApprovals false true true true = true := by decide
example : changeApprovals true false true false = false := by decide

/- 原文
第十七条　有关单位需要将公共体育场地临时移作他用的，须经当地体育行政主管部门同意后方可使用。
经批准临时使用公共体育场地的应当按期归还。在使用期间损坏场地的，使用者应当及时修复或者赔偿。
-/

/- 有关单位获准临时使用公共体育场地。须按期归还，发生损坏时应及时修复或赔偿 -/
def temporaryUseDutiesMet
    (returnedOnTime damaged repairedPromptly compensatedPromptly : Bool) : Bool :=
  returnedOnTime && (!damaged || repairedPromptly || compensatedPromptly)

theorem damaged_venue_requires_return_and_remedy (returned repaired compensated : Bool) :
    temporaryUseDutiesMet returned true repaired compensated = true ↔
      returned = true ∧ (repaired = true ∨ compensated = true) := by
  cases returned <;> cases repaired <;> cases compensated <;> decide

example : temporaryUseDutiesMet true true false true = true := by decide
example : temporaryUseDutiesMet true true false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区体育场地管理条例»
