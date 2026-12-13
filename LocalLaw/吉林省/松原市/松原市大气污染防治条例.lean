import Std

/- 《松原市大气污染防治条例》
松原市人民代表大会常务委员会 · 索引公布日 2022-06-01，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
-/

namespace LocalLaw.«吉林省».«松原市».«松原市大气污染防治条例»

/- 原文
第二十条　禁止在人口集中地区和其他依法需要特殊保护的区域内露天喷漆，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
-/

/- 露天喷漆和焚烧禁令。人口集中地区或依法需要特殊保护的区域内，露天喷漆和焚烧法定所列物质分别受禁。 -/
def airPollutionConductBanned (populationConcentrated legallyProtected
    outdoorPainting burningListedMaterial : Bool) : Prop :=
  (populationConcentrated = true ∨ legallyProtected = true) ∧
    (outdoorPainting = true ∨ burningListedMaterial = true)

theorem protectedAreaBansOutdoorPainting (populationConcentrated legallyProtected
    outdoorPainting burningListedMaterial : Bool)
    (protectionApplies : legallyProtected = true) (painting : outdoorPainting = true) :
    airPollutionConductBanned populationConcentrated legallyProtected
      outdoorPainting burningListedMaterial :=
  ⟨Or.inr protectionApplies, Or.inl painting⟩

example : airPollutionConductBanned false true true false := by
  unfold airPollutionConductBanned
  decide

example : ¬ airPollutionConductBanned false false true true := by
  unfold airPollutionConductBanned
  decide

end LocalLaw.«吉林省».«松原市».«松原市大气污染防治条例»
