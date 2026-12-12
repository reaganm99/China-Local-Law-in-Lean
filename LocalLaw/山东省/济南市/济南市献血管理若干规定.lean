import Std

/- 《济南市献血管理若干规定》
济南市人民代表大会常务委员会 · 索引公布日 2001-10-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
-/

namespace LocalLaw.«山东省».«济南市».«济南市献血管理若干规定»

/- 原文
第十三条　无偿献血的公民享受法律、法规规定的临床用血优惠。
在本市无偿献血公民的父母、子女、配偶及配偶的父母在其献血之日起免费享用献血量等量的临床用血。无偿献血累计二千毫升以上（含二千毫升）的公民，本人可以终身免费享用无限量的临床用血。
免费享用临床用血的，凭《无偿献血证》、居民身份证、用血结算单据及能证明用血人与献血人之间关系的证件到原采血机构报销用血费用。
-/

/- 献血人本人终身无限量临床用血优惠。按累计无偿献血毫升数判断本人终身免费享用无限量临床用血的门槛。 -/
def lifetimeUnlimitedBenefit (unpaidDonationMl : Nat) : Bool :=
  decide (2000 ≤ unpaidDonationMl)

theorem lifetimeBenefitAtThreshold : lifetimeUnlimitedBenefit 2000 = true := by
  decide

example : lifetimeUnlimitedBenefit 2200 = true := by decide
example : lifetimeUnlimitedBenefit 1999 = false := by decide

/- 原文
第十四条　对符合下列条件之一的，由市、县（市、区）人民政府和红十字会给予表彰和奖励：
（一）献血总量累计达一千毫升以上的个人；
（二）在献血宣传、教育、动员和组织的工作中成绩显著的单位和个人；
（三）连续二年完成年度献血计划的单位；
（四）为无偿献血事业捐款十万元以上的单位和五万元以上的个人；
（五）在本市临床用血出现偏型或因重大意外事故等特殊紧急情况急需大量用血时，为抢救伤病人员无偿献血的公民。
-/

/- 无偿献血事业捐款表彰奖励。按捐款主体分别判断其为无偿献血事业捐款的金额是否符合第四项。 -/
def qualifiesForDonationAward (isUnit : Bool) (donatedYuan : Nat) : Bool :=
  decide ((if isUnit then 100000 else 50000) ≤ donatedYuan)

theorem unitAwardAtThreshold : qualifiesForDonationAward true 100000 = true := by
  decide

example : qualifiesForDonationAward false 50000 = true := by decide
example : qualifiesForDonationAward true 99999 = false := by decide
example : qualifiesForDonationAward false 49999 = false := by decide

end LocalLaw.«山东省».«济南市».«济南市献血管理若干规定»
