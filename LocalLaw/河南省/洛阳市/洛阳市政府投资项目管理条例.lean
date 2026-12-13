import Std

/- 《洛阳市政府投资项目管理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2013-09-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市政府投资项目管理条例»

/- 原文
第三条　政府投资项目采用直接投资、资本金注入、投资补助和贷款贴息等投资方式。
-/

/- 政府投资方式。直接投资、资本金注入、投资补助和贷款贴息属于条文明确列举的投资方式。 -/
inductive ProjectFunding where
  | directInvestment | capitalInjection | investmentGrant | loanInterestSubsidy | other

def fundingExpresslyListed : ProjectFunding → Bool
  | .directInvestment | .capitalInjection | .investmentGrant | .loanInterestSubsidy => true
  | .other => false

theorem loanInterestSubsidyIsListed :
    fundingExpresslyListed .loanInterestSubsidy = true := by decide

example : fundingExpresslyListed .capitalInjection = true := by decide
example : fundingExpresslyListed .other = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市政府投资项目管理条例»
