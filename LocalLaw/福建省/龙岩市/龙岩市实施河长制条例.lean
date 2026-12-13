import Std

/- 《龙岩市实施河长制条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市实施河长制条例»

/- 原文
第七条　本市按照行政区域和水流域建立市、县、乡、村四级河长体系。
市、县两级设立总河长、副总河长，闽江流域龙岩段、汀江（含梅江）流域龙岩段、九龙江流域龙岩段设立市级河长，各河湖所在县（市、区）、乡（镇、街道）、村（居）分级分段设立河长。
闽江流域龙岩段、汀江（含梅江）流域龙岩段、九龙江流域龙岩段设立市级河道警长，各河湖对应县（市、区）、乡（镇、街道）河长由所在地公安机关配套设置河道警长。
总河长、副总河长、河长、河道警长的具体设立和确定，按照国家和省、市有关规定执行。
-/

/- 河长体系和市级河长设置。河长体系包括市县乡村四级，三处指定流域的龙岩段均设市级河长。 -/
inductive Basin where
  | minRiver | tingRiverIncludingMei | jiuLongRiver | other
inductive ChiefLevel where
  | municipal | county | township | village
def chiefSystemLevels : List ChiefLevel :=
  [.municipal, .county, .township, .village]
def requiresMunicipalChief : Basin → Bool
  | .minRiver | .tingRiverIncludingMei | .jiuLongRiver => true
  | .other => false
theorem designatedBasinsRequireMunicipalChief :
    requiresMunicipalChief .minRiver = true ∧
    requiresMunicipalChief .tingRiverIncludingMei = true ∧
    requiresMunicipalChief .jiuLongRiver = true := by decide
example : chiefSystemLevels.length = 4 := by decide
example : requiresMunicipalChief .other = false := by decide

/- 原文
第八条　总河长是本行政区域内河长制的第一责任人，对河湖管理、保护和治理负总责，负责河长制工作的组织领导和决策部署，协调解决河长制实施过程中的重大问题，组织督促检查本级副总河长、河长及下一级总河长履职情况。
副总河长协助总河长做好河湖管理、保护和治理的相关工作。
-/

/- 总河长和副总河长的职责分工。总河长承担总体责任并组织领导、决策部署、协调重大问题和组织督查，副总河长承担协助职责。 -/
inductive GeneralChiefRole where
  | chief | deputy
inductive GeneralChiefDuty where
  | overallResponsibility | leadAndDeploy | coordinateMajorIssues
  | organizeDutyReviews | assistGeneralChief
def hasGeneralChiefDuty : GeneralChiefRole → GeneralChiefDuty → Bool
  | .chief, .overallResponsibility | .chief, .leadAndDeploy
  | .chief, .coordinateMajorIssues | .chief, .organizeDutyReviews
  | .deputy, .assistGeneralChief => true
  | _, _ => false
theorem generalChiefAndDeputyDuties :
    hasGeneralChiefDuty .chief .overallResponsibility = true ∧
    hasGeneralChiefDuty .chief .organizeDutyReviews = true ∧
    hasGeneralChiefDuty .deputy .assistGeneralChief = true := by decide
example : hasGeneralChiefDuty .chief .coordinateMajorIssues = true := by decide
example : hasGeneralChiefDuty .deputy .overallResponsibility = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市实施河长制条例»
