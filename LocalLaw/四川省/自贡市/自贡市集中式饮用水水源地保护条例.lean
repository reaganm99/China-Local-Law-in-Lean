import Std

/- 《自贡市集中式饮用水水源地保护条例》
自贡市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市集中式饮用水水源地保护条例»

/- 原文
第二十一条　市人民政府确定向本市中心城区供水的集中式饮用水水源地的饮用水水源管理机构以及管理区域，区县人民政府确定本行政区域内其他集中式饮用水水源地的饮用水水源管理机构以及管理区域。
-/

/- 集中式饮用水水源地管理机构和管理区域的确定权限。向本市中心城区供水的集中式饮用水水源地由市人民政府确定管理机构及管理区域，本行政区域内其他集中式饮用水水源地由相应区县人民政府确定同两项事项。 -/
inductive WaterSourceAuthority
  | municipal
  | localDistrictOrCounty
  | other
  deriving DecidableEq

inductive WaterSourceDesignation
  | managementAgency
  | managementArea

def competentWaterSourceAuthority (suppliesCentralUrbanArea : Bool) : WaterSourceAuthority :=
  if suppliesCentralUrbanArea then .municipal else .localDistrictOrCounty

def canMakeWaterSourceDesignation (suppliesCentralUrbanArea : Bool)
    (authority : WaterSourceAuthority) (designation : WaterSourceDesignation) : Prop :=
  match designation with
  | .managementAgency => authority = competentWaterSourceAuthority suppliesCentralUrbanArea
  | .managementArea => authority = competentWaterSourceAuthority suppliesCentralUrbanArea

theorem municipal_designation_iff_central_supply (suppliesCentralUrbanArea : Bool)
    (designation : WaterSourceDesignation) :
    canMakeWaterSourceDesignation suppliesCentralUrbanArea .municipal designation ↔
    suppliesCentralUrbanArea = true := by
  cases designation <;> cases suppliesCentralUrbanArea <;>
    simp [canMakeWaterSourceDesignation, competentWaterSourceAuthority]

example : canMakeWaterSourceDesignation true .municipal .managementAgency := by
  rfl

example : ¬ canMakeWaterSourceDesignation true .localDistrictOrCounty .managementArea := by
  unfold canMakeWaterSourceDesignation competentWaterSourceAuthority
  decide

example : canMakeWaterSourceDesignation false .localDistrictOrCounty .managementArea := by
  rfl

example : ¬ canMakeWaterSourceDesignation false .municipal .managementAgency := by
  unfold canMakeWaterSourceDesignation competentWaterSourceAuthority
  decide

end LocalLaw.«四川省».«自贡市».«自贡市集中式饮用水水源地保护条例»
