import Std

/- 《天津市城镇企业职工养老保险条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
-/

namespace LocalLaw.«天津市».«天津市城镇企业职工养老保险条例»

/- 原文
第十二条　用人单位在办理工商登记注册手续之日起三十日内，必须向养老保险基金经办机构办理养老保险登记，并按照规定缴纳基本养老保险费。用人单位终止或者变更与养老保险有关事项时，应当在终止或者变更之日起三十日内，向原受理登记的养老保险基金经办机构办理注销或者变更手续。
用人单位与职工建立或者终止劳动关系时，应当及时向养老保险基金经办机构办理职工增减登记。
-/

/- 第十二条第一款登记时限。工商登记后办理初始登记，终止或变更有关事项后向原受理机构办理相应手续，均适用三十日界限。 -/
inductive RegistrationEvent where
  | initial
  | termination
  | change

def registrationComplies (event : RegistrationEvent) (elapsedDays : Nat)
    (filedWithInsuranceAgency filedWithOriginalAgency : Bool) : Bool :=
  decide (elapsedDays ≤ 30) && filedWithInsuranceAgency &&
    (match event with
     | .initial => true
     | .termination | .change => filedWithOriginalAgency)

theorem day_thirty_requires_original_agency (event : RegistrationEvent)
    (h : event ≠ .initial) (atAgency : Bool) :
    registrationComplies event 30 atAgency false = false := by
  cases event <;> simp_all [registrationComplies]

example : registrationComplies .initial 30 true false = true := by decide
example : registrationComplies .change 30 true false = false := by decide
example : registrationComplies .termination 31 true true = false := by decide

end LocalLaw.«天津市».«天津市城镇企业职工养老保险条例»


/- 《天津市城镇企业职工养老保险条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
-/

namespace LocalLaw.«天津市».«本级».«天津市城镇企业职工养老保险条例».Extra16

/- 原文
第十六条　基本养老保险个人账户储存额，每年参考银行同期城乡居民储蓄存款利率计算利息。
-/

/- 个人养老账户计息参照。每年参照同期城乡居民银行储蓄利率计算 -/
def pensionAccountAnnualInterest (basicPensionPersonalBalance annualAccrual contemporaneousResidentSavingsRateReference : Bool) : Bool :=
  basicPensionPersonalBalance && annualAccrual && contemporaneousResidentSavingsRateReference

theorem pensionAccountAnnualInterestBoundary :
    pensionAccountAnnualInterest true true true = true ∧ pensionAccountAnnualInterest true true false = false := by decide

example : pensionAccountAnnualInterest true true true = true := by decide
example : pensionAccountAnnualInterest true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市城镇企业职工养老保险条例».Extra16
