import Std

/- 《山西省预防和制止餐饮浪费规定》
山西省人民代表大会常务委员会 · 索引公布日 2021-01-15，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
-/

namespace LocalLaw.«山西省».«本级».«山西省预防和制止餐饮浪费规定»

/- 原文
第七条　机关、群团组织、国有企业事业单位应当在公务接待、会议、培训等公务活动中执行公务用餐规定，按照健康、节约的要求合理安排饭菜数量。推行自助餐、份餐等标准化用餐。
-/

/- 公务活动用餐安排。机关、群团组织及国有企业事业单位应执行公务用餐规定，并按健康和节约要求合理安排饭菜数量 -/
def officialMealCompliance (followsMealRules healthyQuantity economicalQuantity : Bool) : Bool :=
  followsMealRules && healthyQuantity && economicalQuantity

theorem officialMealRequiresBothQuantityStandards (healthyQuantity economicalQuantity : Bool) :
    officialMealCompliance true healthyQuantity economicalQuantity = true ↔
      healthyQuantity = true ∧ economicalQuantity = true := by
  cases healthyQuantity <;> cases economicalQuantity <;> decide

example : officialMealCompliance true true true = true := by decide
example : officialMealCompliance true true false = false := by decide

/- 原文
第十二条　职工食堂、教育机构食堂和餐饮服务经营者，应当在醒目位置设置节约用餐、适量取餐等方面的宣传标识。
-/

/- 节约用餐宣传标识。职工食堂、教育机构食堂和餐饮服务经营者应当在醒目位置设置宣传节约用餐、适量取餐等内容的标识 -/
def mealSignCompliance (conspicuous conservesFood encouragesModeratePortions : Bool) : Bool :=
  conspicuous && conservesFood && encouragesModeratePortions

theorem inconspicuousSignFailsRequirement :
    mealSignCompliance false true true = false := by decide

example : mealSignCompliance true true true = true := by decide
example : mealSignCompliance true false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省预防和制止餐饮浪费规定»
