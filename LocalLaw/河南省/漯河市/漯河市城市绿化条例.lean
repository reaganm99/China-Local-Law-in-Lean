import Std

/- 《漯河市城市绿化条例》
漯河市人民代表大会常务委员会 · 索引公布日 2020-09-17，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市城市绿化条例»

/- 原文
第三十七条　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会根据市人民政府授权，依照本条例负责辖区内的绿化建设、保护和管理工作。
-/

/- 三个园区管委会的属地绿化职责。三家列名管委会根据市人民政府授权，依本条例负责辖区内绿化建设、保护和管理。 -/
inductive Committee where
  | developmentZone | integrationDemonstrationZone | westernDistrict | other
  deriving DecidableEq

def greeningResponsibility (committee : Committee) (municipalAuthorization withinJurisdiction : Bool) : Bool :=
  match committee with
  | .developmentZone | .integrationDemonstrationZone | .westernDistrict =>
    municipalAuthorization && withinJurisdiction
  | .other => false

theorem noAuthorizationNoAssignment (committee : Committee) (withinJurisdiction : Bool) :
    greeningResponsibility committee false withinJurisdiction = false := by
  cases committee <;> rfl

example : greeningResponsibility .developmentZone true true = true := by decide
example : greeningResponsibility .other true true = false := by decide

/- 原文
第三十八条　本条例所称城市绿地，是指已建成和在建的绿地，以及城市规划确定的绿地，包括公园绿地、防护绿地、广场用地、附属绿地和区域绿地等。
-/

/- 城市绿地定义。城市绿地包括已建成、在建及城市规划确定的绿地，条例列举公园、防护、广场、附属和区域等类别。 -/
def urbanGreenSpace (builtGreenSpace greenSpaceUnderConstruction designatedInUrbanPlan : Bool) : Bool :=
  builtGreenSpace || greenSpaceUnderConstruction || designatedInUrbanPlan

theorem planningDesignationSuffices (builtGreenSpace greenSpaceUnderConstruction : Bool) :
    urbanGreenSpace builtGreenSpace greenSpaceUnderConstruction true = true := by
  simp [urbanGreenSpace]

example : urbanGreenSpace false false true = true := by decide
example : urbanGreenSpace false false false = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市城市绿化条例»
