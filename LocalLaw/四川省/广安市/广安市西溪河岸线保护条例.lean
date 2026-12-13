import Std

/- 《广安市西溪河岸线保护条例》
广安市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
-/

namespace LocalLaw.«四川省».«广安市».«广安市西溪河岸线保护条例»

/- 原文
第二十条　发挥岸线旅游资源禀赋，鼓励和促进打造特色文化、生态康养、观光度假、休闲娱乐、运动健身等文化旅游产业集聚区。
-/

/- 西溪河岸线文化旅游产业集聚区的鼓励和促进。结合岸线旅游资源禀赋，鼓励和促进打造文化旅游产业集聚区。原文列举特色文化、生态康养、观光度假、休闲娱乐和运动健身等方向。 -/
inductive ShorelineTourismTheme where
  | distinctiveCulture
  | ecologicalWellness
  | sightseeingVacation
  | leisureEntertainment
  | sportsFitness
  | otherCultureTourism
  | unrelated

def isEncouragedShorelineCluster (usesShorelineTourismResources isIndustryCluster : Bool)
    (theme : ShorelineTourismTheme) : Bool :=
  usesShorelineTourismResources && isIndustryCluster &&
    (match theme with
    | .unrelated => false
    | _ => true)

theorem shorelineSightseeingClusterMatchesPolicy :
    isEncouragedShorelineCluster true true .sightseeingVacation = true := by decide

example : isEncouragedShorelineCluster true true .otherCultureTourism = true := by decide
example : isEncouragedShorelineCluster true false .sportsFitness = false := by decide

/- 原文
第三十二条　市人民政府派出机关参照执行本条例对县级人民政府的职责规定。
-/

/- 市人民政府派出机关参照执行县级人民政府职责。对本条例规定的县级人民政府职责，市人民政府派出机关参照执行。 -/
inductive ShorelineDutyActor where
  | countyGovernment
  | municipalDispatchedAgency
  | other

inductive ShorelineDutyStatus where
  | direct
  | byReference
  | outsideRule
  deriving DecidableEq

def shorelineCountyDutyStatus (actor : ShorelineDutyActor)
    (isCountyDutyUnderThisRegulation : Bool) : ShorelineDutyStatus :=
  if isCountyDutyUnderThisRegulation then
    match actor with
    | .countyGovernment => .direct
    | .municipalDispatchedAgency => .byReference
    | .other => .outsideRule
  else
    .outsideRule

theorem municipalAgencyFollowsCountyDutiesByReference :
    shorelineCountyDutyStatus .municipalDispatchedAgency true = .byReference := by decide

example : shorelineCountyDutyStatus .countyGovernment true = .direct := by decide
example : shorelineCountyDutyStatus .municipalDispatchedAgency false = .outsideRule := by decide

end LocalLaw.«四川省».«广安市».«广安市西溪河岸线保护条例»
