import Std

/- 《重庆市地质灾害防治条例》
重庆市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
-/

namespace LocalLaw.«重庆市».«本级».«重庆市地质灾害防治条例»

/- 原文
第三条　本条例所称地质灾害，包括因自然因素或者人为活动引发的，危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害。
-/

/- 地质灾害定义。自然因素或人为活动引发、危害生命财产安全、且与地质作用有关的灾害落入定义。 -/
def geologicalDisaster (natural human harmsLifeAndProperty geological : Bool) : Bool :=
  (natural || human) && harmsLifeAndProperty && geological

theorem geologicalDisaster_eitherCause :
    geologicalDisaster true false true true = true ∧
    geologicalDisaster false true true true = true := by
  decide

example : geologicalDisaster false true true true = true := by decide
example : geologicalDisaster true false true false = false := by decide

/- 原文
第二十七条　在地质灾害危险区内，禁止从事与地质灾害防治工作无关的爆破、削坡、工程建设以及其他可能引发或者加剧地质灾害的活动。
-/

/- 危险区活动禁令。危险区内，与地质灾害防治无关的列明活动或者其他可能引发、加剧地质灾害的活动受禁止。 -/
def geologicalDangerZoneProhibition
    (inZone preventionRelated listedActivity mayTrigger mayAggravate : Bool) : Bool :=
  inZone && !preventionRelated && (listedActivity || mayTrigger || mayAggravate)

theorem geologicalDangerZoneProhibition_requiresZone
    (preventionRelated listedActivity mayTrigger mayAggravate : Bool) :
    geologicalDangerZoneProhibition false preventionRelated listedActivity mayTrigger mayAggravate = false := by
  rfl

example : geologicalDangerZoneProhibition true false false false true = true := by decide
example : geologicalDangerZoneProhibition true true true false false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市地质灾害防治条例»
