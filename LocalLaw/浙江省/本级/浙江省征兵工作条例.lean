import Std

/- 《浙江省征兵工作条例》
浙江省人民代表大会常务委员会 · 索引公布日 2004-11-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
-/

namespace LocalLaw.«浙江省».«本级».«浙江省征兵工作条例»

/- 原文
第十一条　兵役登记工作，由县（市、区）兵役机关组织实施。
县（市、区）兵役机关应当组织基层单位对当年十二月三十一日前年满十八岁的男性公民进行兵役登记。
兵役登记工作应当于每年九月三十日前完成。
-/

/- 第二款、第三款。县级兵役机关组织基层单位为符合年龄、性别和公民身份条件者登记，登记工作于每年九月三十日前完成。 -/
def registrationCohort (citizen male reaches18BeforeYearEnd : Bool) : Bool :=
  citizen && male && reaches18BeforeYearEnd

def registrationRequirements (citizen male reaches18BeforeYearEnd beforeDeadline : Bool) : Bool :=
  registrationCohort citizen male reaches18BeforeYearEnd && beforeDeadline

theorem registration_requirements (citizen male age deadline : Bool) :
    registrationRequirements citizen male age deadline = true →
      registrationCohort citizen male age = true ∧ deadline = true := by
  simp [registrationRequirements]

example : registrationRequirements true true true true = true := by decide
example : registrationRequirements true true true false = false := by decide
example : registrationRequirements true true false true = false := by decide

/- 原文
第二十六条　依法可以缓征的正在全日制高等学校就学的学生，本人自愿应征并且符合条件的，可以批准服现役。
-/

/- 全条。依法可缓征的全日制高校在读学生，本人自愿应征并且符合条件时，可以批准服现役。 -/
def studentMayBeApproved (legallyDeferrable fullTimeCollege volunteering meetsConditions : Bool) : Bool :=
  legallyDeferrable && fullTimeCollege && (volunteering && meetsConditions)

theorem student_approval_requires_volunteering (defer enrolled volunteering eligible : Bool) :
    studentMayBeApproved defer enrolled volunteering eligible = true →
      volunteering = true ∧ eligible = true := by
  simp [studentMayBeApproved]

example : studentMayBeApproved true true true true = true := by decide
example : studentMayBeApproved true true false true = false := by decide
example : studentMayBeApproved false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省征兵工作条例»
