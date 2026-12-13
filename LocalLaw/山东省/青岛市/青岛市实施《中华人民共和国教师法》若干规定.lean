import Std

/- 《青岛市实施《中华人民共和国教师法》若干规定》
青岛市人民代表大会常务委员会 · 索引公布日 2003-09-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国教师法》若干规定»

/- 原文
第二条　本规定适用于本市所辖各级各类学校和其他教育机构(以下统称学校)中专门从事教育教学工作的教师。
-/

/- 人员适用范围。适用于本市所辖学校及其他教育机构中专门从事教育教学工作的教师。 -/
def teacherRulesApply (localSchoolOrInstitution isTeacher dedicatedTeaching : Bool) : Bool :=
  localSchoolOrInstitution && isTeacher && dedicatedTeaching

theorem dedicatedWorkRequired : teacherRulesApply true true false = false := by decide

example : teacherRulesApply true true true = true := by decide
example : teacherRulesApply false true true = false := by decide

/- 原文
第十四条　教师依法享有教龄、教学、班主任、特殊教育、特级教师津(补)贴和其他津(补)贴。
-/

/- 津贴补贴类别。教师依法享有本条所列津贴补贴以及其他依法享有的津贴补贴。 -/
inductive TeacherAllowance where
  | seniority | teaching | homeroom | specialEducation | distinguished | other

def allowanceRecognized (kind : TeacherAllowance)
    (isTeacher legalConditionsSatisfied otherLegallyProvided : Bool) : Bool :=
  isTeacher && legalConditionsSatisfied &&
    (match kind with
      | .other => otherLegallyProvided
      | _ => true)

theorem qualifiedDistinguishedTeacherAllowance (other : Bool) :
    allowanceRecognized .distinguished true true other = true := rfl

example : allowanceRecognized .homeroom true true false = true := by decide
example : allowanceRecognized .other true true false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国教师法》若干规定»
