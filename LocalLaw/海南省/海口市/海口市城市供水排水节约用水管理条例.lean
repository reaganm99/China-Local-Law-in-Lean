import Std

/- 《海口市城市供水排水节约用水管理条例》
海口市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2018-12-10
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
-/

namespace LocalLaw.«海南省».«海口市».«海口市城市供水排水节约用水管理条例»

/- 原文
第二十九条　城市供水实行一户一表，分类计量，推行水表出户或使用智能水表。\
进户注册水表应当按规定定期校验，其正常检修、更换，由城市供水企业负责。因注册水表发生故障或者其他原因无法抄表计量的，按用户前三个月平均月用水量计量；因用户原因造成水表损坏无法抄表计量的，城市供水企业按用户前三个月平均月用水量的二倍计量。\
-/

/- 注册水表无法抄表时的计量。无法抄表时，依前三个月平均月用水量计量；因用户造成水表损坏而无法抄表的，按该平均值的二倍计量。 -/
def estimatedWaterUsage (canRead userCausedDamage : Bool) (monthlyAverage : Nat) : Option Nat :=
  if canRead then none
  else if userCausedDamage then some (2 * monthlyAverage)
  else some monthlyAverage

theorem readableMeterUsesNoEstimate (userCausedDamage : Bool) (monthlyAverage : Nat) :
    estimatedWaterUsage true userCausedDamage monthlyAverage = none := rfl

example : estimatedWaterUsage false false 15 = some 15 := by decide
example : estimatedWaterUsage false true 15 = some 30 := by decide
example : estimatedWaterUsage true false 15 ≠ some 15 := by decide

/- 原文
第四十八条　排水许可证有效期为五年，排水户需要延长排水许可证有效期的，应当在期满三十日前申请续期。\
在排水许可证有效期内需要变更排水许可内容的，应当依法重新申请领取排水许可证。\
-/

/- 排水许可证续期及许可内容变更。届满前至少三十日申请续期。有效期内需变更许可内容的，应当重新申请领取许可证。 -/
def timelyDrainageRenewal (daysBeforeExpiry : Nat) : Prop :=
  30 ≤ daysBeforeExpiry

def mustReapplyForDrainagePermit (permitInForce changeNeeded : Bool) : Bool :=
  permitInForce && changeNeeded

theorem renewalAtThirtyDaysIsTimely : timelyDrainageRenewal 30 := by
  unfold timelyDrainageRenewal
  decide

example : ¬ timelyDrainageRenewal 29 := by
  unfold timelyDrainageRenewal
  decide
example : mustReapplyForDrainagePermit true true = true := by decide
example : mustReapplyForDrainagePermit true false = false := by decide

end LocalLaw.«海南省».«海口市».«海口市城市供水排水节约用水管理条例»
