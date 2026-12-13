import Std

/- 《吕梁市城市绿化条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2022-12-13，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市城市绿化条例»

/- 原文
第二十七条　因同一个工程项目需砍伐城市大树超过两株，或移植城市大树、实施大修剪超过十株，应当在工程规划设计阶段进行专项论证，采取听证会、公示等形式，就砍伐、移植树木种类和数量、修剪程度等征求公众意见，接受社会监督。
-/

/- 同一工程项目中城市大树砍伐数量的触发条件。需砍伐超过两株时，应在工程规划设计阶段专项论证并征求公众意见。 -/
def removalTriggersReview (treeCount : Nat) : Bool :=
  decide (2 < treeCount)

theorem twoRemovalsBelowThreshold : removalTriggersReview 2 = false := by
  decide

example : removalTriggersReview 3 = true := by decide
example : removalTriggersReview 1 = false := by decide

/- 原文
第三十六条　本条例所称城市绿化规划，主要指城市绿地系统规划。
本条例所称城市绿地，包括公园绿地、防护绿地、广场用地绿地、附属绿地、区域绿地等。
本条例所称城市大树，是指除古树名木和古树后备资源外，树龄在二十年以上的城市树木，或者胸径在二十厘米以上的落叶乔木，或者株高六米（地径十八厘米以上）的常绿乔木。
-/

/- 城市大树的树龄和落叶乔木胸径认定路径。古树名木和古树后备资源均排除。对其余城市树木，树龄满二十年或属于胸径满二十厘米的落叶乔木，任一情形满足即符合所建模的认定路径。 -/
def qualifiesByAgeOrTrunk (age diameter : Nat)
    (historic reserve deciduous : Bool) : Bool :=
  !historic && !reserve &&
    (decide (20 ≤ age) || (deciduous && decide (20 ≤ diameter)))

theorem reserveTreeExcluded (age diameter : Nat) (historic deciduous : Bool) :
    qualifiesByAgeOrTrunk age diameter historic true deciduous = false := by
  cases historic <;> simp [qualifiesByAgeOrTrunk]

example : qualifiesByAgeOrTrunk 19 20 false false true = true := by decide
example : qualifiesByAgeOrTrunk 19 19 false false true = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市城市绿化条例»
