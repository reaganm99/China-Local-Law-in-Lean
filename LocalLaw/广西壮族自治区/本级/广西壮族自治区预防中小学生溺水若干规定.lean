import Std

/- 《广西壮族自治区预防中小学生溺水若干规定》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-07-30
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预防中小学生溺水若干规定»

/- 原文
第十三条　具有管理权限的单位应当加强对预防中小学生溺水工作的督促检查，发现违反本规定未履行预防中小学生溺水工作职责的，应当及时约谈、责令改正；对工作不力造成严重后果的领导人员和直接责任人员依法给予处分或者处理。
-/

/- 管理单位约谈和责令改正。具有管理权限的单位在发现违反规定、未履行预防溺水工作职责时，应当及时约谈并责令改正。 -/
def requiresInterviewAndRectification
    (hasManagementAuthority discoveredUnlawfulNonperformance : Bool) : Bool :=
  hasManagementAuthority && discoveredUnlawfulNonperformance

theorem rectificationRequiresDiscoveredNonperformance (hasManagementAuthority : Bool) :
    requiresInterviewAndRectification hasManagementAuthority false = false := by
  simp [requiresInterviewAndRectification]

example : requiresInterviewAndRectification true true = true := by decide
example : requiresInterviewAndRectification false true = false := by decide

/- 原文
第十四条　中小学生的父母或者其他监护人不依法履行监护职责，致使中小学生面临溺水危险的，中小学生居住地的村（居）民委员会和中小学校等与中小学生有密切接触的单位，应当依法予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。
-/

/- 针对监护失职的家庭教育指导。对与中小学生有密切接触的单位，监护人未依法履责致学生面临溺水危险时应当批评教育、劝诫制止，必要时还应督促接受家庭教育指导。 -/
def requiresGuardianAdmonition
    (closeContactUnit guardianBreachCausesDanger : Bool) : Bool :=
  closeContactUnit && guardianBreachCausesDanger

def requiresFamilyGuidance (closeContactUnit guardianBreachCausesDanger necessary : Bool) : Bool :=
  requiresGuardianAdmonition closeContactUnit guardianBreachCausesDanger && necessary

theorem familyGuidanceImpliesAdmonition (closeContactUnit guardianBreachCausesDanger necessary : Bool)
    (guidance : requiresFamilyGuidance closeContactUnit guardianBreachCausesDanger necessary = true) :
    requiresGuardianAdmonition closeContactUnit guardianBreachCausesDanger = true := by
  cases closeContactUnit <;> cases guardianBreachCausesDanger <;>
    simp_all [requiresFamilyGuidance, requiresGuardianAdmonition]

example : requiresFamilyGuidance true true true = true := by decide
example : requiresFamilyGuidance true true false = false := by decide
example : requiresFamilyGuidance true false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预防中小学生溺水若干规定»
