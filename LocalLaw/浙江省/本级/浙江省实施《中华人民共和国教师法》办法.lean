import Std

/- 《浙江省实施《中华人民共和国教师法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国教师法》办法»

/- 原文
第十二条　任教满三十年并在教育教学岗位退休的中小学教师，可以享受百分之一百的退休金待遇。
-/

/- 中小学教师的退休金待遇。任教满三十年并在教育教学岗位退休时，符合百分之一百退休金待遇的资格。 -/
def fullTeacherPension (schoolTeacher teachingPostAtRetirement : Bool)
    (years : Nat) : Bool :=
  schoolTeacher && teachingPostAtRetirement && decide (30 ≤ years)

theorem fullTeacherPensionYears (years : Nat) :
    fullTeacherPension true true years = decide (30 ≤ years) := by
  rfl

example : fullTeacherPension true true 30 = true := by decide
example : fullTeacherPension true true 29 = false := by decide
example : fullTeacherPension true false 35 = false := by decide

/- 原文
第十五条　任教满三十年的教师可以获得省教育主管部门统一颁发的荣誉证书。持荣誉证书的教师可以免费进入本省境内政府举办的公园、图书馆、博物馆、科技馆、艺术馆。
-/

/- 教师荣誉证书与免费入馆。任教满三十年的教师可获颁荣誉证书。持证教师可免费进入本省境内政府举办的所列场所。 -/
inductive TeacherVenue where
  | park | library | museum | scienceMuseum | artMuseum | other

def teacherHonorEligible (years : Nat) : Bool := decide (30 ≤ years)

def teacherVenueCovered : TeacherVenue → Bool
  | .park | .library | .museum | .scienceMuseum | .artMuseum => true
  | .other => false

def teacherVenueFree (hasCertificate inProvince governmentRun : Bool)
    (venue : TeacherVenue) : Bool :=
  hasCertificate && inProvince && governmentRun && teacherVenueCovered venue

theorem honoredTeacherLocalPublicMuseum (inProvince governmentRun : Bool) :
    teacherVenueFree true inProvince governmentRun .museum =
      (inProvince && governmentRun) := by
  cases inProvince <;> cases governmentRun <;> rfl

example : teacherHonorEligible 30 = true := by decide
example : teacherHonorEligible 29 = false := by decide
example : teacherVenueFree true true true .library = true := by decide
example : teacherVenueFree true true false .library = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国教师法》办法»
