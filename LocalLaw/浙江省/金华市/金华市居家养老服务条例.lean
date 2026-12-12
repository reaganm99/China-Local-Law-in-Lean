import Std

/- 《金华市居家养老服务条例》
金华市人民代表大会常务委员会 · 索引公布日 2022-11-27，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
-/

namespace LocalLaw.«浙江省».«金华市».«金华市居家养老服务条例»

/- 原文
第十一条　乡镇（街道）应当至少配置一处居家养老服务中心用房，单处建筑面积一般不少于五百平方米。
村（社区）至少配置一处居家养老服务照料中心用房，单处建筑面积一般不少于二百平方米。
新建住宅小区应当按照每百户（不足百户的按照百户计，下同）建筑面积不少于三十平方米，且单处不少于三百平方米的标准配套建设居家养老服务用房。
已建成住宅小区按照每百户建筑面积不少于二十平方米，且单处不少于二百平方米的标准配置居家养老服务用房。
五百米服务半径内，可以集中多个住宅小区的配建指标，统一配置居家养老服务设施用房。老年人比较集中的社区应当适当提高配置标准。
-/

/- 新建住宅小区养老用房。按向上取整的百户单位计算三十平方米指标，同时校验单处三百平方米底线 -/
def newResidentialAreaOk (households totalArea smallestSiteArea : Nat) : Prop :=
  30 * ((households + 99) / 100) ≤ totalArea ∧ 300 ≤ smallestSiteArea

theorem newResidentialAreaFor901To1000 (households totalArea smallestSiteArea : Nat)
    (lower : 901 ≤ households) (upper : households ≤ 1000)
    (enoughArea : 300 ≤ totalArea) (enoughSiteArea : 300 ≤ smallestSiteArea) :
    newResidentialAreaOk households totalArea smallestSiteArea := by
  unfold newResidentialAreaOk
  constructor <;> omega

example : newResidentialAreaOk 901 300 300 := by unfold newResidentialAreaOk; decide
example : ¬ newResidentialAreaOk 1001 300 300 := by unfold newResidentialAreaOk; decide
example : ¬ newResidentialAreaOk 1000 300 299 := by unfold newResidentialAreaOk; decide

/- 原文
第十六条　市、县（市、区）人民政府应当为本市户籍、居住在本市符合条件的老年人提供下列服务：
（一）为六十五周岁以上老年人每年免费提供一次健康体检，免费提供生活方式和健康状况评估、健康指导等服务；
（二）为八十周岁以上老年人发放高龄津贴，对一百周岁以上老年人给予长寿保健补助；
（三）为经济困难且生活不能自理老年人，根据失能程度给予护理补贴或者购买护理服务；
（四）为最低生活保障、最低生活保障边缘的老年人家庭和失能或者部分失能的八十周岁以上老年人家庭给予适老化改造补助；
（五）为特困、最低生活保障、最低生活保障边缘等家庭的老年人参加城乡居民基本医疗保险、大病保险、惠民型商业补充医疗保险、长期护理保险、购买意外伤害保险提供缴费补贴；
（六）国家、省和市规定的其他服务。
市、县（市、区）人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目，提高服务标准，扩大服务保障对象范围。
-/

/- 高龄津贴和长寿保健补助。在本市户籍、本市居住和其他适用条件下，分别检验八十周岁和一百周岁的年龄门槛 -/
def seniorAllowance (localHukou localResidence otherwiseEligible : Prop) (age : Nat) : Prop :=
  localHukou ∧ localResidence ∧ otherwiseEligible ∧ 80 ≤ age

def longevitySubsidy (localHukou localResidence otherwiseEligible : Prop) (age : Nat) : Prop :=
  localHukou ∧ localResidence ∧ otherwiseEligible ∧ 100 ≤ age

theorem longevityImpliesSeniorAllowance {localHukou localResidence otherwiseEligible : Prop}
    {age : Nat} (eligible : longevitySubsidy localHukou localResidence otherwiseEligible age) :
    seniorAllowance localHukou localResidence otherwiseEligible age := by
  obtain ⟨hukou, residence, other, ageThreshold⟩ := eligible
  exact ⟨hukou, residence, other, Nat.le_trans (by decide) ageThreshold⟩

example : longevitySubsidy True True True 100 := by unfold longevitySubsidy; decide
example : ¬ longevitySubsidy True True True 99 := by unfold longevitySubsidy; decide
example : ¬ seniorAllowance True False True 80 := by unfold seniorAllowance; decide

end LocalLaw.«浙江省».«金华市».«金华市居家养老服务条例»
