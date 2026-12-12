import Std

/- 《浙江省人民代表大会常务委员会议事规则》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省人民代表大会常务委员会议事规则»

/- 原文
第十三条　常务委员会举行会议时，应当召开全体会议、分组会议，也可以根据需要召开联组会议。
全体会议和联组会议由常务委员会主任或者副主任主持。分组会议由小组召集人主持，召集人应当按照会议日程，组织对各项议程进行逐项审议。
-/

/- 常委会会议形式。举行常委会会议应召开全体会议和分组会议；根据需要可以召开联组会议。 -/
def meetingTypesCompliant (plenary grouped joint jointNeeded : Bool) : Bool :=
  plenary && grouped && (!joint || jointNeeded)

theorem groupRequiredDespiteJointMeeting (plenary jointNeeded : Bool) :
    meetingTypesCompliant plenary false true jointNeeded = false := by
  cases plenary <;> rfl

example : meetingTypesCompliant true true true true = true := rfl
example : meetingTypesCompliant true true true false = false := rfl

/- 原文
第三十三条　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其所属部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
-/

/- 常委会书面质询。会议期间五名以上组成人员联名，可以向常委会书面提出针对条文列举对象的质询案。 -/
def maySubmitQuestion (members : Nat) (inSession written listedTarget : Bool) : Bool :=
  decide (5 ≤ members) && inSession && written && listedTarget

theorem fewerThanFiveInsufficient (members : Nat) (h : members < 5)
    (inSession written listedTarget : Bool) :
    maySubmitQuestion members inSession written listedTarget = false := by
  have insufficient : ¬ 5 ≤ members := Nat.not_le_of_lt h
  simp [maySubmitQuestion, insufficient]

example : maySubmitQuestion 5 true true true = true := rfl
example : maySubmitQuestion 6 true false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省人民代表大会常务委员会议事规则»
