import Std

/- 《河北省先进制造业发展促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-03-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
-/

namespace LocalLaw.«河北省».«本级».«河北省先进制造业发展促进条例»

/- 原文
第八条　先进制造业发展相关规划应当符合国家战略对河北的功能定位，与本级国民经济和社会发展规划、国土空间规划、专项规划、区域规划等相衔接。
-/

/- 先进制造业发展相关规划。同时符合国家战略对河北的功能定位并衔接本级有关规划 -/
def manufacturingPlanAligned (strategicFit economic landSpace special regional : Bool) : Bool :=
  strategicFit && economic && landSpace && special && regional

theorem plansRequireSpatialAlignment (strategicFit economic special regional : Bool) :
    manufacturingPlanAligned strategicFit economic false special regional = false := by
  cases strategicFit <;> cases economic <;> rfl

example : manufacturingPlanAligned true true true true true = true := by decide
example : manufacturingPlanAligned true true true true false = false := by decide

/- 原文
第五十八条　鼓励各级人民政府及有关部门在法治框架内探索促进先进制造业发展的原创性、差异化政策措施。
对创新、探索中出现失误或者偏差、未达到预期效果，但是符合改革方向、决策程序符合规定，未谋取不正当利益的，依照有关规定予以免责或者减轻责任。
建立健全以尽职合规责任豁免为核心的政府投资基金容错机制，完善免责认定标准和流程，对基金运作中因先行先试、不可抗力等导致投资损失、未达预期目标等情形，基金管理机构及其管理人员尽到相应职责，无主观恶意、无违反法律法规、无监管缺失、无谋取不正当利益等行为，依照有关规定予以免责或者减轻责任。
-/

/- 第二款创新探索中的责任处理。在有失误或偏差且未达预期效果的情形下，须同时符合改革方向、决策程序合规且未谋取不正当利益，依有关规定免责或减轻责任 -/
def experimentationReliefConditions
    (mistakeOrDeviation missedExpectedResult reformAligned properProcedure improperBenefit : Bool) :
    Bool :=
  mistakeOrDeviation && missedExpectedResult && reformAligned && properProcedure && !improperBenefit

theorem improperBenefitBarsRelief (mistakeOrDeviation missedExpectedResult reformAligned
    properProcedure : Bool) :
    experimentationReliefConditions mistakeOrDeviation missedExpectedResult reformAligned
      properProcedure true = false := by
  cases mistakeOrDeviation <;> cases missedExpectedResult <;> cases reformAligned <;>
    cases properProcedure <;> rfl

example : experimentationReliefConditions true true true true false = true := by decide
example : experimentationReliefConditions true true true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省先进制造业发展促进条例»
