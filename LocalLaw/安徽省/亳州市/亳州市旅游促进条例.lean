import Std

/- 《亳州市旅游促进条例》
亳州市人民代表大会常务委员会 · 索引公布日 2021-10-21，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市旅游促进条例»

/- 原文
第十五条　市、县（区）人民政府应当依托国防教育综合基地、皖北烈士陵园、新四军第四师纪念馆、辉山红色景区和板桥集战斗纪念馆等革命遗址和纪念设施，发展红色旅游。
支持机关团体、企事业单位、学校以及培训机构利用红色旅游景区开展爱国主义和革命传统教育活动，弘扬社会主义核心价值观。
-/

/- 第二款红色旅游教育活动支持。支持所列单位利用红色旅游景区开展爱国主义和革命传统教育活动 -/
inductive EducationOrganizer where
  | publicOrCivicBody
  | enterpriseOrInstitution
  | school
  | trainingInstitution
  | other

def listedEducationOrganizer : EducationOrganizer → Bool
  | .other => false
  | _ => true

def redTourismEducationSupported
    (organizer : EducationOrganizer) (usesRedTourismSite coveredEducation : Bool) : Bool :=
  listedEducationOrganizer organizer && usesRedTourismSite && coveredEducation

theorem listedOrganizerEducationReceivesSupport
    (organizer : EducationOrganizer) (usesRedTourismSite coveredEducation : Bool)
    (h : listedEducationOrganizer organizer = true) :
    redTourismEducationSupported organizer usesRedTourismSite coveredEducation =
      (usesRedTourismSite && coveredEducation) := by
  simp [redTourismEducationSupported, h]

example : redTourismEducationSupported .school true true = true := by decide
example : redTourismEducationSupported .school false true = false := by decide
example : redTourismEducationSupported .other true true = false := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市旅游促进条例»
