import Std

/- 《南京市科学技术协会条例》
南京市人民代表大会常务委员会 · 索引公布日 1998-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
-/

namespace LocalLaw.«江苏省».«南京市».«南京市科学技术协会条例»

/- 原文
第九条　科协的经费主要用于本条例和科协章　程所规定的各项事业及业务活动的开展，其经费支出应当严格执行国家有关规定，并接受有关部门的审计、检查和监督。
-/

/- 科协经费支出的合规及受监督要求。科协经费支出须执行国家有关规定，且接受有关部门审计、检查和监督。 -/
def spendingMeetsRequirements
    (followsNationalRules acceptsAudit acceptsInspection acceptsSupervision : Bool) : Bool :=
  followsNationalRules && acceptsAudit && acceptsInspection && acceptsSupervision

theorem supervisionRequiredForSpending :
    spendingMeetsRequirements true true true false = false := by decide

example : spendingMeetsRequirements true true true true = true := by decide
example : spendingMeetsRequirements false true true true = false := by decide
example : spendingMeetsRequirements true false true true = false := by decide

/- 原文
第十四条　在科协工作或在科学技术活动中做出突出贡献的团体和个人，应当给予表彰和奖励。
-/

/- 团体和个人的表彰奖励条件。团体或个人在科协工作或科学技术活动中做出突出贡献的，应得到表彰和奖励。 -/
def commendationAndRewardRequired
    (outstandingInAssociationWork outstandingInScienceAndTechnology : Bool) : Bool :=
  outstandingInAssociationWork || outstandingInScienceAndTechnology

theorem eitherContributionQualifies :
    commendationAndRewardRequired true false = true ∧
    commendationAndRewardRequired false true = true := by decide

example : commendationAndRewardRequired true true = true := by decide
example : commendationAndRewardRequired false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市科学技术协会条例»
