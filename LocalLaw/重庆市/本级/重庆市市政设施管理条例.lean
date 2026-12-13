import Std

/- 《重庆市市政设施管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
-/

namespace LocalLaw.«重庆市».«本级».«重庆市市政设施管理条例»

/- 原文
第三十四条　特大型跨江大桥每五年至少进行一次安全检测，其他大桥每三年至少进行一次安全检测。
-/

/- 大桥检测周期。特大型跨江大桥最长五年，其他大桥最长三年。 -/
def bridgeInspectionIntervalComplies (veryLargeCrossRiverBridge : Bool) (years : Nat) : Bool :=
  decide (years ≤ if veryLargeCrossRiverBridge then 5 else 3)
theorem otherBridgeInspectionIntervalIff (years : Nat) :
    bridgeInspectionIntervalComplies false years = true ↔ years ≤ 3 := by
  simp [bridgeInspectionIntervalComplies]
example : bridgeInspectionIntervalComplies true 5 = true := by decide
example : bridgeInspectionIntervalComplies true 6 = false := by decide
example : bridgeInspectionIntervalComplies false 4 = false := by decide

/- 原文
第四十三条　重要城市排水设施的安全区为沟（河）渠岸墙、堤脚两侧外五米、检查井外沿三米内的范围。
-/

/- 重要城市排水设施安全区。沟河渠岸墙和堤脚两侧外五米、检查井外沿三米内为安全区。以下按设施地类和以米为单位的距离核对。 -/
inductive DrainageReference where
  | channelWallOrEmbankmentFoot | manholeOuterEdge
def importantDrainageSafetyZone (reference : DrainageReference) (distance : Nat) : Bool :=
  match reference with
  | .channelWallOrEmbankmentFoot => decide (distance ≤ 5)
  | .manholeOuterEdge => decide (distance ≤ 3)
theorem drainageProtectionZoneBoundaries :
    importantDrainageSafetyZone .channelWallOrEmbankmentFoot 5 = true ∧
    importantDrainageSafetyZone .manholeOuterEdge 3 = true := by decide
example : importantDrainageSafetyZone .manholeOuterEdge 3 = true := by decide
example : importantDrainageSafetyZone .manholeOuterEdge 4 = false := by decide
example : importantDrainageSafetyZone .channelWallOrEmbankmentFoot 6 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市市政设施管理条例»
