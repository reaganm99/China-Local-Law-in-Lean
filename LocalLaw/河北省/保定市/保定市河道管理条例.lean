import Std

/- 《保定市河道管理条例》
保定市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
-/

namespace LocalLaw.«河北省».«保定市».«保定市河道管理条例»

/- 原文
第三十一条　河道实行河（湖）长制管理。市、县级、乡（镇）设立总河（湖）长，河道分级分段设立河（湖）长。总河（湖）长、河（湖）长名单向社会公布。
-/

/- 河（湖）长设置与名单公开。市、县级、乡镇设立总河（湖）长，河道分级分段设立河（湖）长，两类名单均向社会公布 -/
def riverChiefImplementation
    (city county township gradedAndSegmented generalListPublished chiefListPublished : Bool) :
    Bool :=
  city && county && township && gradedAndSegmented && generalListPublished && chiefListPublished

theorem eitherMissingListPreventsCompliance
    (city county township graded generalList chiefList : Bool)
    (missing : generalList = false ∨ chiefList = false) :
    riverChiefImplementation city county township graded generalList chiefList = false := by
  rcases missing with missingGeneral | missingChief
  · simp [riverChiefImplementation, missingGeneral]
  · simp [riverChiefImplementation, missingChief]

example : riverChiefImplementation true true true true true true = true := by decide
example : riverChiefImplementation true true true true false true = false := by decide
example : riverChiefImplementation true true true true true false = false := by decide

/- 原文
第三十八条　违反本条例规定，在河道管理范围内种植阻碍行洪的林木或者高秆作物的，由市、县级人民政府水行政主管部门责令其纠正违法行为，采取补救措施，种植面积在一百平方米以内的，可以并处五百元罚款；超过一百平方米的，可以按照每一百平方米五百元并处罚款，最高罚款不得超过五万元。
-/

/- 河道管理范围内违法种植的并处罚款，限面积为整百平方米且大于零的情形。可以并处罚款，每一百平方米五百元，最高五万元 -/
def optionalPlantingFineForWholeHundreds (insideManagementArea obstructsFloodFlow : Bool)
    (areaHundreds : Nat) : Option Nat :=
  if insideManagementArea && obstructsFloodFlow && (areaHundreds != 0) then
    some (min (areaHundreds * 500) 50000)
  else
    none

theorem plantingFineReachesCapAboveTenThousand (areaHundreds : Nat)
    (above : 100 < areaHundreds) :
    optionalPlantingFineForWholeHundreds true true areaHundreds = some 50000 := by
  have positive : areaHundreds ≠ 0 := by omega
  have capped : 50000 ≤ areaHundreds * 500 := by omega
  simp [optionalPlantingFineForWholeHundreds, positive, Nat.min_eq_right capped]

example : optionalPlantingFineForWholeHundreds true true 1 = some 500 := by decide
example : optionalPlantingFineForWholeHundreds true true 101 = some 50000 := by decide
example : optionalPlantingFineForWholeHundreds false true 101 = none := by decide

end LocalLaw.«河北省».«保定市».«保定市河道管理条例»


/- 《保定市河道管理条例》
保定市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
-/

namespace LocalLaw.«河北省».«保定市».«保定市河道管理条例».Extra27

/- 原文
第二十七条　在大中型拦河闸坝上下游各一百五十米范围内不得进行爆破、捕鱼、兴修建筑物、装机抽水、停泊船只等损害工程安全的活动。
-/

/- 中大型闸坝工程保护范围。禁止在大中型拦河闸坝上下游各一百五十米范围内实施列举等损害工程安全的活动。模型只核对范围和活动的禁止，不描述活动的执行。 -/
inductive DamClass where
  | small | medium | large
  deriving DecidableEq

inductive NearbyActivity where
  | blasting | fishing | building | installedPumping | mooring | otherSafetyDamaging | unrelated
  deriving DecidableEq

def riverDamActivityProhibited (dam : DamClass) (distanceUpstreamOrDownstream : Nat)
    (activity : NearbyActivity) : Bool :=
  (dam != .small) && decide (distanceUpstreamOrDownstream ≤ 150) && (activity != .unrelated)

theorem riverDamSafetyLimit (distance : Nat) :
    riverDamActivityProhibited .medium distance .fishing = true ↔ distance ≤ 150 := by
  simp [riverDamActivityProhibited]

example : riverDamActivityProhibited .large 150 .mooring = true := by decide
example : riverDamActivityProhibited .large 151 .mooring = false := by decide
example : riverDamActivityProhibited .small 100 .fishing = false := by decide

/- 原文
第三十二条　总河（湖）长对本行政区域内河湖管理保护工作负总责，河（湖）长对分管的河湖管理保护工作负直接责任。
-/

/- 河湖长责任。总河湖长在本行政区域负总责，河湖长对分管河湖负直接责任。 -/
inductive RiverChiefRole where
  | chief | assignedChief

inductive RiverResponsibility where
  | overall | direct | outsideRole
  deriving DecidableEq

def riverChiefResponsibility (role : RiverChiefRole) (insideJurisdiction assignedRiver : Bool) :
    RiverResponsibility :=
  match role with
  | .chief => if insideJurisdiction then .overall else .outsideRole
  | .assignedChief => if assignedRiver then .direct else .outsideRole

theorem riverChiefResponsibilityBoundary (insideJurisdiction assignedRiver : Bool) :
    (riverChiefResponsibility .chief insideJurisdiction assignedRiver = .overall ↔ insideJurisdiction = true) ∧
    (riverChiefResponsibility .assignedChief insideJurisdiction assignedRiver = .direct ↔ assignedRiver = true) := by
  cases insideJurisdiction <;> cases assignedRiver <;> decide

example : riverChiefResponsibility .chief true false = .overall := by decide
example : riverChiefResponsibility .assignedChief true false = .outsideRole := by decide

end LocalLaw.«河北省».«保定市».«保定市河道管理条例».Extra27
