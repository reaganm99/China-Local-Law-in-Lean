import Std

/- 《西安市古树名木保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2017-05-09，施行日 2017-05-09
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
-/

namespace LocalLaw.«陕西省».«西安市».«西安市古树名木保护条例»

/- 原文
第六条　古树名木的所有人及其他单位和个人都有保护古树名木及其保护设施的义务，对损毁古树名木及其保护设施的行为有权制止、检举和控告。
-/

/- 古树名木及保护设施。所有人及其他单位和个人均负有保护义务，并可制止、检举、控告损毁行为。 -/
inductive Art6Actor where
  | owner
  | otherOrganization
  | otherIndividual
  | outsideScope

def art6ProtectionDuty (actor : Art6Actor) (treeOrProtectionFacility : Bool) : Bool :=
  treeOrProtectionFacility && (match actor with | .outsideScope => false | _ => true)

def art6MayInterveneReportOrAccuse (actor : Art6Actor) (treeOrProtectionFacility damage : Bool) : Bool :=
  art6ProtectionDuty actor treeOrProtectionFacility && damage

theorem art6_other_individuals_have_protection_duty (covered : Bool) :
    art6ProtectionDuty .otherIndividual covered = covered := by
  cases covered <;> rfl

example : art6MayInterveneReportOrAccuse .otherOrganization true true = true := rfl
example : art6MayInterveneReportOrAccuse .owner true false = false := rfl

/- 原文
第十四条　养护责任人应当做好松土、浇水、施肥和防治病虫害等养护工作，并在古树名木保护行政管理部门的指导下采取措施，防止严重自然灾害对古树名木造成损害。
-/

/- 古树名木养护责任人。做好松土、浇水、施肥和病虫害防治等养护工作，并在主管部门指导下采取防灾措施。 -/
def art14DutiesMet (loosened watered fertilized pestControl otherCare guided disasterMeasures : Bool) : Bool :=
  loosened && watered && fertilized && pestControl && otherCare && guided && disasterMeasures

theorem art14_maintenance_does_not_replace_guidance (measures : Bool) :
    art14DutiesMet true true true true true false measures = false := by
  cases measures <;> rfl

example : art14DutiesMet true true true true true true true = true := rfl
example : art14DutiesMet true true true true true true false = false := rfl

end LocalLaw.«陕西省».«西安市».«西安市古树名木保护条例»
