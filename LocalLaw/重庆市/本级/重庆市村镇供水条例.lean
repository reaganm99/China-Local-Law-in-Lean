import Std

/- 《重庆市村镇供水条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
-/

namespace LocalLaw.«重庆市».«本级».«重庆市村镇供水条例»

/- 原文
第二十一条　患有痢疾、伤寒、甲型病毒性肝炎、戊型病毒性肝炎、活动性肺结核等传染病，化脓性或者渗出性皮肤病或者其他有碍饮用水卫生的疾病的病人和病原携带者，在治愈前不得直接从事供水、管水工作。
-/

/- 供水管水人员限制。所列疾病患者或病原携带者，治愈前不得直接供水或管水。模型只核对岗位资格。 -/
def directWaterWorkBanned (coveredPatientOrCarrier recovered directWaterWork : Bool) : Bool :=
  coveredPatientOrCarrier && !recovered && directWaterWork
theorem directWaterWorkRestrictionIff (coveredPatientOrCarrier recovered directWaterWork : Bool) :
    directWaterWorkBanned coveredPatientOrCarrier recovered directWaterWork = true ↔
    coveredPatientOrCarrier = true ∧ recovered = false ∧ directWaterWork = true := by
  cases coveredPatientOrCarrier <;> cases recovered <;> cases directWaterWork <;> decide
example : directWaterWorkBanned true false true = true := by decide
example : directWaterWorkBanned true true true = false := by decide

/- 原文
第二十二条　市、区县（自治县）水利、疾病预防控制部门应当开展制水消毒、水质检测及安全生产等关键岗位的技术培训。
-/

/- 部门培训职责。市区县水利及疾控部门负责关键岗位技术培训。模型记录培训覆盖范围。 -/
def waterAuthorityTrainingMandate (municipalAndCountyLevels waterAndDiseaseControlAuthorities coversDisinfectionRoles coversWaterTestingRoles coversWorkSafetyRoles : Bool) : Bool :=
  municipalAndCountyLevels && waterAndDiseaseControlAuthorities && coversDisinfectionRoles && coversWaterTestingRoles && coversWorkSafetyRoles

theorem waterAuthorityTrainingMandateIff (municipalAndCountyLevels waterAndDiseaseControlAuthorities coversDisinfectionRoles coversWaterTestingRoles coversWorkSafetyRoles : Bool) :
    waterAuthorityTrainingMandate municipalAndCountyLevels waterAndDiseaseControlAuthorities coversDisinfectionRoles coversWaterTestingRoles coversWorkSafetyRoles = true ↔ municipalAndCountyLevels = true ∧ waterAndDiseaseControlAuthorities = true ∧ coversDisinfectionRoles = true ∧ coversWaterTestingRoles = true ∧ coversWorkSafetyRoles = true := by
  simp [waterAuthorityTrainingMandate, Bool.and_eq_true, and_assoc]

example : waterAuthorityTrainingMandate true true true true true = true := by decide
example : waterAuthorityTrainingMandate false true true true true = false := by decide
example : waterAuthorityTrainingMandate true false true true true = false := by decide
example : waterAuthorityTrainingMandate true true false true true = false := by decide
example : waterAuthorityTrainingMandate true true true false true = false := by decide
example : waterAuthorityTrainingMandate true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市村镇供水条例»
