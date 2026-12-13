import Std

/- 《长沙市公路管理规定》
长沙市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128729da630a1
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市公路管理规定»

/- 原文
第十四条　在大中型公路桥梁、公路渡口上下游各200米和公路隧道上方、洞口外100米范围内禁止采挖砂石、取土、伐木、爆破和倾倒垃圾。
-/

/- 公路桥梁、渡口和隧道相关范围的非爆破作业限制。禁止在桥梁和渡口上下游各200米内，以及隧道上方或洞口外100米内采挖砂石、取土、伐木或倾倒垃圾。 -/
inductive HighwayLocation where
  | upstreamOrDownstreamOfLargeOrMediumBridge (meters : Nat)
  | upstreamOrDownstreamOfFerry (meters : Nat)
  | aboveTunnel
  | outsideTunnelMouth (meters : Nat)
  | elsewhere

inductive HighwayActivity where
  | extractSandOrStone | removeSoil | cutTrees | dumpWaste | other

def inRestrictedHighwayArea : HighwayLocation → Bool
  | .upstreamOrDownstreamOfLargeOrMediumBridge meters
  | .upstreamOrDownstreamOfFerry meters => decide (meters ≤ 200)
  | .aboveTunnel => true
  | .outsideTunnelMouth meters => decide (meters ≤ 100)
  | .elsewhere => false

def highwayActivityProhibited (location : HighwayLocation) (activity : HighwayActivity) : Bool :=
  inRestrictedHighwayArea location && match activity with
  | .extractSandOrStone | .removeSoil | .cutTrees | .dumpWaste => true
  | .other => false

theorem tunnelMouthBoundaryProhibitsSoilRemoval :
    highwayActivityProhibited (.outsideTunnelMouth 100) .removeSoil = true := by decide

example : highwayActivityProhibited (.upstreamOrDownstreamOfFerry 200) .dumpWaste = true := by decide
example : highwayActivityProhibited (.outsideTunnelMouth 101) .removeSoil = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市公路管理规定»
