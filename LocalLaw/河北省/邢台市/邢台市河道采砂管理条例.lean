import Std

/- 《邢台市河道采砂管理条例》
邢台市人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市河道采砂管理条例»

/- 原文
第十三条　需从事河道采砂活动的单位或者个人，应当向河道（段）属地县级人民政府行政许可部门提出河道采砂许可申请。
-/

/- 申请主体和受理机关。拟从事河道采砂的单位或者个人，须向河道或河段属地县级人民政府行政许可部门提出许可申请 -/
inductive SandPermitApplicant where
  | organization | individual
  deriving DecidableEq

def sandPermitFilingCompliant (_ : SandPermitApplicant)
    (intendsExtraction submitted localCountyLicensingDepartment : Bool) : Bool :=
  !intendsExtraction || (submitted && localCountyLicensingDepartment)

theorem nonlocal_filing_fails_for_intending_applicant
    (applicant : SandPermitApplicant) (submitted : Bool) :
    sandPermitFilingCompliant applicant true submitted false = false := by
  cases submitted <;> rfl

example : sandPermitFilingCompliant .organization true true true = true := by decide
example : sandPermitFilingCompliant .individual true false true = false := by decide

/- 原文
第二十六条　市、县、乡三级河长不能正确履行河道采砂监管职责，造成生态环境损害的，严格按照有关规定追究责任。
-/

/- 河长监管责任。市、县、乡三级河长未正确履行河道采砂监管职责且该失职造成生态环境损害时，依有关规定追责 -/
inductive RiverChiefLevel where
  | city | county | township
  deriving DecidableEq

def sandSupervisionAccountability (_ : RiverChiefLevel)
    (properlyPerformed causedEnvironmentalDamage : Bool) : Bool :=
  !properlyPerformed && causedEnvironmentalDamage

theorem failed_supervision_requires_caused_damage (level : RiverChiefLevel)
    {causedEnvironmentalDamage : Bool}
    (triggered : sandSupervisionAccountability level false causedEnvironmentalDamage = true) :
    causedEnvironmentalDamage = true := by
  simpa [sandSupervisionAccountability] using triggered

example : sandSupervisionAccountability .county false true = true := by decide
example : sandSupervisionAccountability .township false false = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市河道采砂管理条例»
