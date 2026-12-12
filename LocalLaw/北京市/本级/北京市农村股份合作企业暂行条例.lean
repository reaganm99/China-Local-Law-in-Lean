import Std

/-
《北京市农村股份合作企业暂行条例》 · 1996年9月6日通过，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
-/

namespace LocalLaw.«北京市».«农村股份合作企业»

/- 原文
第七条　农村股份合作企业不得向负无限责任的经济组织投资。向其他经济组织投资的，其投资总额不得超过本企业净资产的百分之五十；在投资后，接受被投资经济组织以利润转增的资本，其增加额不包括在内。

农村股份合作企业向其他经济组织投资、为合作股东或者他人提供经济担保，必须由理事会决定。
-/

-- 仅形式化对外投资的对象、投资上限及理事会决定。投资额不计投资后以被投资组织利润转增的资本。
@[reducible]
def investmentMeetsArticle
    (netAssets countedInvestment : Nat) (unlimitedLiability boardDecided : Bool) : Prop :=
  unlimitedLiability = false ∧ 2 * countedInvestment ≤ netAssets ∧ boardDecided = true

theorem investmentCapWithBoardDecision (netAssets countedInvestment : Nat) :
    investmentMeetsArticle netAssets countedInvestment false true ↔
      countedInvestment ≤ netAssets / 2 := by
  simp only [investmentMeetsArticle, and_true, true_and]
  omega

example : investmentMeetsArticle 101 50 false true := by decide
example : ¬ investmentMeetsArticle 101 51 false true := by decide
example : ¬ investmentMeetsArticle 100 50 true true := by decide
example : ¬ investmentMeetsArticle 100 50 false false := by decide

end LocalLaw.«北京市».«农村股份合作企业»
