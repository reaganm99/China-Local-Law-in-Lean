import Std

/- 《运城市古堆泉水资源保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
-/

namespace LocalLaw.«山西省».«运城市».«运城市古堆泉水资源保护条例»

/- 原文
第十条　古堆泉取水实行总量控制，不得超过省人民政府水行政主管部门确定的可开采总量，并应当符合井点总体布局和取水层位的要求。
-/

/- 取水合规的三个条件。取水总量不得超过省水行政主管部门确定的可开采总量，且须符合井点总体布局和取水层位 -/
def withdrawalMeetsArticleTen (aggregate provincialCap : Nat) (layout layer : Bool) : Bool :=
  decide (aggregate ≤ provincialCap) && layout && layer

theorem capEqualityWithLayoutAndLayer (cap : Nat) :
    withdrawalMeetsArticleTen cap cap true true = true := by
  simp [withdrawalMeetsArticleTen]

example : withdrawalMeetsArticleTen 12 12 true true = true := by decide
example : withdrawalMeetsArticleTen 13 12 true true = false := by decide
example : withdrawalMeetsArticleTen 10 12 false true = false := by decide
example : withdrawalMeetsArticleTen 10 12 true false = false := by decide

/- 原文
第十一条　市、新绛县人民政府水行政主管部门应当结合古堆泉水资源变化情况和利用状况，依法对古堆泉水资源保护范围内取得取水权的单位和个人取水量进行调整。
-/

/- 取水量调整的对象和考虑因素。市、新绛县水行政主管部门调整保护范围内已取得取水权的单位或个人的取水量，须兼顾资源变化与利用状况 -/
def withdrawalAdjustableUnderArticleEleven (withinProtectionArea hasWithdrawalRight : Bool) :
    Bool :=
  withinProtectionArea && hasWithdrawalRight

def adjustmentFactorsCovered (resourceChanges useStatus : Bool) : Bool :=
  resourceChanges && useStatus

theorem considerationRequiresUseStatus (resourceChanges : Bool) :
    adjustmentFactorsCovered resourceChanges false = false := by
  simp [adjustmentFactorsCovered]

example : withdrawalAdjustableUnderArticleEleven true true = true := by decide
example : withdrawalAdjustableUnderArticleEleven true false = false := by decide
example : adjustmentFactorsCovered true true = true := by decide
example : adjustmentFactorsCovered false true = false := by decide

end LocalLaw.«山西省».«运城市».«运城市古堆泉水资源保护条例»
