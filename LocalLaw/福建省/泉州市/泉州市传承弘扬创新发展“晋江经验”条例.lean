import Std

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
泉州市人民代表大会常务委员会 · 索引公布日 2026-05-29，施行日 2026-08-20
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市传承弘扬创新发展“晋江经验”条例»

/- 原文
第五十四条　市、县（市、区）人民政府及其有关部门应当建立容错纠错机制，对国家工作人员在探索创新中出现偏差、失误或者未能实现预期目标，但决策和实施程序未违反法律、法规规定，符合国家和省、市发展和改革方向，且勤勉尽责、未谋取私利、未恶意串通损害公共利益的，予以免除或者减轻责任。
-/

/- 国家工作人员在探索创新中的容错纠错。将三种结果之一、程序合法、符合发展改革方向、勤勉尽责和两项消极条件合并，结论保留免除或减轻责任的选择。 -/
def responsibilityRelief (deviation mistake missedGoal lawful aligned diligent privateGain maliciousCollusionHarmingPublic : Bool) : Bool :=
  (deviation || mistake || missedGoal) && lawful && aligned && diligent &&
    !privateGain && !maliciousCollusionHarmingPublic

theorem missedGoalQualifiesForRelief (deviation mistake : Bool) :
    responsibilityRelief deviation mistake true true true true false false = true := by
  simp [responsibilityRelief]

example : responsibilityRelief false true false true true true false false = true := by decide
example : responsibilityRelief false false true true true true true false = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市传承弘扬创新发展“晋江经验”条例»
