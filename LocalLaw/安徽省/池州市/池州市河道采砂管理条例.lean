import Std

/- 《池州市河道采砂管理条例》
池州市人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
-/

namespace LocalLaw.«安徽省».«池州市».«池州市河道采砂管理条例»

/- 原文
第十三条　下列时段为禁采期：
（一）汛期；
（二）河道达到或者超过警戒水位、汛限水位时；
（三）法律、法规规定的其他时段。
-/

/- 禁采期。汛期、河道达到或超过警戒水位或汛限水位的时段，以及法规另定时段，均属于禁采期 -/
def prohibitedMiningPeriod (floodSeason otherStatutoryPeriod : Prop)
    (level warningLevel floodLimit : Int) : Prop :=
  floodSeason ∨ warningLevel ≤ level ∨ floodLimit ≤ level ∨ otherStatutoryPeriod

theorem thresholdSufficesForProhibitedPeriod (level warningLevel floodLimit : Int)
    (reached : warningLevel ≤ level ∨ floodLimit ≤ level) :
    prohibitedMiningPeriod False False level warningLevel floodLimit := by
  rcases reached with warning | limit
  · exact Or.inr (Or.inl warning)
  · exact Or.inr (Or.inr (Or.inl limit))

example : prohibitedMiningPeriod False False 10 10 12 := by
  unfold prohibitedMiningPeriod
  decide

example : ¬ prohibitedMiningPeriod False False 9 10 12 := by
  unfold prohibitedMiningPeriod
  decide

/- 原文
第三十八条　从事违法采砂、运砂活动的单位或者个人拒不接受处理或者逃离现场的，有关部门有权将采砂船舶、设备、工具或者违法运砂工具拖至指定地点停放，并依法处理，因此发生的费用由责任者承担。
-/

/- 拒不接受处理或逃离时的拖移权限。行为人从事违法采砂或运砂且拒不接受处理或逃离现场时，有关部门可依法拖移条文列举的物品 -/
def mayTowListedEquipment (illegalMining illegalTransport refusedHandling fled : Bool) :
    Bool :=
  (illegalMining || illegalTransport) && (refusedHandling || fled)

theorem illegalTransportAndDepartureAllowTow (illegalMining refusedHandling : Bool) :
    mayTowListedEquipment illegalMining true refusedHandling true = true := by
  simp [mayTowListedEquipment]

example : mayTowListedEquipment true false true false = true := by decide
example : mayTowListedEquipment false true false false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市河道采砂管理条例»
