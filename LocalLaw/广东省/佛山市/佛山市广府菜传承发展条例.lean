import Std

/- 《佛山市广府菜传承发展条例》
佛山市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市广府菜传承发展条例»

/- 原文
第十六条　市、区人民政府及其有关部门应当结合岭南广府文化、观光农业、都市农业以及"百里芳华"建设等开发广府菜文化乡村旅游项目，打造广府菜美食旅游精品路线，发布美食地图，推动广府菜产业与种养业、旅游业协同发展。
鼓励餐饮企业和食品生产企业开发乡村振兴项目，对接市场用工需求，开展定向就业帮扶，面向对口帮扶地区加强"粤菜师傅"技能培训和产业协作。
-/

/- 第一款旅游项目与产业协同的行政职责，第二款企业参与的鼓励措施。市、区人民政府及其有关部门承担四项广府菜文旅与产业发展任务。餐饮企业和食品生产企业参与第二款项目属于鼓励措施。 -/
inductive TourismActor where
  | municipalGovernment | districtGovernment | relevantDepartment
  | cateringEnterprise | foodProducer | other
  deriving DecidableEq

def governmentTourismDuty : TourismActor → Bool
  | .municipalGovernment | .districtGovernment | .relevantDepartment => true
  | _ => false

def encouragedRuralRevitalizationParticipant : TourismActor → Bool
  | .cateringEnterprise | .foodProducer => true
  | _ => false

def tourismDutiesSatisfied (actor : TourismActor)
    (ruralTourismProject featuredRoute foodMap industryCoordination : Bool) : Bool :=
  !governmentTourismDuty actor ||
    (ruralTourismProject && featuredRoute && foodMap && industryCoordination)

theorem tourismDuties_needIndustryCoordination (actor : TourismActor)
    (h : governmentTourismDuty actor = true) :
    tourismDutiesSatisfied actor true true true false = false := by
  simp [tourismDutiesSatisfied, h]

example : tourismDutiesSatisfied .districtGovernment true true true true = true := by decide
example : tourismDutiesSatisfied .relevantDepartment true true false true = false := by decide
example : encouragedRuralRevitalizationParticipant .foodProducer = true := by decide
example : encouragedRuralRevitalizationParticipant .municipalGovernment = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市广府菜传承发展条例»
