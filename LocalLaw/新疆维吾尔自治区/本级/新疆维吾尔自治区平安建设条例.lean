import Std

/- 《新疆维吾尔自治区平安建设条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区平安建设条例»

/- 原文
第四十四条　自治区平安建设组织协调机构定期开展平安州（市、地）、县（市、区）和优秀平安州（市、地）、县（市、区）、乡镇（街道）创建命名表彰工作，获得自治区优秀平安创建命名表彰的，每年年底可获得一次性奖励，具体办法由自治区人民政府制定。
各州（市、地）、县（市、区）应当结合实际，制定本辖区平安创建表彰奖励办法，开展相应创建表彰工作。
-/

/- 第四十四条第一款，自治区优秀平安创建奖励。获得自治区优秀平安创建命名表彰的，每年年底可获一次性奖励；以当年尚未领取表示一次性限制。 -/
def eligibleForAnnualAward (regionalExcellentAward yearEnd alreadyPaidThisYear : Bool) : Bool :=
  regionalExcellentAward && yearEnd && !alreadyPaidThisYear

theorem repeat_annual_award_excluded :
    eligibleForAnnualAward true true true = false := rfl

example : eligibleForAnnualAward true true false = true := rfl
example : eligibleForAnnualAward false true false = false := rfl

/- 原文
第五十五条　被一票否决处理的地方、部门和单位对否决决定不服，或者其上级主管部门有不同意见的，可以向作出否决决定机构的上一级平安建设组织协调机构提出申诉。受理申诉的机构应当在接到申诉的30日内复查完毕，作出是否变更否决的决定，并予以答复。复查期间否决决定暂不执行。对复查决定仍然不服的，由受理申诉的机构根据内容分别提交同级党委或者人民政府作出最后决定。
-/

/- 第五十五条，申诉的复查与答复。受理机构须在接到申诉后三十日内复查完毕、作出是否变更的决定并答复，复查期间原否决决定暂不执行。 -/
def appealReviewCompliant
    (daysSinceReceipt : Nat)
    (reviewComplete decisionMade replyGiven executedDuringReview : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 30) && reviewComplete &&
    decisionMade && replyGiven && !executedDuringReview

theorem decision_without_reply_insufficient :
    appealReviewCompliant 30 true true false false = false := by decide

example : appealReviewCompliant 30 true true true false = true := by decide
example : appealReviewCompliant 31 true true true false = false := by decide
example : appealReviewCompliant 25 true true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区平安建设条例»
