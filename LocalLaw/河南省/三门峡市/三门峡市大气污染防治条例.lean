import Std

/- 《三门峡市大气污染防治条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市大气污染防治条例»

/- 原文
第四十九条　经济开发区、城乡一体化示范区根据市人民政府的要求，依照本条例做好辖区内大气污染防治工作。
-/

/- 经济开发区和城乡一体化示范区的大气污染防治。两类区域均根据市人民政府要求，依照本条例做好辖区内大气污染防治工作。 -/
inductive Zone where
  | economicDevelopment
  | urbanRuralIntegration
  | other

def localPreventionDuty (zone : Zone) (withinJurisdiction : Bool) : Bool :=
  match zone with
  | .economicDevelopment | .urbanRuralIntegration => withinJurisdiction
  | .other => false

theorem bothNamedZonesHavePreventionDuty :
    localPreventionDuty .economicDevelopment true = true ∧
    localPreventionDuty .urbanRuralIntegration true = true := by decide

example : localPreventionDuty .urbanRuralIntegration true = true := by decide
example : localPreventionDuty .economicDevelopment false = false := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市大气污染防治条例»
