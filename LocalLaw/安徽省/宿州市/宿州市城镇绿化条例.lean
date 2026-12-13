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


/- 《宿州市城镇绿化条例》
宿州市人民代表大会常务委员会 · 索引公布日 2018-06-20，施行日 2018-06-20
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市城镇绿化条例».Extra30

/- 原文
第三十条　符合下列条件之一的树木，应当由养护管理单位或者个人申请城镇绿化行政主管部门批准后，及时砍伐、更新：
（一）发生严重病虫害已无法挽救或者自然枯死的；
（二）严重影响交通、电力、通信、建筑物及其他设施或者人身安全，且无移植价值的。
-/

/- 城镇树木砍伐、更新。符合任一条件的树木，由养护管理单位或者个人申请城镇绿化行政主管部门批准后及时砍伐、更新。 -/
def coveredTree (irrecoverablePestOrDisease naturallyDead seriousImpact hasTransplantValue : Bool) : Bool :=
  irrecoverablePestOrDisease || naturallyDead || (seriousImpact && !hasTransplantValue)

def mustTimelyFellAndRenew
    (irrecoverablePestOrDisease naturallyDead seriousImpact hasTransplantValue
      caretakerApplied greeningAuthorityApproved : Bool) : Bool :=
  coveredTree irrecoverablePestOrDisease naturallyDead seriousImpact hasTransplantValue &&
    caretakerApplied && greeningAuthorityApproved

theorem impactAloneWithTransplantValue :
    coveredTree false false true true = false := rfl

example : mustTimelyFellAndRenew false false true false true true = true := rfl
example : mustTimelyFellAndRenew false true false true true false = false := rfl
example : mustTimelyFellAndRenew true false false true true true = true := rfl

end LocalLaw.«安徽省».«宿州市».«宿州市城镇绿化条例».Extra30
