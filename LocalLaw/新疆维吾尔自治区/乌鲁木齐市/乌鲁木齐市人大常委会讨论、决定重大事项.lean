import Std

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d6b93c2a52c3f
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市人大常委会讨论、决定重大事项»

/- 原文
第九条　市人大常委会闭会期间急需处理的重大事项，可由常委会主任会议讨论，向有关部门提出处理意见，并由主任会议向下次常委会会议报告，由常委会确认。
-/

/- 常委会闭会期间急需处理的重大事项。主任会议可讨论并提出处理意见，向下次常委会会议报告，由常委会确认。 -/
def mayDiscuss (majorIssue inRecess urgent : Bool) : Bool :=
  majorIssue && inRecess && urgent

def followUpCompleted (reportedNextMeeting confirmedByStandingCommittee : Bool) : Bool :=
  reportedNextMeeting && confirmedByStandingCommittee

theorem recessAloneIsInsufficient (majorIssue : Bool) :
    mayDiscuss majorIssue true false = false := by
  cases majorIssue <;> rfl

example : mayDiscuss true true true = true := rfl
example : mayDiscuss false true true = false := rfl
example : followUpCompleted true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市人大常委会讨论、决定重大事项»
