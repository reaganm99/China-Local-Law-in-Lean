import Std

/- 《内蒙古自治区劳动保障监察条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2010-03-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区劳动保障监察条例»

/- 原文
第七条　任何组织或者个人对违反劳动保障法律、法规或者国家其他有关规定的行为，有权向劳动保障行政部门举报。
劳动保障行政部门应当为举报人保密；对举报属实，为查处重大违反劳动保障法律、法规或者国家其他有关规定的行为提供主要线索和证据的举报人，给予奖励。
-/

/- 举报奖励。举报属实，且为查处重大违法行为提供主要线索和证据的，给予奖励。 -/
def reportQualifiesForReward (substantiated majorViolation mainClues evidence : Bool) : Bool :=
  substantiated && majorViolation && mainClues && evidence

theorem substantiatedReportWithMainEvidenceQualifies :
    reportQualifiesForReward true true true true = true := by decide

example : reportQualifiesForReward true true true true = true := by decide
example : reportQualifiesForReward true false true true = false := by decide
example : reportQualifiesForReward true true true false = false := by decide

/- 原文
第二十二条　劳动者与用人单位就克扣或者无故拖欠工资报酬的具体数额、实际支付工资低于当地最低工资标准的差额或者经济补偿的具体标准存在争议的，用人单位负有提供有关支付凭证等证据的义务。
用人单位拒绝提供或者逾期不能提供证据的，劳动保障行政部门可以根据劳动者投诉时提供的材料及其他有关证据认定事实，责令用人单位限期支付；用人单位逾期不支付的，责令用人单位按照应付金额百分之五十以上一倍以下的标准计算，向劳动者加付赔偿金。
-/

/- 责令限期支付后逾期未支付的加付赔偿金。加付赔偿金按应付金额的百分之五十以上、一倍以下计算。用相同货币单位比较。 -/
def compensationMeetsRule (orderedAndOverdue : Bool) (amountDue additionalAmount : Nat) : Bool :=
  orderedAndOverdue && decide (amountDue ≤ 2 * additionalAmount ∧ additionalAmount ≤ amountDue)

theorem compensationEndpointsIncluded :
    compensationMeetsRule true 200 100 = true ∧
    compensationMeetsRule true 200 200 = true := by decide

example : compensationMeetsRule true 200 150 = true := by decide
example : compensationMeetsRule true 200 99 = false := by decide
example : compensationMeetsRule true 200 201 = false := by decide
example : compensationMeetsRule false 200 150 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区劳动保障监察条例»
