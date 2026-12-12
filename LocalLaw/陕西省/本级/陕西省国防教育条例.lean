import Std

/- 《陕西省国防教育条例》
陕西省人民代表大会常务委员会 · 索引公布日 2026-03-27，施行日 2026-03-27
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
-/

namespace LocalLaw.«陕西省».«本级».«陕西省国防教育条例»

/- 原文
第十八条　国家机关、事业单位、群团组织开展国防教育所需经费，在本单位预算经费内列支。企业开展国防教育所需经费，在本单位职工教育经费中列支。学校开展国防教育活动和组织学生军事训练所需教学经费，在学校预算经费中列支，不得额外增加学生负担。
鼓励单位和个人捐资、捐物，支持国防教育事业。
-/

/- 第十八条经费列支及学生负担。机关事业单位和群团组织在单位预算中列支，企业在职工教育经费中列支，学校在学校预算中列支且不得额外增加学生负担 -/
inductive EducationOrganizer where
  | governmentOrgan | publicInstitution | massOrganization | enterprise | school
  deriving DecidableEq

inductive EducationFundingSource where
  | unitBudget | employeeEducationFunds | schoolBudget
  deriving DecidableEq

def satisfiesFundingRule (organizer : EducationOrganizer) (source : EducationFundingSource)
    (addsStudentBurden : Bool) : Bool :=
  match organizer with
  | .governmentOrgan | .publicInstitution | .massOrganization => decide (source = .unitBudget)
  | .enterprise => decide (source = .employeeEducationFunds)
  | .school => decide (source = .schoolBudget) && !addsStudentBurden

theorem schoolFundingRequiresBudgetAndNoAddedBurden (source : EducationFundingSource)
    (addsStudentBurden : Bool) :
    satisfiesFundingRule .school source addsStudentBurden = true ↔
      source = .schoolBudget ∧ addsStudentBurden = false := by
  cases source <;> cases addsStudentBurden <;> decide

example : satisfiesFundingRule .enterprise .employeeEducationFunds false = true := by decide
example : satisfiesFundingRule .school .schoolBudget true = false := by decide

/- 原文
第二十三条　下列场所应当为公民接受国防教育提供便利，对有组织的国防教育活动按照规定实行免费或者优惠：
（一）纪念馆、纪念地、重要历史人物故居、烈士陵园、革命历史遗址等场所；
（二）博物馆、科技馆、文化馆、青少年宫、国防园、兵器馆、军史馆、部队荣誉室等场所；
（三）军事训练场所；
（四）其他具有国防教育功能的场所。
-/

/- 第二十三条纪念馆及公共文化场所开放优惠。条文列举的纪念馆、博物馆、科技馆、文化馆、青少年宫应提供便利并对有组织的活动按规定实行免费或者优惠 -/
inductive PublicVenueCharge where
  | free | discounted | fullPrice
  deriving DecidableEq

def satisfiesPublicVenueAccess (providesConvenience organized applicableConcession : Bool)
    (charge : PublicVenueCharge) : Bool :=
  providesConvenience &&
    (!(organized && applicableConcession) || decide (charge = .free ∨ charge = .discounted))

theorem fullPriceFailsOrganizedActivityRule (providesConvenience : Bool) :
    satisfiesPublicVenueAccess providesConvenience true true .fullPrice = false := by
  cases providesConvenience <;> decide

example : satisfiesPublicVenueAccess true true true .discounted = true := by decide
example : satisfiesPublicVenueAccess false true true .free = false := by decide

end LocalLaw.«陕西省».«本级».«陕西省国防教育条例»
