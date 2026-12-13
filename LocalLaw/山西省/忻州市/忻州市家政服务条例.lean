import Std

/- 《忻州市家政服务条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市家政服务条例»

/- 原文
第三条　本条例所称家政服务，是指以家庭为服务对象，由家政服务机构指派、介绍或者家政服务消费者自行雇用的家政服务人员进入消费者住所或者在消费者指定场所提供照护、保洁、烹饪等满足家庭日常生活需求的有偿服务活动。
-/

/- 家政服务的定义。以家庭为对象，在消费者住所或其指定场所提供满足家庭日常需求的有偿服务，人员由机构指派、介绍或者由消费者自行雇用 -/
def isDomesticService
    (family dailyNeeds paid assigned introduced directlyHired residence designated : Bool) :
    Bool :=
  family && dailyNeeds && paid && (assigned || introduced || directlyHired) &&
    (residence || designated)

theorem directHireAtDesignatedPlaceQualifies :
    isDomesticService true true true false false true false true = true := by decide

theorem unpaidDomesticServiceExcluded
    (family dailyNeeds assigned introduced directlyHired residence designated : Bool) :
    isDomesticService family dailyNeeds false assigned introduced directlyHired residence designated =
      false := by
  cases family <;> cases dailyNeeds <;> rfl

example : isDomesticService true true true false true false true false = true := by decide
example : isDomesticService true true true false true false false false = false := by decide
example : isDomesticService true true false true false false true false = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市家政服务条例»
