import Std

/- 《武汉市防洪管理规定》
武汉市人民代表大会常务委员会 · 索引公布日 2019-08-14，施行日 2019-08-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市防洪管理规定»

/- 原文
第一条　为了防御、减轻洪水灾害，加强防洪管理工作，根据《中华人民共和国防洪法》、《湖北省实施〈中华人民共和国防洪法〉办法》的有关规定，结合本市实际，制定本规定。
-/

/- 明列目的。防御、减轻洪水灾害并加强防洪管理。 -/
def listedFloodPurposes (defense mitigation strongerManagement : Bool) : Bool :=
  defense && mitigation && strongerManagement
theorem listedFloodPurposes_criterion (defense mitigation strongerManagement : Bool) :
    listedFloodPurposes defense mitigation strongerManagement = (defense && mitigation && strongerManagement) := rfl
example : listedFloodPurposes true true true = true := by decide
example : listedFloodPurposes true false true = false := by decide

/- 原文
第五条　全市防汛工作按以下水位级别进行部署：
（一）武汉关水位超过设防水位，但尚未达到警戒水位期间，市、区防汛的具体工作由市、区水行政主管部门负责；
（二）武汉关水位超过警戒水位时，全市防汛工作由市防汛指挥机构统一指挥；
（三）武汉关水位临近保证水位时，全市防汛工作进入全面紧急状态，实行紧急总动员。
-/

/- 市区水行政主管部门负责区间。武汉关水位超过设防水位且未达到警戒水位时由市区水行政主管部门负责具体工作。 -/
def waterDepartmentStage (aboveDefense belowWarning : Bool) : Bool :=
  aboveDefense && belowWarning
theorem waterDepartmentStage_criterion (aboveDefense belowWarning : Bool) :
    waterDepartmentStage aboveDefense belowWarning = (aboveDefense && belowWarning) := rfl
example : waterDepartmentStage true true = true := by decide
example : waterDepartmentStage true false = false := by decide

/- 原文
第六条　防汛期期间，本市行政区域内任何组织或者个人均应服从市防汛指挥机构的统一指挥，承担防汛义务。
-/

/- 防汛义务。防汛期内本市区域内组织或个人应服从统一指挥并承担防汛义务。 -/
def floodSeasonDuty (floodSeason withinCity organizationOrIndividual : Bool) : Bool :=
  floodSeason && withinCity && organizationOrIndividual
theorem floodSeasonDuty_criterion (floodSeason withinCity organizationOrIndividual : Bool) :
    floodSeasonDuty floodSeason withinCity organizationOrIndividual = (floodSeason && withinCity && organizationOrIndividual) := rfl
example : floodSeasonDuty true true true = true := by decide
example : floodSeasonDuty false true true = false := by decide

/- 原文
第七条　本市行政区域内河道、湖泊、水库，由市、区水行政主管部门按照各自职责和上级水行政主管部门划定的范围，负责做好排涝、调蓄、治理、防护等防洪工作。
-/

/- 防洪职责范围。市区水行政主管部门按各自职责和上级划定范围管理本市河湖水库。 -/
def waterAgencyDutyScope (localCoveredWater withinMandate delineatedArea : Bool) : Bool :=
  localCoveredWater && withinMandate && delineatedArea
theorem waterAgencyDutyScope_criterion (localCoveredWater withinMandate delineatedArea : Bool) :
    waterAgencyDutyScope localCoveredWater withinMandate delineatedArea = (localCoveredWater && withinMandate && delineatedArea) := rfl
example : waterAgencyDutyScope true true true = true := by decide
example : waterAgencyDutyScope true false true = false := by decide

/- 原文
第九条　无堤防的河道、湖泊的管理范围为历史最高洪水位或者设计洪水位之间的水域、沙洲、滩地和行洪区。
-/

/- 无堤防河湖管理范围。取历史最高洪水位或设计洪水位所界定的列举区域。 -/
def unembankedManagementArea (unembankedRiverOrLake withinFloodExtent listedAreaType : Bool) : Bool :=
  unembankedRiverOrLake && withinFloodExtent && listedAreaType
theorem unembankedManagementArea_criterion (unembankedRiverOrLake withinFloodExtent listedAreaType : Bool) :
    unembankedManagementArea unembankedRiverOrLake withinFloodExtent listedAreaType = (unembankedRiverOrLake && withinFloodExtent && listedAreaType) := rfl
example : unembankedManagementArea true true true = true := by decide
example : unembankedManagementArea false true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市防洪管理规定»
