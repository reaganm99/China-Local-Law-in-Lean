import Std

/- 《金华市制定地方性法规条例》
金华市人民代表大会 · 索引公布日 2016-04-14
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
-/

namespace LocalLaw.«浙江省».«金华市».«金华市制定地方性法规条例»

/- 原文
第二十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行五日前将地方性法规草案及有关材料发给常务委员会组成人员。
常务委员会会议审议地方性法规草案时，应当邀请有关的市人大代表列席会议；可以邀请相关领域的全国、省人民代表大会代表列席会议；可以组织公民旁听。
-/

/- 常委会会议审议。列入议程且无特殊情况时须提前至少五日分发；审议时须邀请有关市人大代表。 -/
def article29DeliveryOK (onAgenda specialCase sentToMembers : Bool)
    (daysBeforeMeeting : Nat) : Bool :=
  !onAgenda || specialCase || (sentToMembers && decide (5 ≤ daysBeforeMeeting))

def article29MustInviteCityRepresentatives (draftUnderReview : Bool) : Bool :=
  draftUnderReview

theorem ordinary_four_day_delivery_fails :
    article29DeliveryOK true false true 4 = false := by decide

example : article29DeliveryOK true false true 5 = true := by decide
example : article29DeliveryOK true false false 7 = false := by decide
example : article29DeliveryOK true true false 0 = true := by decide
example : article29MustInviteCityRepresentatives true = true := by decide

/- 原文
第三十一条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 常委会一次审议。调整事项比较单一或只作部分修改，各方面意见比较一致，并由主任会议决定时，可以一次审议后表决。 -/
def article31SingleReviewAllowed (narrowIssue partialAmendment broadAgreement
    directorsApproved : Bool) : Bool :=
  (narrowIssue || partialAmendment) && broadAgreement && directorsApproved

def article31HearReviewReport (singleReview legalCommitteeIsSponsor : Bool) : Bool :=
  singleReview && !legalCommitteeIsSponsor

theorem disagreement_blocks_single_review (narrowIssue partialAmendment : Bool) :
    article31SingleReviewAllowed narrowIssue partialAmendment false true = false := by
  cases narrowIssue <;> cases partialAmendment <;> decide

example : article31SingleReviewAllowed false true true true = true := by decide
example : article31SingleReviewAllowed true false true false = false := by decide
example : article31HearReviewReport true true = false := by decide
example : article31HearReviewReport true false = true := by decide

end LocalLaw.«浙江省».«金华市».«金华市制定地方性法规条例»
