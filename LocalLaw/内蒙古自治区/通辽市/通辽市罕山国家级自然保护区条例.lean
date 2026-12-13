import Std

/- 《通辽市罕山国家级自然保护区条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市罕山国家级自然保护区条例»

/- 原文
第十一条　实验区可以从事科学研究、教学实习、参观考察、旅游以及驯化、繁殖珍稀、濒危野生动植物等活动。
合法持有草原承包经营权证或者依法取得草原经营权的单位和个人，按照保护区管理机构的规定，可以在实验区割草。
-/

/- 实验区割草。在实验区内，合法持有草原承包经营权证或者依法取得草原经营权的单位和个人，按照保护区管理机构的规定，可以割草。 -/
def mayMowInExperimentalZone
    (inExperimentalZone compliesWithAuthorityRules holdsLawfulCertificate hasLawfulOperatingRight : Bool) : Bool :=
  inExperimentalZone && compliesWithAuthorityRules && (holdsLawfulCertificate || hasLawfulOperatingRight)

theorem mow_with_either_lawful_basis (certificate operatingRight : Bool)
    (basis : certificate = true ∨ operatingRight = true) :
    mayMowInExperimentalZone true true certificate operatingRight = true := by
  rcases basis with h | h
  · simp [mayMowInExperimentalZone, h]
  · simp [mayMowInExperimentalZone, h]

example : mayMowInExperimentalZone true true true false = true := rfl
example : mayMowInExperimentalZone true true false true = true := rfl
example : mayMowInExperimentalZone true true false false = false := rfl
example : mayMowInExperimentalZone true false true false = false := rfl
example : mayMowInExperimentalZone false true false true = false := rfl

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市罕山国家级自然保护区条例»


/- 《通辽市罕山国家级自然保护区条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市罕山国家级自然保护区条例».Extra2

/- 原文
第二条　保护区位于扎鲁特旗境内，属于森林生态系统类型，是以山地森林草原、水源地和珍稀物种为主的综合性保护区。
保护区及其核心区、缓冲区和实验区范围、界线以国务院批准的为准。
保护区的性质、范围和界线的调整按有关法律法规规定的程序报批。
-/

/- 保护区及分区边界的认定和调整。范围、界线以国务院批准的为准。调整性质、范围或者界线时，须按法定程序报批。 -/
inductive ReserveZone where
  | whole | core | buffer | experimental

def boundaryAuthoritative (stateCouncilApproved : ReserveZone → Bool)
    (zone : ReserveZone) : Bool :=
  stateCouncilApproved zone

def revisionProcedurallyComplete
    (natureChanged scopeChanged boundaryChanged submittedByLegalProcedure : Bool) : Bool :=
  !(natureChanged || scopeChanged || boundaryChanged) || submittedByLegalProcedure

def boundaryAndRevisionConform (stateCouncilApproved : ReserveZone → Bool)
    (zone : ReserveZone)
    (natureChanged scopeChanged boundaryChanged submittedByLegalProcedure : Bool) : Bool :=
  boundaryAuthoritative stateCouncilApproved zone &&
    revisionProcedurallyComplete natureChanged scopeChanged boundaryChanged submittedByLegalProcedure

theorem unsubmittedBoundaryChangeFails (approved : ReserveZone → Bool)
    (zone : ReserveZone) :
    boundaryAndRevisionConform approved zone false false true false = false := by
  cases h : approved zone <;> simp [boundaryAndRevisionConform,
    boundaryAuthoritative, revisionProcedurallyComplete, h]

example : boundaryAndRevisionConform (fun _ => true) .core false true false true = true := by
  decide

example : boundaryAndRevisionConform (fun _ => false) .buffer false false false false = false := by
  decide

/- 原文
第十六条　除本条例规定外，法律法规另有规定的，从其规定。
-/

/- 其他法律法规另有规定时的适用。其他法律法规另有规定时，依该规定处理。模型仅记录这项适用指令。 -/
inductive RuleSource where
  | otherLawOrRegulation | thisRegulation
  deriving DecidableEq

def ruleSource (otherRule localRule : Bool) : Option RuleSource :=
  if otherRule then some .otherLawOrRegulation
  else if localRule then some .thisRegulation
  else none

theorem otherLegalProvisionControls (localRule : Bool) :
    ruleSource true localRule = some .otherLawOrRegulation := rfl

example : ruleSource false true = some .thisRegulation := by decide
example : ruleSource false false = none := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市罕山国家级自然保护区条例».Extra2
