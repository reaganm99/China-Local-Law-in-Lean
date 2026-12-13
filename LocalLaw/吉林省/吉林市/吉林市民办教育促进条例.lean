import Std

/- 《吉林市民办教育促进条例》
吉林市人民代表大会常务委员会 · 索引公布日 2007-06-04
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市民办教育促进条例»

/- 原文
第十九条　允许公办学校、民办学校的教师按照依法有序的原则进行合理流动，但须征得有关行政主管部门的同意并按照人事管理权限办理相应的手续。
-/

/- 公办或民办学校教师的合理流动。将依法有序、有关行政主管部门同意、按人事管理权限办理手续作为三个条件。 -/
def teacherTransferAllowed (lawfulAndOrderly consent completedProcedure : Bool) : Bool :=
  lawfulAndOrderly && consent && completedProcedure

theorem teacherTransferRequiresConsentAndProcedure (lawful consent procedure : Bool)
    (allowed : teacherTransferAllowed lawful consent procedure = true) :
    consent = true ∧ procedure = true := by
  cases lawful <;> cases consent <;> cases procedure <;> simp_all [teacherTransferAllowed]

example : teacherTransferAllowed true true true = true := rfl
example : teacherTransferAllowed true false true = false := rfl
example : teacherTransferAllowed true true false = false := rfl

/- 原文
第二十四条　民办学校的受教育者在升学、评优、社会优待等方面，享有与同级同类公办学校的受教育者同等的权利。
-/

/- 与同级同类公办学校受教育者比较。对升学、评优、社会优待三项考察同等权利规则。 -/
inductive StudentRightArea where
  | furtherEducation | meritSelection | socialPreference | other

def listedEqualRight (sameLevel sameType : Bool) (area : StudentRightArea) : Bool :=
  match area with
  | .furtherEducation | .meritSelection | .socialPreference => sameLevel && sameType
  | .other => false

theorem comparableSchoolsHaveEqualRights :
    listedEqualRight true true .furtherEducation = true ∧
    listedEqualRight true true .meritSelection = true ∧
    listedEqualRight true true .socialPreference = true := by decide

example : listedEqualRight true true .furtherEducation = true := rfl
example : listedEqualRight true false .meritSelection = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市民办教育促进条例»
