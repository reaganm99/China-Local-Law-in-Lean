import Std

/- 《洛阳市集中供热条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2018-10-22，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市集中供热条例»

/- 原文
第六条　鼓励、扶持、优先采用清洁能源和可再生能源发展供热事业，推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料、新设备。
-/

/- 供热能源和推广政策。清洁能源或可再生能源均属于鼓励、扶持和优先采用的能源范围。供热新技术、新工艺、新材料、新设备的推广条件包括安全、高效、节能和环保 -/
def priorityEnergy (clean renewable : Bool) : Bool :=
  clean || renewable

theorem priorityEnergy_iff (clean renewable : Bool) :
    priorityEnergy clean renewable = true ↔ clean = true ∨ renewable = true := by
  simp [priorityEnergy]

example : priorityEnergy false true = true := by decide
example : priorityEnergy true false = true := by decide
example : priorityEnergy false false = false := by decide

def promotionCriteria (safe efficient energySaving environmentallyFriendly : Bool) : Bool :=
  safe && efficient && energySaving && environmentallyFriendly

theorem promotionCriteria_requireEnergySavings (safe efficient energySaving environmentallyFriendly : Bool)
    (qualifies : promotionCriteria safe efficient energySaving environmentallyFriendly = true) :
    energySaving = true := by
  cases energySaving <;> simp_all [promotionCriteria]

example : promotionCriteria true true true true = true := by decide
example : promotionCriteria true true false true = false := by decide

/- 原文
第十二条　城市基础设施配套费中的供热管网建设资金，专项用于供热管网的建设。
-/

/- 供热专项资金用途。城市基础设施配套费中的供热管网建设资金仅用于供热管网建设 -/
inductive SpendingPurpose where
  | heatNetworkConstruction
  | other
  deriving DecidableEq

def satisfiesEarmark (purpose : SpendingPurpose) : Bool :=
  decide (purpose = .heatNetworkConstruction)

theorem networkConstruction_required (purpose : SpendingPurpose) :
    satisfiesEarmark purpose = true → purpose = .heatNetworkConstruction := by
  simp [satisfiesEarmark]

example : satisfiesEarmark .heatNetworkConstruction = true := by decide
example : satisfiesEarmark .other = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市集中供热条例»
