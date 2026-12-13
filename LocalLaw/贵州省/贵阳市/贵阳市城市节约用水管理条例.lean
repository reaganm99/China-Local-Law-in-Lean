import Std

/- 《贵阳市城市节约用水管理条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市城市节约用水管理条例»

/- 原文
第五条　县级人民政府城市节水主管部门按照职责负责本辖区城市计划用水、节约用水管理工作，业务上受市城市节水主管部门的指导，并根据本条例实施监督和行政处罚。
-/

/- 县级城市节水主管部门的职责范围。县级城市节水主管部门在本辖区承担城市计划用水和节约用水管理工作 -/
inductive UrbanWaterMatter where
  | plannedUse
  | conservation
  | other

def countyManages (withinCounty : Bool) (matter : UrbanWaterMatter) : Bool :=
  withinCounty && (match matter with
    | .plannedUse | .conservation => true
    | .other => false)

theorem county_manages_both_water_matters :
    countyManages true .plannedUse = true ∧ countyManages true .conservation = true :=
  ⟨rfl, rfl⟩

example : countyManages true .other = false := rfl
example : countyManages false .conservation = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市城市节约用水管理条例»
