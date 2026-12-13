import Std

/- 《资阳市城区机动车停车条例》
资阳市人民代表大会常务委员会 · 索引公布日 2020-10-14，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
-/

namespace LocalLaw.«四川省».«资阳市».«资阳市城区机动车停车条例»

/- 原文
第三条　机动车停车管理遵循统筹规划、同步建设、规范使用、基层协同、公众参与的原则。
-/

/- 机动车停车管理原则。用五项原则是否均获体现来检查停车管理方案。 -/
def parkingPrinciples (coordinated concurrent regulated grassroots publicParticipation : Bool) : Bool :=
  (coordinated && concurrent && regulated && grassroots) && publicParticipation

theorem publicParticipationRequired (a b c d : Bool) :
    parkingPrinciples a b c d false = false := by
  unfold parkingPrinciples
  simp

example : parkingPrinciples true true true true true = true := rfl
example : parkingPrinciples true true false true true = false := rfl

/- 原文
第二十五条　下列情形，免收机动车停车费：
（一）消防车、救护车、应急抢险车、军警车辆、执行公务的制式行政执法车辆、城市管理作业车使用道路临时停车泊位的；
（二）机动车在实施政府定价或者政府指导价的机动车停车设施停放时间不超过15分钟的；
（三）法律法规规定的其他情形。
-/

/- 停车费免收条件。法定所列车辆使用道路临时泊位、实行政府定价或指导价设施内停放不超过十五分钟、其他法定情形，任一项满足即免收。 -/
def feeExempt (listedVehicle temporaryRoadSpace governmentRate otherLegalGround : Bool)
    (minutes : Nat) : Bool :=
  (listedVehicle && temporaryRoadSpace) || (governmentRate && decide (minutes ≤ 15)) || otherLegalGround

theorem fifteenMinutesExempt : feeExempt false false true false 15 = true := rfl

example : feeExempt false false true false 16 = false := rfl
example : feeExempt true true false false 16 = true := rfl
example : feeExempt true false false false 16 = false := rfl

end LocalLaw.«四川省».«资阳市».«资阳市城区机动车停车条例»
