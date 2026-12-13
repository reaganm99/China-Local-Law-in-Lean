import Std

/- 《保定市职业教育产教融合促进条例》
保定市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
-/

namespace LocalLaw.«河北省».«保定市».«保定市职业教育产教融合促进条例»

/- 原文
第十条　职业学校和企业开展合作，应当通过平等协商，签订合作协议。
-/

/- 职业学校和企业合作的程序。开展合作时须通过平等协商签订合作协议。 -/
def cooperationProcedureComplies (cooperating equalConsultation agreementSigned : Bool) : Bool :=
  !cooperating || (equalConsultation && agreementSigned)

theorem cooperationNeedsBothProceduralSteps (equalConsultation agreementSigned : Bool) :
    cooperationProcedureComplies true equalConsultation agreementSigned = true ↔
      equalConsultation = true ∧ agreementSigned = true := by
  cases equalConsultation <;> cases agreementSigned <;> decide

example : cooperationProcedureComplies true true true = true := by decide
example : cooperationProcedureComplies true false true = false := by decide
example : cooperationProcedureComplies true true false = false := by decide

/- 原文
第三十三条　职业学校与机关、事业单位、社会团体等机构开展职业教育产教融合活动，其他层次类型的高等学校开展职业教育产教融合活动，除法律法规另有规定外，可以参照本条例有关规定执行。
-/

/- 产教融合活动参照执行的范围和例外。职业学校与所列机构开展活动或者其他层次类型高校开展活动时，除法律法规另有规定外，可以参照本条例。 -/
def integrationMayApplyByReference (vocationalSchoolInstitutionActivity
    otherHigherEducationActivity otherLegalProvision : Bool) : Bool :=
  (vocationalSchoolInstitutionActivity || otherHigherEducationActivity) && !otherLegalProvision

theorem otherLegalProvisionOverridesReference (institutionActivity higherEducationActivity : Bool) :
    integrationMayApplyByReference institutionActivity higherEducationActivity true = false := by
  cases institutionActivity <;> cases higherEducationActivity <;> decide

example : integrationMayApplyByReference true false false = true := by decide
example : integrationMayApplyByReference false true false = true := by decide
example : integrationMayApplyByReference true true true = false := by decide
example : integrationMayApplyByReference false false false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市职业教育产教融合促进条例»
