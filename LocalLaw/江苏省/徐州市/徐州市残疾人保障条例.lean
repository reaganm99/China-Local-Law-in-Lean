import Std

/- 《徐州市残疾人保障条例》
徐州市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市残疾人保障条例»

/- 原文
第十三条　鼓励和扶持残疾人参加普通高等教育、成人高等教育和高等教育自学考试。市、县（市）、区人民政府应当对参加普通高等教育以及取得成人高等教育、高等教育自学考试国家证书的残疾学生、低收入残疾人家庭学生，按照相关规定给予奖励。
-/

/- 第二句教育奖励。对于残疾学生或低收入残疾人家庭学生，参加普通高等教育或取得成人高等教育、高等教育自学考试国家证书之一的，政府按照相关规定给予奖励。 -/
def educationRewardCriteria (disabledStudent lowIncomeDisabledFamily : Bool)
    (ordinaryHigherEducation adultEducationNationalCertificate selfStudyNationalCertificate : Bool) : Bool :=
  (disabledStudent || lowIncomeDisabledFamily) &&
    (ordinaryHigherEducation || adultEducationNationalCertificate || selfStudyNationalCertificate)

theorem selfStudyCertificateQualifies (lowIncomeDisabledFamily adultEducationNationalCertificate : Bool) :
    educationRewardCriteria true lowIncomeDisabledFamily false adultEducationNationalCertificate true = true := by
  simp [educationRewardCriteria]

example : educationRewardCriteria false true true false false = true := by decide
example : educationRewardCriteria true false false false false = false := by decide

/- 原文
第十九条　市、县（市）、区人民政府民政部门应当将成年无业、靠家庭供养且无法单独立户的重度残疾人、三级智力残疾人和三级精神残疾人按单人户纳入最低生活保障；将重度残疾人、三级智力残疾人和三级精神残疾人纳入护理补贴发放范围，逐步将四级智力残疾人和四级精神残疾人纳入护理补贴发放范围。
-/

/- 民政部门按单人户纳入最低生活保障。成年无业、靠家庭供养且无法单独立户的重度残疾人、三级智力残疾人和三级精神残疾人，按单人户纳入最低生活保障。 -/
def singlePersonMinimumIncomeCoverage
    (adult unemployed supportedByFamily unableToEstablishHousehold : Bool)
    (severeDisability gradeThreeIntellectualDisability gradeThreePsychosocialDisability : Bool) : Bool :=
  adult && unemployed && supportedByFamily && unableToEstablishHousehold &&
    (severeDisability || gradeThreeIntellectualDisability || gradeThreePsychosocialDisability)

theorem canEstablishHouseholdExcludesSpecialTreatment
    (adult unemployed supportedByFamily severe intellectual psychosocial : Bool) :
    singlePersonMinimumIncomeCoverage adult unemployed supportedByFamily false severe intellectual
      psychosocial = false := by
  simp [singlePersonMinimumIncomeCoverage]

example : singlePersonMinimumIncomeCoverage true true true true false true false = true := by decide
example : singlePersonMinimumIncomeCoverage true false true true true false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市残疾人保障条例»
