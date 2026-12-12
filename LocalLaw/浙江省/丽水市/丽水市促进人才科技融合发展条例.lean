import Std

/- 《丽水市促进人才科技融合发展条例》
丽水市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市促进人才科技融合发展条例»

/- 原文
第三十六条　市人才科技融合工作机构应当会同监察机关、财政、审计等部门建立健全权责明晰、措施具体、程序严密、配套完善的尽职免责容错纠错机制。
对财政性资金支持开展的科技创新项目，未取得预期成效，项目实施主体已经履行勤勉尽责义务的，经立项主管部门审核后，可以允许该项目延期或者结题，免于追究实施主体相关责任。
对有关单位或者个人推进人才科技融合发展工作未能实现预期主要目标，但是符合容错免责情形的，按照有关规定免于追责。
-/

/- 第二款，财政性资金支持项目的容错处理。科技创新项目由财政性资金支持，未取得预期成效，实施主体已勤勉尽责且经立项主管部门审核时，可以延期或结题并免于追究相关责任。 -/
def article36ToleranceAvailable
    (publicFunding technologyInnovation achievedExpectedResult diligent reviewed : Bool) : Bool :=
  publicFunding && technologyInnovation && !achievedExpectedResult && diligent && reviewed

theorem article36_expected_result_blocks_tolerance
    (publicFunding technologyInnovation diligent reviewed : Bool) :
    article36ToleranceAvailable publicFunding technologyInnovation true diligent reviewed = false := by
  simp [article36ToleranceAvailable]

example : article36ToleranceAvailable true true false true true = true := by decide
example : article36ToleranceAvailable true true false true false = false := by decide
example : article36ToleranceAvailable true false false true true = false := by decide

/- 原文
第三十七条　单位或者个人通过违法违规手段取得政府人才科技融合发展表彰、资金的，由相关主管部门取消和依法追回，五年内不得再次申请政府人才科技融合发展方面的表彰、资金；违反相关法律法规的，由主管部门依法处置。
-/

/- 首句，违法违规取得表彰或资金后的再申请限制。单位或个人通过违法违规手段取得政府人才科技融合发展表彰或资金，五年内不得再次申请该类表彰或资金。以已满年数表达期限，不计算起算日期。 -/
def article37ReapplicationBar
    (improperMeans receivedGovernmentRecognition receivedGovernmentFunding : Bool)
    (elapsedFullYears : Nat) : Bool :=
  improperMeans && (receivedGovernmentRecognition || receivedGovernmentFunding) &&
    decide (elapsedFullYears < 5)

theorem article37_five_year_boundary (recognition funding : Bool) :
    article37ReapplicationBar true recognition funding 5 = false := by
  simp [article37ReapplicationBar]

example : article37ReapplicationBar true true false 4 = true := by decide
example : article37ReapplicationBar true false true 4 = true := by decide
example : article37ReapplicationBar true false false 4 = false := by decide
example : article37ReapplicationBar false true false 4 = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市促进人才科技融合发展条例»
