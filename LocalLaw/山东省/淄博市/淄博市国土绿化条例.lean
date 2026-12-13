import Std

/- 《淄博市国土绿化条例》
淄博市人民代表大会常务委员会 · 索引公布日 2018-09-25，施行日 2018-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市国土绿化条例»

/- 原文
第十一条　下列区域可以规划为林地:
（一）荒山、荒滩、荒坡、荒沟的宜林地;
（二）坡度25度以上的坡地、坡耕地;
（三）采矿废弃地;
（四）主要河流上游、水库周围需要建设防护林的区域。
-/

/- 可以规划为林地的区域。列举荒山等宜林地、坡度达25度的坡地或坡耕地、采矿废弃地、主要河流上游或水库周围需建防护林的区域。坡度以百分之一度计。 -/
def forestPlanningEligible (barrenSuitable slopingLand miningWaste
    designatedWaterVicinity needsShelterForest : Bool) (slopeHundredths : Nat) : Bool :=
  barrenSuitable || (slopingLand && decide (2500 ≤ slopeHundredths)) ||
    miningWaste || (designatedWaterVicinity && needsShelterForest)
theorem forestPlanningIncludesTwentyFiveDegrees :
    forestPlanningEligible false true false false false 2500 = true := by decide
example : forestPlanningEligible false false false true true 0 = true := by decide
example : forestPlanningEligible false true false true false 2499 = false := by decide

/- 原文
第十二条　市级国土绿化规划应当合理确定生态公益林和商品林的比例,其中生态公益林面积应当占森林总面积的50%以上。
-/

/- 市级国土绿化规划中的生态公益林面积下限。在森林总面积为正时，用同一面积单位比较生态公益林面积的两倍与森林总面积。 -/
def publicWelfareForestShare (publicArea totalArea : Nat) : Bool :=
  decide (0 < totalArea ∧ totalArea ≤ 2 * publicArea)
theorem roundedDownHalfFailsForestShare :
    publicWelfareForestShare 50 101 = false := by decide
example : publicWelfareForestShare 50 100 = true := by decide
example : publicWelfareForestShare 49 100 = false := by decide

/- 原文
第二十三条　部门、单位、个人的年度绿化任务由区县、乡镇人民政府下达。
部门、单位、个人应当完成年度绿化任务，除特别干旱年份或者其他不可抗力外，造林成活率应当达到85％以上。
-/

/- 年度绿化任务中的造林成活率。造林成活率通常须达到85％，特别干旱年份或其他不可抗力情形例外。以实际成活量和造林量比较比例。 -/
def annualTreeSurvival (exceptionalDrought otherForceMajeure : Bool)
    (surviving planted : Nat) : Bool :=
  exceptionalDrought || otherForceMajeure ||
    decide (0 < planted ∧ 85 * planted ≤ 100 * surviving)
theorem forceMajeureExceptsSurvivalThreshold :
    annualTreeSurvival false true 84 100 = true := by decide
example : annualTreeSurvival false false 85 100 = true := by decide
example : annualTreeSurvival false false 84 100 = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市国土绿化条例»


/- 《淄博市国土绿化条例》
淄博市人民代表大会常务委员会 · 索引公布日 2018-09-25，施行日 2018-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市国土绿化条例».Extra30

/- 原文
第三十条　生态公益林建设,以政府投资为主,吸收社会资金共同建设;商品林建设,以收益人投资为主,政府给予适当扶持。
-/

/- 生态公益林和商品林投资分工。生态公益林政府投资为主吸收社会资金，商品林收益人投资为主政府扶持 -/
def forestDevelopmentFundingModel (publicWelfareForest governmentPrimaryInvestor commercialForest beneficiaryPrimaryInvestor : Bool) : Bool :=
  (publicWelfareForest && governmentPrimaryInvestor) || (commercialForest && beneficiaryPrimaryInvestor)

theorem forestDevelopmentFundingModelBoundary :
    forestDevelopmentFundingModel true true true true = true ∧ forestDevelopmentFundingModel true false true false = false := by decide

example : forestDevelopmentFundingModel true true true true = true := by decide
example : forestDevelopmentFundingModel true false true false = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市国土绿化条例».Extra30
