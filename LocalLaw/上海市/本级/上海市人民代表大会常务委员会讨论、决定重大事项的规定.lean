import Std

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
上海市人民代表大会常务委员会 · 索引公布日 2002-04-09
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
-/

namespace LocalLaw.«上海市».«上海市人民代表大会常务委员会讨论、决定重大事项的规定»

/- 原文
第七条　拟提请市人大常委会审议并作决议、决定或者向市人大常委会报告的重大事项，一般应当在每年年初提出议题。
市人民政府、市高级人民法院、市人民检察院临时提出的重大事项议案或者报告，应当在市人大常委会主任会议举行的三日以前送交市人大常委会办公厅。
-/

/- 第二款。市人民政府、市高级人民法院、市人民检察院临时提出重大事项议案或报告，须至少提前三日送交市人大常委会办公厅。 -/
def temporarySubmissionTimely (daysBeforeMeeting : Nat) : Prop :=
  3 ≤ daysBeforeMeeting

theorem short_notice_fails_temporary_submission_rule (daysBeforeMeeting : Nat)
    (h : daysBeforeMeeting < 3) : ¬ temporarySubmissionTimely daysBeforeMeeting :=
  Nat.not_le_of_gt h

example : temporarySubmissionTimely 3 := by
  unfold temporarySubmissionTimely
  decide

example : ¬ temporarySubmissionTimely 2 := by
  unfold temporarySubmissionTimely
  decide

end LocalLaw.«上海市».«上海市人民代表大会常务委员会讨论、决定重大事项的规定»
