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


/- 《运城市古堆泉水资源保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
-/

namespace LocalLaw.«山西省».«运城市».«运城市古堆泉水资源保护条例».Extra7

/- 原文
第七条　古堆泉水资源保护范围:东至新绛县与襄汾县界，南至新绛县蔡村---古堆村---尚书村---义泉村，西至新绛县蔡村---程官庄村，北至新绛县程官庄村---新绛县与襄汾县界。
-/

/- 古堆泉水资源保护范围。按方位记录原条列出的行政边界及沿线村落。 -/
inductive CompassDirection where
  | east | south | west | north
def springProtectionBoundary : CompassDirection → List String
  | .east => ["新绛县与襄汾县界"]
  | .south => ["新绛县蔡村", "古堆村", "尚书村", "义泉村"]
  | .west => ["新绛县蔡村", "程官庄村"]
  | .north => ["新绛县程官庄村", "新绛县与襄汾县界"]
theorem westBoundaryFromCaiToCheng :
    springProtectionBoundary .west = ["新绛县蔡村", "程官庄村"] := rfl
example : (springProtectionBoundary .south).length = 4 := rfl
example : (springProtectionBoundary .north).length ≠ 1 := by decide

/- 原文
第八条　古堆泉水资源重点保护区范围:东至新绛县古堆村东，南至新绛县冯古庄村，西至新绛县蔡村，北至新绛县泽掌村北。
-/

/- 古堆泉水资源重点保护区。列定重点保护区的四至。 -/
inductive KeyZoneDirection where
  | east | south | west | north
def keyZoneBoundary : KeyZoneDirection → String
  | .east => "新绛县古堆村东"
  | .south => "新绛县冯古庄村"
  | .west => "新绛县蔡村"
  | .north => "新绛县泽掌村北"
theorem keyZoneNorthOfZezhang : keyZoneBoundary .north = "新绛县泽掌村北" := rfl
example : keyZoneBoundary .south = "新绛县冯古庄村" := rfl
example : keyZoneBoundary .east ≠ keyZoneBoundary .west := by decide

end LocalLaw.«山西省».«运城市».«运城市古堆泉水资源保护条例».Extra7
