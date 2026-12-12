import Std

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
海口市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
-/

namespace LocalLaw.«海南省».«海口市».«海口市人民代表大会常务委员会讨论决定重大事项办法»

/- 原文
第六条　市人大常委会主任会议、市人民政府、市人民代表大会专门委员会可以依法向市人大常委会提出有关重大事项的议案或者报告；市监察委员会、市中级人民法院、市人民检察院、海口海事法院可以依法向市人大常委会提出有关重大事项的报告；市人大常委会组成人员五人以上联名，可以依法向市人大常委会提出有关重大事项的议案。
-/

/- 市人大常委会组成人员联名提出重大事项议案。达到五人以上的联名人数门槛。其他依法提出的条件另行适用。 -/
def jointMotionThreshold (members : Nat) : Prop := 5 ≤ members

theorem jointMotionThreshold_add (members additional : Nat)
    (eligible : jointMotionThreshold members) :
    jointMotionThreshold (members + additional) :=
  Nat.le_trans eligible (Nat.le_add_right members additional)

example : jointMotionThreshold 5 := by unfold jointMotionThreshold; decide
example : ¬ jointMotionThreshold 4 := by unfold jointMotionThreshold; decide

/- 原文
第九条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、海口海事法院应当在市人大常委会举行会议的十日前，将有关重大事项的议案、报告送交市人大常委会办公室。
-/

/- 列明机关送交重大事项材料。市人民政府等列明机关须至少提前十日将材料送交市人大常委会办公室。日期参数取同一日历的日序。 -/
def submissionTimely (submissionDay meetingDay : Nat) : Prop :=
  submissionDay + 10 ≤ meetingDay

theorem submissionTimely_beforeMeeting (submissionDay meetingDay : Nat)
    (timely : submissionTimely submissionDay meetingDay) :
    submissionDay ≤ meetingDay :=
  Nat.le_trans (Nat.le_add_right submissionDay 10) timely

example : submissionTimely 20 30 := by unfold submissionTimely; decide
example : ¬ submissionTimely 21 30 := by unfold submissionTimely; decide

end LocalLaw.«海南省».«海口市».«海口市人民代表大会常务委员会讨论决定重大事项办法»
