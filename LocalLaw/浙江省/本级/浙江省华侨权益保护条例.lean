import Std

/- 《浙江省华侨权益保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
-/

namespace LocalLaw.«浙江省».«本级».«浙江省华侨权益保护条例»

/- 原文
第十四条　华侨可以用货币、实物、知识产权、土地使用权、股权、有价证券以及法律、法规允许的其他方式在本省投资。
华侨以其在中国境内拥有全部资本的企业、其他经济组织的名义在本省投资的，适用国内投资及与投资有关的各项政策和规定。
-/

/- 第二款国内投资政策适用条件。华侨以其在中国境内拥有全部资本的企业或其他经济组织名义在本省投资时，适用国内投资相关政策和规定。 -/
def domesticInvestmentRuleApplies
    (investorIsOverseasChinese investingInProvince inOrganizationName organizationInChina
      ownsAllCapital : Bool) : Bool :=
  investorIsOverseasChinese && investingInProvince && inOrganizationName &&
    organizationInChina && ownsAllCapital

theorem partialOwnershipFailsDomesticInvestmentRule
    (investor inProvince inOrganizationName inChina : Bool) :
    domesticInvestmentRuleApplies investor inProvince inOrganizationName inChina false = false := by
  simp [domesticInvestmentRuleApplies]

example : domesticInvestmentRuleApplies true true true true true = true := rfl
example : domesticInvestmentRuleApplies true true true false true = false := rfl

/- 原文
第十七条　华侨从境外捐赠用于慈善活动的物资，经海关审核并符合规定的，依法减征或者免征进口关税和进口环节增值税。
华侨在本省设立的企业所发生的公益性捐赠支出，在年度利润总额百分之十二以内的部分，准予在计算应纳税所得额时扣除；超过年度利润总额百分之十二的部分，准予结转以后三年内在计算应纳税所得额时扣除。
-/

/- 第二款公益性捐赠超额部分的结转年限。华侨在本省设立的企业的公益性捐赠支出超过年度利润总额百分之十二的部分，准予结转以后三年内扣除。金额以相同非负整数单位输入，并以交叉相乘表示严格超额，不计算具体扣除金额。 -/
def excessDonationCarryforwardAllowed
    (eligibleEnterprise publicBenefitDonation : Bool)
    (annualProfit donation yearsAfter : Nat) : Prop :=
  eligibleEnterprise = true ∧ publicBenefitDonation = true ∧
    12 * annualProfit < 100 * donation ∧ 1 ≤ yearsAfter ∧ yearsAfter ≤ 3

theorem donationCarryforwardAfterThirdYearFails
    (annualProfit donation yearsAfter : Nat) (late : 4 ≤ yearsAfter) :
    ¬ excessDonationCarryforwardAllowed true true annualProfit donation yearsAfter := by
  intro allowed
  have withinWindow : yearsAfter ≤ 3 := allowed.2.2.2.2
  omega

example : excessDonationCarryforwardAllowed true true 100 13 3 := by
  unfold excessDonationCarryforwardAllowed
  decide

example : ¬ excessDonationCarryforwardAllowed true true 100 12 3 := by
  unfold excessDonationCarryforwardAllowed
  decide

end LocalLaw.«浙江省».«本级».«浙江省华侨权益保护条例»
