import Std

/- 《扬州市河道管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2022-12-08
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市河道管理条例»

/- 原文
第二十五条　建设项目经批准后，建设单位应当将施工方案报送水行政主管部门，并接受检查监督。确需跨汛期施工的，施工方案中应当包含度汛方案。施工围堰或者临时阻水堤坝影响防汛安全的，建设单位应当按照防汛指挥机构的决定落实处置措施。
市管河道建设项目批准后，除由市水行政主管部门直接监督管理的外，按照属地管理原则，由县（市、区）水行政主管部门、管理委员会负责监督管理。
-/

/- 第二十五条第一款施工方案与防汛措施。建设项目获批后应报送施工方案并接受监督；确需跨汛期施工时应纳入度汛方案，临时设施影响防汛安全时应按防汛指挥机构决定落实处置 -/
def approvedProjectConstructionCompliant
    (submittedPlan acceptsOversight crossesFloodSeason includesFloodPlan
      impairsFloodSafety followsResponseDecision : Bool) : Bool :=
  submittedPlan && acceptsOversight &&
    (!crossesFloodSeason || includesFloodPlan) &&
    (!impairsFloodSafety || followsResponseDecision)

theorem crossSeasonRequiresFloodPlan
    (submittedPlan acceptsOversight impairsFloodSafety followsResponseDecision : Bool) :
    approvedProjectConstructionCompliant submittedPlan acceptsOversight true false
      impairsFloodSafety followsResponseDecision = false := by
  simp [approvedProjectConstructionCompliant]

example : approvedProjectConstructionCompliant true true true true true true = true := by decide
example : approvedProjectConstructionCompliant true true false false true false = false := by decide

/- 原文
第三十一条　违反本条例第二十四条第二款、第三款规定，由水行政主管部门责令停止违法行为，限期补办手续；逾期不补办或者补办未被批准的，责令限期拆除；逾期不拆除的，强行拆除，并处一万元以上十万元以下罚款。
虽经水行政主管部门同意，但未按照要求修建建设项目的，由水行政主管部门依据职权，责令限期改正，按照情节轻重，处一万元以上十万元以下罚款。
-/

/- 第三十一条第一款强行拆除及罚款。违反第二十四条第二、三款相关规定的案件，经限期补办仍逾期未补或补办未获批准，进而逾期不拆除的，适用强行拆除并处一万元以上十万元以下罚款 -/
def forcedRemovalWithFineFits
    (lateFiling filingDenied lateRemoval : Bool) (fineYuan : Nat) : Bool :=
  (lateFiling || filingDenied) && lateRemoval &&
    decide (10000 ≤ fineYuan ∧ fineYuan ≤ 100000)

theorem lateFilingAndRemovalAllowBothEndpoints (filingDenied : Bool) :
    forcedRemovalWithFineFits true filingDenied true 10000 = true ∧
      forcedRemovalWithFineFits true filingDenied true 100000 = true := by
  cases filingDenied <;> decide

example : forcedRemovalWithFineFits false true true 50000 = true := by decide
example : forcedRemovalWithFineFits true false true 100001 = false := by decide
example : forcedRemovalWithFineFits true false false 50000 = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市河道管理条例»


/- 《扬州市河道管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2022-12-08
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市河道管理条例».Extra40

/- 原文
第四十条　本条例所称市中心城区以扬州市国土空间规划确定的范围为准。
-/

/- 中心城区空间范围。条例所用市中心城区以扬州国土空间规划确定的范围为准 -/
def cityCenterPlanningReference (yangzhouSpatialPlan indicatesCentralUrbanArea : Bool) : Bool :=
  yangzhouSpatialPlan && indicatesCentralUrbanArea

theorem cityCenterPlanningReferenceBoundary :
    cityCenterPlanningReference true true = true ∧ cityCenterPlanningReference true false = false := by decide

example : cityCenterPlanningReference true true = true := by decide
example : cityCenterPlanningReference true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市河道管理条例».Extra40
