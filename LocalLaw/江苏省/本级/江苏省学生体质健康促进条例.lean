import Std

/- 《江苏省学生体质健康促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省学生体质健康促进条例»

/- 原文
第十条　学校应当根据国家和省有关规定，将体育课和课外体育活动列入学校的教学计划，不得削减或者挤占体育课时。
体育课和课外体育活动应当加强学生身体素质和体能练习，并以室外活动为主。
-/

/- 学校体育教学计划和课时。学校须将体育课及课外体育活动纳入教学计划，且不得削减或挤占体育课时。 -/
def followsPlanAndHoursRule (classesPlanned extracurricularPlanned reducedHours displacedHours : Bool) : Bool :=
  classesPlanned && extracurricularPlanned && !reducedHours && !displacedHours

theorem plannedClassesStillProtected (reduced : Bool) :
    followsPlanAndHoursRule true true reduced true = false := by
  simp [followsPlanAndHoursRule]

example : followsPlanAndHoursRule true true false false = true := by decide
example : followsPlanAndHoursRule true false false false = false := by decide
example : followsPlanAndHoursRule true true true false = false := by decide

/- 原文
第三十七条　共青团、妇联、工会应当协助政府及其有关部门做好学生体质健康促进工作。
青少年活动中心、少年宫、妇女儿童中心等机构，应当把开展青少年体育活动作为重要内容。
-/

/- 群团组织协助及活动机构职责。共青团、妇联、工会承担协助职责，青少年活动中心、少年宫、妇女儿童中心等机构应将青少年体育活动作为重要内容。 -/
def meetsParticipationDuties (massOrganization activityInstitution assists prioritizesSports : Bool) : Bool :=
  (!massOrganization || assists) && (!activityInstitution || prioritizesSports)

theorem bothRolesRequireBothDuties (assists prioritizes : Bool) :
    meetsParticipationDuties true true assists prioritizes = (assists && prioritizes) := by
  simp [meetsParticipationDuties]

example : meetsParticipationDuties false true false true = true := by decide
example : meetsParticipationDuties false true true false = false := by decide
example : meetsParticipationDuties true false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省学生体质健康促进条例»
