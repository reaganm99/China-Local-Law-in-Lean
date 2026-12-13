import Std

/- 《辽宁省失业保险条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2001-07-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省失业保险条例»

/- 原文
第二十四条　职工个人或用人单位成建制跨市转移，失业保险关系随之转迁。
失业人员跨市转移的，迁出地失业保险经办机构将其享受的保险金转入迁入地，由迁入地的失业保险经办机构继续发放。
-/

/- 跨市转移的保险金经办。迁出地经办机构转入保险金，迁入地经办机构继续发放 -/
def crossCityTransferCompliance (crossCity receivingBenefits transferred continuedPayment : Bool) :
    Bool :=
  !(crossCity && receivingBenefits) || (transferred && continuedPayment)

theorem continuedPaymentRequired (transferred : Bool) :
    crossCityTransferCompliance true true transferred false = false := by
  cases transferred <;> rfl

example : crossCityTransferCompliance true true true true = true := rfl
example : crossCityTransferCompliance true true false true = false := rfl

/- 原文
第二十五条　失业人员在领取失业保险金期间和领取失业保险金期满仍未就业、符合城市居民最低生活保障条件的，由当地劳动和社会保障行政部门提出名单，经民政部门审核后，按规定享受城市居民最低生活保障待遇。
-/

/- 城市居民最低生活保障经办。在领或期满仍未就业且符合低保条件时，由当地劳动保障部门提出名单并经民政审核 -/
def minimumAssistanceProcessingComplete
    (receiving exhausted stillUnemployed eligible listed reviewed : Bool) : Bool :=
  (receiving || (exhausted && stillUnemployed)) && eligible && listed && reviewed

theorem civilAffairsReviewRequired
    (receiving exhausted stillUnemployed eligible listed : Bool) :
    minimumAssistanceProcessingComplete receiving exhausted stillUnemployed eligible listed false =
      false := by
  simp [minimumAssistanceProcessingComplete]

example : minimumAssistanceProcessingComplete false true true true true true = true := rfl
example : minimumAssistanceProcessingComplete false true false true true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省失业保险条例»
