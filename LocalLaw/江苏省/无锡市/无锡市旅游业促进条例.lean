import Std

/- 《无锡市旅游业促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2015-03-27，施行日 2015-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市旅游业促进条例»

/- 原文
第二十七条　旅游宾馆、饭店、景区的用水、用电、用气，应当按照价格行政主管部门规定的优惠价格执行。
-/

/- 优惠公用事业价格。列明的旅游经营场所的用水、用电、用气执行价格行政主管部门规定的优惠价格 -/
inductive TourismPremises where
  | touristHotel | touristRestaurant | scenicArea | other
inductive Utility where
  | water | electricity | gas | other

def appliesTourismPreferentialPrice : TourismPremises → Utility → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => true

theorem scenicAreaGasEligible :
    appliesTourismPreferentialPrice .scenicArea .gas = true := rfl

example : appliesTourismPreferentialPrice .touristHotel .electricity = true := rfl
example : appliesTourismPreferentialPrice .scenicArea .other = false := rfl
example : appliesTourismPreferentialPrice .other .water = false := rfl

/- 原文
第三十一条　机关、团体、企业、[事业单位](http://baike.baidu.com/view/65492.htm)等应当根据生产、工作的具体情况，并考虑职工本人意愿，统筹安排职工带薪年休假，为职工旅游休闲创造条件，促进旅游休闲消费。
-/

/- 带薪年休假安排。统筹安排应当兼顾生产工作具体情况及职工本人意愿 -/
def meetsCoordinatedLeaveRule
    (coordinated consideredWork consideredWorkerPreference : Bool) : Bool :=
  coordinated && consideredWork && consideredWorkerPreference

theorem leaveRequiresWorkerPreference (preference : Bool) :
    meetsCoordinatedLeaveRule true true preference = preference := rfl

example : meetsCoordinatedLeaveRule true true true = true := rfl
example : meetsCoordinatedLeaveRule true true false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市旅游业促进条例»
