import Std

/- 《江苏省国防教育条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
-/

namespace LocalLaw.«江苏省».«本级».«江苏省国防教育条例»

/- 原文
第十五条　开展国防教育，应当按照国防教育大纲的要求，针对不同的教育对象，确定相应的教育内容和时间，采取各种方式方法，分类组织实施。
-/

/- 按照教育大纲分类组织实施。开展教育时，按教育大纲并依不同教育对象确定相应内容和时间，采取各种方式方法分类组织实施。 -/
def meetsInstructionOrganizationRequirements
    (followsOutline suitableContent suitableTime variedMethods classified : Bool) : Bool :=
  followsOutline && suitableContent && suitableTime && variedMethods && classified

theorem instructionRequiresAudienceSpecificContentAndTime
    (followsOutline suitableContent suitableTime variedMethods classified : Bool)
    (compliant :
      meetsInstructionOrganizationRequirements followsOutline suitableContent suitableTime
        variedMethods classified = true) :
    suitableContent = true ∧ suitableTime = true := by
  cases followsOutline <;> cases suitableContent <;> cases suitableTime <;>
    cases variedMethods <;> cases classified <;>
    simp_all [meetsInstructionOrganizationRequirements]

example : meetsInstructionOrganizationRequirements true true true true true = true := by decide
example : meetsInstructionOrganizationRequirements true true false true true = false := by decide
example : meetsInstructionOrganizationRequirements true true true true false = false := by decide

/- 原文
第三十二条　国家机关、社会团体、企业事业单位和其他社会组织人员参加有组织的国防教育活动，应当视作工作出勤，所在单位应当给予支持和保障。
-/

/- 有组织活动的工作出勤与单位保障。国家机关、社会团体、企业事业单位和其他社会组织人员参加有组织的国防教育活动时，应视为工作出勤，所在单位应给予支持和保障。 -/
inductive Organization32 where
  | stateOrgan | socialGroup | enterpriseOrInstitution | otherSocialOrganization | outsideScope

def participationEntitlements (organization : Organization32) (organizedParticipation : Bool) :
    Bool × Bool :=
  let covered :=
    match organization with
    | .outsideScope => false
    | _ => true
  (covered && organizedParticipation, covered && organizedParticipation)

theorem organizedParticipationCountsAsWorkAttendance (organization : Organization32)
    (covered : organization ≠ .outsideScope) :
    participationEntitlements organization true = (true, true) := by
  cases organization <;> simp_all [participationEntitlements]

example : participationEntitlements .socialGroup true = (true, true) := by decide
example : participationEntitlements .stateOrgan false = (false, false) := by decide
example : participationEntitlements .outsideScope true = (false, false) := by decide

end LocalLaw.«江苏省».«本级».«江苏省国防教育条例»
