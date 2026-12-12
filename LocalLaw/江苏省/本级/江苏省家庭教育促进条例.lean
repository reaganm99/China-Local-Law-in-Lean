import Std

/- 《江苏省家庭教育促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
-/

namespace LocalLaw.«江苏省».«本级».«江苏省家庭教育促进条例»

/- 原文
第九条　父母或者其他监护人是实施家庭教育的主体和直接责任人，应当履行家庭教育义务，共同生活的具有完全民事行为能力的其他家庭成员应当予以协助。
父母或者其他监护人应当加强自身道德修养，增强法治观念，树立正确的家庭教育理念，掌握必备的家庭教育知识和科学的家庭教育方法，提高家庭教育能力。
-/

/- 其他家庭成员的协助义务。共同生活且具有完全民事行为能力的其他家庭成员负有协助义务。 -/
def owesFamilyEducationAssistance (livesTogether hasFullCivilCapacity : Bool) : Bool :=
  livesTogether && hasFullCivilCapacity

theorem cohabitationRequiredForAssistance (hasFullCivilCapacity : Bool) :
    owesFamilyEducationAssistance false hasFullCivilCapacity = false := by
  rfl

example : owesFamilyEducationAssistance true true = true := by decide
example : owesFamilyEducationAssistance true false = false := by decide

/- 原文
第三十条　父母或者其他监护人未按照要求参加学校家庭教育指导活动的，幼儿园、中小学、中等职业学校应当及时与其联系和沟通，对开展家庭教育有困难的，提供必要的指导和帮助。
-/

/- 学校联系监护人及提供指导帮助。在规定的学校范围内，未按要求参加活动触发及时联系沟通，有家庭教育困难时提供必要指导和帮助。 -/
def schoolFamilyEducationDuties
    (coveredSchool missedRequiredActivity needsHelp : Bool) : Bool × Bool :=
  (coveredSchool && missedRequiredActivity,
    coveredSchool && missedRequiredActivity && needsHelp)

theorem bothSchoolDutiesApply :
    schoolFamilyEducationDuties true true true = (true, true) := by
  rfl

example : schoolFamilyEducationDuties true true false = (true, false) := by decide
example : schoolFamilyEducationDuties false true true = (false, false) := by decide

end LocalLaw.«江苏省».«本级».«江苏省家庭教育促进条例»
