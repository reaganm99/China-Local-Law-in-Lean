import Std

/- 《沈阳市残疾人保障条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2013-11-08，施行日 2014-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市残疾人保障条例»

/- 原文
第六条　残疾人本人或者其法定监护人申请办理《中华人民共和国残疾人证》（以下简称残疾人证），应当向残疾人户口所在地的区、县（市）残疾人联合会提出申请。核发残疾人证，应当按照国家有关规定执行，免收证件工本费。贫困残疾人申请办理残疾人证的，其评定费由市和区、县（市）人民政府承担。
-/

/- 残疾人证申请、核发与费用。检验申请人、户口所在地残联、国家核发规定及两类费用。 -/
def disabilityCertificateProcedure (self legalGuardian domicileFederation
    nationalIssuanceRules certificateFeeWaived poor assessmentPaidByGovernments : Bool) : Bool :=
  (self || legalGuardian) && domicileFederation && nationalIssuanceRules &&
    certificateFeeWaived && (!poor || assessmentPaidByGovernments)

theorem nonDomicileApplicationFails (self guardian nationalRules feeWaived poor assessmentPaid : Bool) :
    disabilityCertificateProcedure self guardian false nationalRules feeWaived poor assessmentPaid = false := by
  simp [disabilityCertificateProcedure]

example : disabilityCertificateProcedure false true true true true true true = true := by decide
example : disabilityCertificateProcedure true false true true true true false = false := by decide

/- 原文
第十三条　考取普通高级中等学校、中等职业学校和高等院校的残疾学生及贫困残疾人家庭的学生，市和区、县（市）人民政府应当给予助学补贴。
参加高等教育自学考试、远程教育和成人高等教育并取得毕业证书的残疾学生及贫困残疾人家庭的学生，市和区、县（市）人民政府应当给予助学补贴。
-/

/- 两款助学补贴条件。属于残疾学生或贫困残疾人家庭学生，并考取列举学校，或者参加列举高等教育途径且取得毕业证书。 -/
def studentAidEligibility (disabledStudent poorDisabledHousehold listedAdmission
    listedHigherEducation graduationCertificate : Bool) : Bool :=
  (disabledStudent || poorDisabledHousehold) &&
    (listedAdmission || (listedHigherEducation && graduationCertificate))

theorem alternativeStudyRequiresGraduation (disabledStudent poorDisabledHousehold : Bool) :
    studentAidEligibility disabledStudent poorDisabledHousehold false true false = false := by
  simp [studentAidEligibility]

example : studentAidEligibility false true false true true = true := by decide
example : studentAidEligibility true false false true false = false := by decide

/- 原文
第十四条　国家机关、社会团体、企业事业单位和民办非企业单位应当按照不低于本单位上年度在职职工总数百分之一点七的比例安排残疾人就业，并为残疾人提供适当的工种和岗位。未达到规定比例的，应当按照其差额人数和本地区上一年度职工平均工资缴纳残疾人就业保障金。
对超过比例安排残疾人就业的用人单位，其超出比例安排的残疾人所缴纳养老、医疗、失业保险统筹部分，由市和区、县（市）人民政府给予社会保险补贴。
-/

/- 第一款安排就业比例与保障金触发。以交叉相乘比较安排人数与上年度在职职工总数的千分之十七，检验列举用人单位是否低于比例。 -/
def employmentFundTriggered (coveredEmployer : Bool)
    (priorEmployees disabledEmployees : Nat) : Bool :=
  coveredEmployer && decide (1000 * disabledEmployees < 17 * priorEmployees)

theorem exactQuotaAvoidsShortfall (coveredEmployer : Bool) :
    employmentFundTriggered coveredEmployer 1000 17 = false := by
  cases coveredEmployer <;> decide

example : employmentFundTriggered true 1000 16 = true := by decide
example : employmentFundTriggered true 1000 17 = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市残疾人保障条例»


/- 《沈阳市残疾人保障条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2013-11-08，施行日 2014-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市残疾人保障条例».Extra28

/- 原文
第二十八条　残疾人持残疾人证免费进入公共文化体育场所、风景区、公园，对盲人、双下肢残疾人、重度智力和精神残疾人，允许一名陪护人员免费进入上述场所。但上述场所举办商业性文体活动时除外。
-/

/- 凭证免费入场和随行陪护限额。持残疾人证进入所列场所免费，特定残疾人允许一名陪护免费；商业性文体活动除外 -/
def accessibleAdmissionFree (certificate listedVenue commercialEvent : Bool) : Bool :=
  certificate && listedVenue && !commercialEvent

def companionAdmissionFree (certificate listedVenue commercialEvent coveredDisability : Bool)
    (companionNumber : Nat) : Bool :=
  accessibleAdmissionFree certificate listedVenue commercialEvent && coveredDisability &&
    decide (companionNumber = 1)

theorem companionAdmissionLimit :
    companionAdmissionFree true true false true 1 = true ∧
    companionAdmissionFree true true false true 2 = false := by decide

example : accessibleAdmissionFree true true false = true := by decide
example : accessibleAdmissionFree true true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市残疾人保障条例».Extra28
