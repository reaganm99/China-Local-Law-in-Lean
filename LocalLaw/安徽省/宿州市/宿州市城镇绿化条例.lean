import Std

/- 《宿州市城镇绿化条例》
宿州市人民代表大会常务委员会 · 索引公布日 2018-06-20，施行日 2018-06-20
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市城镇绿化条例»

/- 原文
第十三条　加强城镇公园、游园、街头绿地建设，三百米半径内应规划建设不少于一处一千平方米以上的公共绿地，五百米半径内应规划建设不少于一处五千平方米以上的游园。
-/

/- 两项公共绿地规划建设指标。公共绿地和游园分别满足半径、面积与至少一处的要求 -/
def greenSpaceTargets
    (publicDistance publicArea gardenDistance gardenArea : Nat) : Prop :=
  publicDistance ≤ 300 ∧ 1000 ≤ publicArea ∧
  gardenDistance ≤ 500 ∧ 5000 ≤ gardenArea

theorem bothGreenSpaceTargets
    (publicDistance publicArea gardenDistance gardenArea : Nat)
    (publicNearby : publicDistance ≤ 300) (publicLarge : 1000 ≤ publicArea)
    (gardenNearby : gardenDistance ≤ 500) (gardenLarge : 5000 ≤ gardenArea) :
    greenSpaceTargets publicDistance publicArea gardenDistance gardenArea :=
  ⟨publicNearby, publicLarge, gardenNearby, gardenLarge⟩

example : greenSpaceTargets 300 1000 500 5000 := by
  unfold greenSpaceTargets
  decide

example : ¬ greenSpaceTargets 300 1000 500 4999 := by
  unfold greenSpaceTargets
  decide

end LocalLaw.«安徽省».«宿州市».«宿州市城镇绿化条例»
