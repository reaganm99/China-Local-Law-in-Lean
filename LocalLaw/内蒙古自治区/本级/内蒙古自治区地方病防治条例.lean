import Std

/- 《内蒙古自治区地方病防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区地方病防治条例»

/- 原文
第十八条　经自治区人民政府卫生健康主管部门认定，自治区人民政府批准，应当对不适宜人群生存的地方病病区居民，采取移民等特殊措施。
-/

/- 第十八条行政认定及批准。对不适宜人群生存的病区居民采取特殊措施的义务以卫生健康主管部门认定及自治区人民政府批准为条件 -/
def article18RequiresSpecialMeasures
    (unsuitableArea resident recognizedByHealthAuthority approvedByGovernment : Bool) : Bool :=
  unsuitableArea && resident && recognizedByHealthAuthority && approvedByGovernment

theorem specialMeasuresRequireRecognitionAndApproval
    (u r h g : Bool) (required : article18RequiresSpecialMeasures u r h g = true) :
    h = true ∧ g = true := by
  cases h <;> cases g <;> simp_all [article18RequiresSpecialMeasures]

example : article18RequiresSpecialMeasures true true true true = true := by decide
example : article18RequiresSpecialMeasures true true true false = false := by decide

/- 原文
第二十三条　违反本条例规定的行为，《中华人民共和国传染病防治法》《食盐加碘消除碘缺乏危害管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 第二十三条处罚依据。有违反条例的行为且国家有关法律法规已有具体处罚规定时从其规定 -/
def article23RefersToNationalPenalty
    (violatesRegulation specificNationalPenalty : Bool) : Bool :=
  violatesRegulation && specificNationalPenalty

theorem nationalPenaltyRuleReferralRequiresViolation (violatesRegulation : Bool)
    (h : article23RefersToNationalPenalty violatesRegulation true = true) :
    violatesRegulation = true := by
  simpa [article23RefersToNationalPenalty] using h

example : article23RefersToNationalPenalty true true = true := by decide
example : article23RefersToNationalPenalty false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区地方病防治条例»
