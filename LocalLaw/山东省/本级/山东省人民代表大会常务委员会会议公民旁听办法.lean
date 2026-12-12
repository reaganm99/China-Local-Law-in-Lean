import Std

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
山东省人民代表大会常务委员会 · 索引公布日 2003-09-26
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
-/

namespace LocalLaw.«山东省».«本级».«山东省人民代表大会常务委员会会议公民旁听办法»

/- 原文
第二条　年满十八周岁、户籍在山东或者户籍不在山东但在山东居住满一年的公民，可以依照本办法的规定申请旁听省人民代表大会常务委员会会议；但是依法被限制人身自由或者被剥夺政治权利的人除外。\
-/

/- 旁听申请资格。成年且符合山东户籍或非山东户籍在山东居住满一年，并排除依法受两类限制者。 -/
def mayApplyToObserve (ageYears monthsInShandong : Nat)
    (shandongRegistration freedomRestricted politicalRightsDeprived : Bool) : Bool :=
  decide (18 ≤ ageYears) &&
    (shandongRegistration || decide (12 ≤ monthsInShandong)) &&
    !freedomRestricted && !politicalRightsDeprived

theorem nonResidentOfElevenMonthsIneligible (ageYears : Nat) :
    mayApplyToObserve ageYears 11 false false false = false := by
  by_cases adult : 18 ≤ ageYears <;> simp [mayApplyToObserve, adult]

example : mayApplyToObserve 18 12 false false false = true := by decide
example : mayApplyToObserve 30 24 true false true = false := by decide

/- 原文
第六条　公民申请旁听省人民代表大会常务委员会会议，应当于会议举行七日前持本人身份证或者其他有效证件到所在设区的市的人民代表大会常务委员会有关办事机构提出书面申请；所在设区的市的人民代表大会常务委员会有关办事机构同意后报省人民代表大会常务委员会办公厅。\
-/

/- 旁听书面申请及转报。至少提前七日持有效证件向所在设区的市人大常委会有关办事机构书面申请，机构同意后转报。 -/
def isTimelyWrittenApplication (daysBeforeMeeting : Nat)
    (validIdentification written submittedToCityOffice : Bool) : Bool :=
  decide (7 ≤ daysBeforeMeeting) && validIdentification && written && submittedToCityOffice

def meetsForwardingConditions (daysBeforeMeeting : Nat)
    (validIdentification written submittedToCityOffice cityOfficeAgrees : Bool) : Bool :=
  isTimelyWrittenApplication daysBeforeMeeting validIdentification written submittedToCityOffice &&
    cityOfficeAgrees

theorem sixDaysFailsForwardingConditions :
    meetsForwardingConditions 6 true true true true = false := by decide

example : meetsForwardingConditions 7 true true true true = true := by decide
example : meetsForwardingConditions 10 true true true false = false := by decide

end LocalLaw.«山东省».«本级».«山东省人民代表大会常务委员会会议公民旁听办法»
