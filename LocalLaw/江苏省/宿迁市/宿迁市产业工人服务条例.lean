import Std

/- 《宿迁市产业工人服务条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2024-01-22，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市产业工人服务条例»

/- 原文
第十二条　符合条件的企业可以和普通高等学校、公办职业学校合作举办股份制、混合所有制职业学校或者产教融合学院，共建专业。
企业与普通高等学校、公办职业学校采取前款方式联合办学的，应当签订书面协议，明确毕业证书、结业证书的颁发，企业的招工承诺以及学生的就业意向等内容。
普通高等学校、职业学校应当将联合办学协议报送教育部门或者人力资源和社会保障部门。
-/

/- 校企联合办学的书面协议。符合条件的企业与普通高等学校或者公办职业学校按本条方式联合办学时须签订书面协议。 -/
inductive SchoolPartner where
  | ordinaryUniversity | publicVocationalSchool | other
  deriving DecidableEq

def mustSignWrittenAgreement (eligibleEnterprise statutoryJointSchooling : Bool)
    (partner : SchoolPartner) : Bool :=
  eligibleEnterprise && statutoryJointSchooling &&
    (decide (partner = .ordinaryUniversity) || decide (partner = .publicVocationalSchool))

theorem publicVocationalPartnerRequiresAgreement :
    mustSignWrittenAgreement true true .publicVocationalSchool = true := by decide

example : mustSignWrittenAgreement true true .ordinaryUniversity = true := by decide
example : mustSignWrittenAgreement true true .other = false := by decide
example : mustSignWrittenAgreement true false .publicVocationalSchool = false := by decide

/- 原文
第三十七条　产业工人与企业发生劳动争议时，可以协商解决，或者依法申请调解、仲裁和诉讼。经济困难的产业工人和符合其他法定条件的产业工人，可以向政府法律援助机构申请法律援助。
市、县（区）总工会依法为劳动权益受到侵害的经济困难产业工人提供法律援助；为追讨欠薪的产业工人提供法律援助的，不受经济困难条件的限制。
-/

/- 总工会提供劳动法律援助的经济困难条件。劳动权益受到侵害的经济困难产业工人可获得市或县（区）总工会依法提供的援助；为追讨欠薪提供援助时适用经济困难例外。 -/
def qualifiesForUnionAidOnTheseGrounds
    (laborRightsViolated financialHardship pursuingUnpaidWages : Bool) : Bool :=
  (laborRightsViolated && financialHardship) || pursuingUnpaidWages

theorem unpaidWagesWaiveFinancialHardship (laborRightsViolated : Bool) :
    qualifiesForUnionAidOnTheseGrounds laborRightsViolated false true = true := by
  cases laborRightsViolated <;> decide

example : qualifiesForUnionAidOnTheseGrounds true true false = true := by decide
example : qualifiesForUnionAidOnTheseGrounds true false false = false := by decide
example : qualifiesForUnionAidOnTheseGrounds false true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市产业工人服务条例»
