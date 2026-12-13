import Std

/- 《大连市促进科技中介服务发展条例》
大连市人民代表大会常务委员会 · 索引公布日 2006-09-28，施行日 2007-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市促进科技中介服务发展条例»

/- 原文
第十七条　科技中介服务费的支付，可以一次或者分期摊入成本，其中属于事业单位的可以在事业费支出中列支。
-/

/- 科技中介服务费的允许列支方式。可以一次或分期摊入成本，事业单位还可在事业费支出中列支 -/
inductive IntermediaryFeeAccounting
  | costOneTime
  | costInInstallments
  | institutionalExpenditure

def feeAccountingAllowed (isPublicInstitution : Bool) :
    IntermediaryFeeAccounting → Bool
  | .costOneTime => true
  | .costInInstallments => true
  | .institutionalExpenditure => isPublicInstitution

theorem institutionalExpenditureIffPublicInstitution (institution : Bool) :
    feeAccountingAllowed institution .institutionalExpenditure = true ↔
      institution = true := by
  rfl

example : feeAccountingAllowed true .institutionalExpenditure = true := by decide
example : feeAccountingAllowed false .institutionalExpenditure = false := by decide
example : feeAccountingAllowed false .costInInstallments = true := by decide

/- 原文
第二十三条　在促进科技中介服务发展和科技中介服务中做出突出贡献的单位和个人，由政府或者科技行政部门给予奖励。\
-/

/- 突出贡献的奖励。单位或个人在发展或服务中作出突出贡献时，由政府或科技行政部门给予奖励 -/
def technologyServiceAward (outstandingContribution governmentAwards
    scienceAndTechnologyDepartmentAwards : Bool) : Bool :=
  outstandingContribution && (governmentAwards || scienceAndTechnologyDepartmentAwards)

theorem awardFromDesignatedAuthorityRequiresContribution (contribution gov department : Bool)
    (awarded : technologyServiceAward contribution gov department = true) :
    contribution = true := by
  cases contribution
  · simp [technologyServiceAward] at awarded
  · rfl

example : technologyServiceAward true false true = true := by decide
example : technologyServiceAward false true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市促进科技中介服务发展条例»
