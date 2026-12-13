import Std

/- 《漯河市中小学校幼儿园规划建设条例》
漯河市人民代表大会常务委员会 · 索引公布日 2020-12-16，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市中小学校幼儿园规划建设条例»

/- 原文
第四十条　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会根据市人民政府授权，依照本条例做好辖区内的中小学校、幼儿园的规划建设工作。
-/

/- 三个园区管委会的学校幼儿园规划建设职责。三家列名管委会根据市人民政府授权，依本条例负责辖区内的中小学和幼儿园规划建设工作。 -/
inductive Committee where
  | developmentZone | integrationDemonstrationZone | westernDistrict | other

def schoolPlanningResponsibility (committee : Committee)
    (municipalAuthorization withinJurisdiction primarySecondaryOrKindergarten : Bool) : Bool :=
  match committee with
  | .developmentZone | .integrationDemonstrationZone | .westernDistrict =>
    municipalAuthorization && withinJurisdiction && primarySecondaryOrKindergarten
  | .other => false

theorem outsideJurisdictionNoAssignment (committee : Committee)
    (municipalAuthorization primarySecondaryOrKindergarten : Bool) :
    schoolPlanningResponsibility committee municipalAuthorization false primarySecondaryOrKindergarten = false := by
  cases committee <;> simp [schoolPlanningResponsibility]

example : schoolPlanningResponsibility .westernDistrict true true true = true := by decide
example : schoolPlanningResponsibility .westernDistrict true false true = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市中小学校幼儿园规划建设条例»
