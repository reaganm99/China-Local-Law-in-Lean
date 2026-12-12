import Std

/- 《江苏省中小学生人身伤害事故预防与处理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
-/

namespace LocalLaw.«江苏省».«本级».«江苏省中小学生人身伤害事故预防与处理条例»

/- 原文
第二十九条　因学校教职员工在履行职务中造成学生伤害事故的，学校承担赔偿责任后，可以向有故意或者重大过失的责任人进行追偿。
-/

/- 学校赔偿后的追偿条件。职务行为造成学生伤害，学校承担赔偿责任后可向故意或重大过失的责任人追偿。 -/
def schoolRecourse (injuryCausedInDuty schoolCompensated intentional grossNegligence : Bool) : Bool :=
  injuryCausedInDuty && schoolCompensated && (intentional || grossNegligence)

theorem grossNegligenceSupportsRecourse (intentional : Bool) :
    schoolRecourse true true intentional true = true := by
  cases intentional <;> decide

example : schoolRecourse true true true false = true := by decide
example : schoolRecourse true false true true = false := by decide
example : schoolRecourse true true false false = false := by decide

/- 原文
第三十条　学生因保护他人民事权益使自己受到损害的，由侵权人承担民事责任，受益人可以给予适当补偿；没有侵权人、侵权人逃逸或者无力承担民事责任，受害人请求补偿的，受益人应当给予适当补偿。
-/

/- 受益人的强制补偿条件。学生为保护他人民事权益受损且请求补偿时，在没有侵权人、侵权人逃逸或者无力担责的情形下，受益人应适当补偿。 -/
def mandatoryCompensation
    (injuredWhileProtectingRights compensationRequested noTortfeasor fled unableToBearLiability : Bool) : Bool :=
  injuredWhileProtectingRights && compensationRequested &&
    (noTortfeasor || fled || unableToBearLiability)

theorem requestRequiredForMandatoryCompensation (injured absent fled unable : Bool) :
    mandatoryCompensation injured false absent fled unable = false := by
  cases injured <;> cases absent <;> cases fled <;> cases unable <;> decide

example : mandatoryCompensation true true false true false = true := by decide
example : mandatoryCompensation true true false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省中小学生人身伤害事故预防与处理条例»
