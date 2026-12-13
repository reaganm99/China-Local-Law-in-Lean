import Std

/- 《河北省实施《中华人民共和国防洪法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-09-28
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国防洪法》办法»

/- 原文
第三十九条　在汛期内，防汛指挥车辆和抢险救灾车辆优先通行，并免交道路、桥梁、隧道的机动车辆通行费。防汛指挥车辆和抢险救灾车辆的通行标志，由省防汛指挥机构制发。
-/

/- 汛期机动车辆通行费。防汛指挥或抢险救灾车辆在汛期内可免交道路、桥梁和隧道的机动车辆通行费 -/
inductive FloodVehicle where
  | command | rescue | ordinary
inductive TollFacility where
  | road | bridge | tunnel | other

def floodTollExemption (season : Bool) (vehicle : FloodVehicle)
    (facility : TollFacility) : Bool :=
  season && (match vehicle with
    | .command | .rescue => true
    | .ordinary => false) && (match facility with
    | .road | .bridge | .tunnel => true
    | .other => false)

theorem rescueBridgeTollExempt :
    floodTollExemption true .rescue .bridge = true := by decide

example : floodTollExemption true .command .tunnel = true := by decide
example : floodTollExemption false .rescue .bridge = false := by decide
example : floodTollExemption true .ordinary .road = false := by decide

/- 原文
第四十四条　防洪、救灾资金和物资，必须专款专用、专物专用，加强审计监督，防止截留、挤占或者挪用。
-/

/- 防洪救灾款物用途与监督。核对防洪救灾资金、物资的专用情况与审计监督情况 -/
def reliefFundsAndSuppliesCompliant
    (fundsDedicated suppliesDedicated auditSupervised : Bool) : Bool :=
  fundsDedicated && suppliesDedicated && auditSupervised

theorem auditDoesNotReplaceDedicatedSupplyUse (fundsDedicated : Bool) :
    reliefFundsAndSuppliesCompliant fundsDedicated false true = false := by
  cases fundsDedicated <;> decide

example : reliefFundsAndSuppliesCompliant true true true = true := by decide
example : reliefFundsAndSuppliesCompliant true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国防洪法》办法»
