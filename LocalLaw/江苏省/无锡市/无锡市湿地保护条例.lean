import Std

/- 《无锡市湿地保护条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市湿地保护条例»

/- 原文
第十八条　未被认定为省级以上重要湿地，符合下列条件之一的，应当认定为市级重要湿地：
（一）面积一百公顷以上的湖泊湿地、沼泽湿地和库塘湿地；
（二）区位较为重要或者野生动植物分布较为集中的面积五十公顷以上的湖泊湿地、沼泽湿地和库塘湿地；
（三）宽度十米以上、长度十千米以上的河流湿地；
（四）重要水源涵养区、饮用或者备用水源保护区以及水土流失重点防治区等区域的湿地；
（五）其他需要列入的重要湿地。
-/

/- 市级重要湿地的认定。湖泊、沼泽和库塘适用面积条件，河流适用宽度和长度条件，特定区域和其他需要列入的情况作为独立分支，已获省级以上认定的情形排除 -/
inductive WetlandKind where
  | lakeMarshOrPond
  | river
  | other

def cityDesignationRequired (kind : WetlandKind) (areaHa widthM lengthKm : Rat)
    (provincialOrHigher importantLocation concentratedWildlife protectedArea otherNeed : Bool) :
    Bool :=
  !provincialOrHigher &&
    (protectedArea || otherNeed ||
      match kind with
      | .lakeMarshOrPond =>
          decide (100 ≤ areaHa) ||
            (decide (50 ≤ areaHa) && (importantLocation || concentratedWildlife))
      | .river => decide (10 ≤ widthM) && decide (10 ≤ lengthKm)
      | .other => false)

theorem provincialDesignationExcludesCityDesignation
    (kind : WetlandKind) (area width length : Rat)
    (location wildlife protectedArea otherNeed : Bool) :
    cityDesignationRequired kind area width length true location wildlife protectedArea otherNeed =
      false := by
  rfl

example : cityDesignationRequired .lakeMarshOrPond 50 0 0 false false true false false = true :=
  by decide
example : cityDesignationRequired .river 0 10 9 false false false false false = false :=
  by decide

/- 原文
第三十四条　在确保湿地面积不减少、生态功能不受损、湿地资源再生能力不受影响，符合湿地保护规划的前提下，可以在湿地范围内开展湿地资源利用活动。
-/

/- 湿地资源利用的四项前提。面积、生态功能、资源再生能力及保护规划各构成一项前提 -/
def wetlandResourceUsePermitted (areaPreserved ecologyPreserved regenerationPreserved
    compliesWithPlan : Bool) : Bool :=
  areaPreserved && ecologyPreserved && regenerationPreserved && compliesWithPlan

theorem impairedRegenerationBlocksResourceUse (area ecology plan : Bool) :
    wetlandResourceUsePermitted area ecology false plan = false := by
  simp [wetlandResourceUsePermitted]

example : wetlandResourceUsePermitted true true true true = true := by decide
example : wetlandResourceUsePermitted true true false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市湿地保护条例»


/- 《无锡市湿地保护条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市湿地保护条例».Extra20

/- 原文
第二十条　面积小于八公顷的湖泊湿地、沼泽湿地、库塘湿地，以及宽度十米以下、长度五千米以下的河流湿地，作为小微湿地管理。
-/

/- 小微湿地标准。湖泊沼泽库塘面积应小于八公顷；河流宽度至十米、长度至五千米均含本数。面积用平方米，长宽用米。 -/
inductive WetlandType where
  | lake (area : Nat) | marsh (area : Nat) | reservoirOrPond (area : Nat) | river (width length : Nat)
def smallWetland : WetlandType → Bool
  | .lake area | .marsh area | .reservoirOrPond area => decide (area < 80000)
  | .river width length => decide (width ≤ 10 ∧ length ≤ 5000)
theorem riverSmallWetlandBounds (width length : Nat) :
    smallWetland (.river width length) = true ↔ width ≤ 10 ∧ length ≤ 5000 := by simp [smallWetland]
example : smallWetland (.river 10 5000) = true := by decide
example : smallWetland (.river 11 5000) = false := by decide
example : smallWetland (.lake 80000) = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市湿地保护条例».Extra20
