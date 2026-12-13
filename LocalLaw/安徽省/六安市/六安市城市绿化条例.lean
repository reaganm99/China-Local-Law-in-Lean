import Std

/- 《六安市城市绿化条例》
六安市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
-/

namespace LocalLaw.«安徽省».«六安市».«六安市城市绿化条例»

/- 原文
第二十条　城市绿化养护管理责任主体应当按照国家和地方养护标准、技术规范对城市绿化实施养护，做好防火、防治病虫害等工作；遇有大风、暴雨、暴雪等灾害性天气时，对树木等采取安全防护措施。
-/

/- 城市绿化养护管理责任主体。责任主体应按国家和地方养护标准、技术规范养护，做好防火和病虫害防治等工作。灾害性天气下还应对树木等采取安全防护措施。 -/
def listedMaintenanceRequirements
    (meetsNationalAndLocalStandards meetsTechnicalSpecifications
      firePrevention pestControl hazardousWeather protectiveMeasures : Bool) : Bool :=
  meetsNationalAndLocalStandards && meetsTechnicalSpecifications &&
    firePrevention && pestControl && (!hazardousWeather || protectiveMeasures)

theorem disasterWeatherRequiresProtection (standards specifications fire pests : Bool)
    (complies : listedMaintenanceRequirements standards specifications fire pests true false = true) :
    False := by
  simp [listedMaintenanceRequirements] at complies

example : listedMaintenanceRequirements true true true true true true = true := by decide
example : listedMaintenanceRequirements true true true true false false = true := by decide
example : listedMaintenanceRequirements true false true true false false = false := by decide
example : listedMaintenanceRequirements true true true true true false = false := by decide

end LocalLaw.«安徽省».«六安市».«六安市城市绿化条例»
