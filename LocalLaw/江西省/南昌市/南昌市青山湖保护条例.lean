import Std

/- 《南昌市青山湖保护条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612873ad2f31a3
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市青山湖保护条例»

/- 原文
第二条　青山湖保护范围是指：东至排水东渠外延50米，南至南京东路，西至洪都北大道，北至青山北路范围内的水域和陆地。其中，东至排水东渠外延3米，南至湖滨南路（含围墙）、南京东路，西至湖滨西二路（含湖滨西二路）、排水西渠外延3米、洪都北大道，北至青山园围墙（含围墙）、青山北路范围内的水域和陆地为保护区；保护区以外的区域为控制区。
-/

/- 青山湖法定分区。按原文外圈与内圈边界分别判定水陆地点，对外圈中保护区以外的地点划为控制区 -/
inductive LakeZone where
  | protectedZone | controlled | outside
  deriving DecidableEq

def lakeZone (insideOuterBoundary insideInnerBoundary : Bool) : LakeZone :=
  if insideOuterBoundary then
    if insideInnerBoundary then .protectedZone else .controlled
  else .outside

def eastOuterLimitMet (metersBeyondEastCanal : Nat) : Bool :=
  decide (metersBeyondEastCanal ≤ 50)

def eastInnerLimitMet (metersBeyondEastCanal : Nat) : Bool :=
  decide (metersBeyondEastCanal ≤ 3)

theorem controlZoneIsOuterRemainder :
    lakeZone true false = .controlled ∧ lakeZone true true = .protectedZone := by decide
example : lakeZone false false = .outside := by decide
example : eastOuterLimitMet 50 = true ∧ eastOuterLimitMet 51 = false := by decide
example : eastInnerLimitMet 3 = true ∧ eastInnerLimitMet 4 = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市青山湖保护条例»
