import Std

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国母婴保健法》办法»

/- 原文
第二十三条　旗县级以上人民政府设立母婴保健医学技术鉴定委员会，其成员由卫生健康主管部门提名，同级人民政府聘任。母婴保健医学技术鉴定委员会的办事机构设在同级卫生健康主管部门。
从事母婴保健医学技术鉴定的人员，必须符合《中华人民共和国母婴保健法》规定的条件。
-/

/- 鉴定委员会的成员聘任。成员由卫生健康主管部门提名，由同级人民政府聘任。 -/
def appointmentProcedure (healthDepartmentNomination sameLevelGovernmentAppointment : Bool) : Bool :=
  healthDepartmentNomination && sameLevelGovernmentAppointment

theorem appointment_requires_nomination (appointed : Bool) :
    appointmentProcedure false appointed = false := by
  rfl

example : appointmentProcedure true true = true := by decide
example : appointmentProcedure true false = false := by decide

/- 原文
第二十七条　自治区应当健全以各级妇幼保健机构为核心，以基层医疗卫生机构为基础，以综合医院、专科医院为支撑的妇幼健康服务体系。
旗县级以上人民政府应当建设标准化的妇幼保健机构。
-/

/- 标准化妇幼保健机构建设的政府层级。旗县级以上人民政府承担建设标准化妇幼保健机构的责任。 -/
inductive GovernmentLevel where
  | township
  | bannerOrCounty
  | prefecture
  | autonomousRegion

def constructionDuty : GovernmentLevel → Bool
  | .township => false
  | .bannerOrCounty | .prefecture | .autonomousRegion => true

theorem higher_level_has_construction_duty :
    constructionDuty .bannerOrCounty = true →
      constructionDuty .prefecture = true := by
  intro _
  rfl

example : constructionDuty .autonomousRegion = true := by decide
example : constructionDuty .township = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国母婴保健法》办法»
