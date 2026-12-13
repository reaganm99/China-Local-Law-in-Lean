import Std

/- 《包头市城镇开发边界管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2019-10-24，施行日 2019-12-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城镇开发边界管理条例»

/- 原文
第三条　本条例所称城镇开发边界，是指城镇可以集中开发建设的地域空间边界，为一条或多条闭合的曲线，是城镇集中开发建设的空间发展控制线。
城镇开发边界包括城市、镇以及经依法批准设立的各类独立开发区（工业园区）的开发边界。
-/

/- 城镇开发边界的几何和主体范围。边界由一条或多条闭合曲线组成，涵盖城市、镇以及经依法批准设立的各类独立开发区和工业园区。 -/
inductive BoundaryArea where
  | city
  | town
  | independentZone (lawfullyEstablished : Bool)

def boundaryShapeAndArea (area : BoundaryArea) (curveCount : Nat)
    (allCurvesClosed : Bool) : Bool :=
  (0 < curveCount) && allCurvesClosed &&
    (match area with
      | .city | .town => true
      | .independentZone lawfullyEstablished => lawfullyEstablished)

theorem unapproved_independent_zone_outside_boundary_definition
    (curveCount : Nat) (allCurvesClosed : Bool) :
    boundaryShapeAndArea (.independentZone false) curveCount allCurvesClosed = false := by
  simp [boundaryShapeAndArea]

example : boundaryShapeAndArea (.independentZone true) 2 true = true := by decide
example : boundaryShapeAndArea .town 0 true = false := by decide

/- 原文
第九条　城镇开发边界划定应当根据城镇发展特征、趋势，分析资源环境承载力和容量，科学预测城镇规模；应当评价国土空间城镇开发适宜程度，确定城镇开发适宜区域；应当分析城市用地现状，确定城镇未来拓展方向和结构。
-/

/- 城镇开发边界划定的分析、评价和确定工作。划定应结合发展特征和趋势，分析资源环境承载力与容量并预测规模，评价开发适宜程度并确定适宜区域，分析用地现状并确定未来拓展方向和结构。 -/
def delineationComplies
    (developmentConsidered capacityAnalyzed scalePredicted suitabilityEvaluated
      suitableAreasDetermined currentLandUseAnalyzed expansionDetermined : Bool) : Bool :=
  developmentConsidered && capacityAnalyzed && scalePredicted && suitabilityEvaluated &&
    suitableAreasDetermined && currentLandUseAnalyzed && expansionDetermined

theorem missing_suitability_evaluation_precludes_delineation_compliance
    (developmentConsidered capacityAnalyzed scalePredicted suitableAreasDetermined
      currentLandUseAnalyzed expansionDetermined : Bool) :
    delineationComplies developmentConsidered capacityAnalyzed scalePredicted false
      suitableAreasDetermined currentLandUseAnalyzed expansionDetermined = false := by
  simp [delineationComplies]

example : delineationComplies true true true true true true true = true := by decide
example : delineationComplies true true true true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市城镇开发边界管理条例»
