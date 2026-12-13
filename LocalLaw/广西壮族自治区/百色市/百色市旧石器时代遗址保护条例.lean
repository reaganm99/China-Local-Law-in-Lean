import Std

/- 《百色市旧石器时代遗址保护条例》
百色市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市旧石器时代遗址保护条例»

/- 原文
第十五条　在核定公布为各级文物保护单位的旧石器时代遗址保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证遗址安全，并依法履行审批手续。
-/

/- 保护范围内的其他工程和作业审批。编码保护范围内原则禁止及特殊情形的例外条件。 -/
def fitsProtectedAreaRestriction
    (withinScope exceptional siteSafe approved : Bool) : Bool :=
  !withinScope || (exceptional && siteSafe && approved)

theorem approvalWithoutSiteSafeguardFails (exceptional : Bool) :
    fitsProtectedAreaRestriction true exceptional false true = false := by
  cases exceptional <;> decide

example : fitsProtectedAreaRestriction true true true true = true := by decide
example : fitsProtectedAreaRestriction true true true false = false := by decide

/- 原文
第十九条　经批准在核定公布为各级文物保护单位的旧石器时代遗址保护范围内进行建设工程或者爆破、钻探、挖掘等作业以及在建设控制地带内进行建设工程的，建设单位应当在项目动工前制定保护措施，并根据旧石器时代遗址的保护级别征求相应文物行政主管部门的意见，文物行政主管部门应当给予指导。
进行建设工程或者爆破、钻探、挖掘等作业涉及已登记公布但尚未核定为文物保护单位的旧石器时代遗址，建设单位应当参照前款规定制定保护措施。
-/

/- 建设单位的保护措施、征求意见及文物行政主管部门指导。编码经批准项目的动工前措施、征求相应主管部门意见及该部门给予指导，以及已登记未核定遗址项目的参照制定措施要求。 -/
inductive ProjectScope where
  | approvedProtectedRange | approvedControlZone
  | registeredWithoutDesignation | other

def fitsDeveloperDuties (scope : ProjectScope)
    (protectionMeasures beforeWork matchingOfficeConsulted : Bool) : Bool :=
  match scope with
  | .approvedProtectedRange | .approvedControlZone =>
    protectionMeasures && beforeWork && matchingOfficeConsulted
  | .registeredWithoutDesignation => protectionMeasures
  | .other => true

theorem registeredProjectNeedsMeasures (beforeWork consulted : Bool) :
    fitsDeveloperDuties .registeredWithoutDesignation false beforeWork consulted = false := by
  rfl

example : fitsDeveloperDuties .approvedControlZone true true true = true := by decide
example : fitsDeveloperDuties .approvedProtectedRange true true false = false := by decide
example : fitsDeveloperDuties .registeredWithoutDesignation true true true = true := by decide

def fitsAuthorityGuidanceDuty (scope : ProjectScope)
    (matchingOfficeConsulted guidanceGiven : Bool) : Bool :=
  match scope with
  | .approvedProtectedRange | .approvedControlZone =>
    !matchingOfficeConsulted || guidanceGiven
  | .registeredWithoutDesignation | .other => true

example : fitsAuthorityGuidanceDuty .approvedProtectedRange true true = true := by decide
example : fitsAuthorityGuidanceDuty .approvedControlZone true false = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市旧石器时代遗址保护条例»
