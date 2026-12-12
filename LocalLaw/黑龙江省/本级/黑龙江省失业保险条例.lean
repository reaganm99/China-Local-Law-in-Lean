import Std

/- 《黑龙江省失业保险条例》
黑龙江省人民代表大会常务委员会 · 索引公布日 2018-04-26，施行日 2018-04-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省失业保险条例»

/- 原文
第二十四条　失业人员具备下列条件的，可以享受失业保险待遇：\
（一）单位及其个人按照规定参加失业保险1年以上并足额缴纳失业保险费的；\
（二）非因本人意愿中断就业的；\
（三）按照规定进行失业登记，并有求职要求的。\
失业人员在领取失业保险金期间，按照规定同时享受其他失业保险待遇。\
-/

/- 失业保险待遇。参保满一年并足额缴费、非自愿失业、登记且有求职要求时可以享受待遇。 -/
def benefitsEligible (months : Nat) (paid involuntary registered seeking : Bool) : Bool :=
  decide (12 ≤ months) && paid && involuntary && registered && seeking

theorem noBenefitWithoutJobSeeking (months : Nat) (paid involuntary registered : Bool) :
    benefitsEligible months paid involuntary registered false = false := by
  simp [benefitsEligible]

example : benefitsEligible 12 true true true true = true := by decide
example : benefitsEligible 11 true true true true = false := by decide

/- 原文
第二十七条　失业人员符合城市居民最低生活保障条件的，按照规定享受城市居民最低生活保障待遇。\
享受失业保险待遇期满仍未重新就业的失业人员，距法定退休年龄不足两年的，可以继续享受失业保险待遇，其领取失业保险金标准为原标准的80%，达到法定退休年龄后，停止领取失业保险金，按照规定享受养老保险待遇。\
-/

/- 待遇期满后的延续。待遇期满仍未重新就业、尚未达到法定退休年龄且距该年龄不足两年时，可以按原标准的80%继续领取。 -/
def extendedBenefitPercent (expired unemployed : Bool) (monthsToRetirement : Nat) :
    Option Nat :=
  if expired && unemployed && decide (0 < monthsToRetirement ∧ monthsToRetirement < 24)
  then some 80 else none

theorem noExtensionAtRetirement (expired unemployed : Bool) :
    extendedBenefitPercent expired unemployed 0 = none := by
  simp [extendedBenefitPercent]

example : extendedBenefitPercent true true 23 = some 80 := by decide
example : extendedBenefitPercent true true 24 = none := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省失业保险条例»
