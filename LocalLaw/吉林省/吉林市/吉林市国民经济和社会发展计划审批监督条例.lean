import Std

/- 《吉林市国民经济和社会发展计划审批监督条例》
吉林市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282e6aea71ce
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市国民经济和社会发展计划审批监督条例»

/- 原文
第十四条　在市人民代表大会会议期间，市人民代表大会代表可以就国民经济和社会发展计划及计划执行中的有关问题提出询问，受询问的市人民政府及有关部门须在会议期间给予说明；代表十人以上联名，可以就计划及计划执行中的有关问题提出书面质询案，受质询的市人民政府及有关部门必须在会议期间给予答复。
-/

/- 大会会议期间的书面质询。关于计划或其执行的问题，由十名以上代表联名提出书面质询案时，受质询机关须在会议期间答复。 -/
def meetingReplyRequired (duringMeeting planRelated written : Bool) (signatories : Nat) : Bool :=
  duringMeeting && planRelated && written && decide (10 ≤ signatories)

theorem writtenInterpellationRequiresMeetingReply (signatories : Nat) (h : 10 ≤ signatories) :
    meetingReplyRequired true true true signatories = true := by
  simp [meetingReplyRequired, h]

example : meetingReplyRequired true true true 10 = true := by decide
example : meetingReplyRequired true true true 9 = false := by decide
example : meetingReplyRequired false true true 12 = false := by decide

/- 原文
第二十一条　市人民政府在年度国民经济和社会发展计划执行过程中，有下列情况之一的，应当按照法定程序提出调整：
(一)主要计划指标需要调整的；
(二)关系本市国民经济全局的重点建设项目，需要推迟或者取消的；
(三)使用地方财力新安排重大建设项目的；
(四)需要新增加指令性计划指标或者关系本市国民经济全局的重点建设项目的；
(五)其他重大事项需要调整的。
-/

/- 年度计划执行过程中的调整。五类调整事由任一出现，市人民政府应依法提出调整。第二项和第四项中的重点项目均以关系全市国民经济全局为前提。 -/
def annualAdjustmentRequired (duringExecution mainIndicatorChange postponeOrCancelCitywideKeyProject
    newMajorProjectUsingLocalFunds newMandatoryIndicator newCitywideKeyProject otherMajorChange : Bool) : Bool :=
  duringExecution && (mainIndicatorChange || postponeOrCancelCitywideKeyProject ||
    newMajorProjectUsingLocalFunds || newMandatoryIndicator || newCitywideKeyProject || otherMajorChange)

theorem addingCitywideKeyProjectTriggersAdjustment :
    annualAdjustmentRequired true false false false false true false = true := by decide

example : annualAdjustmentRequired true false false true false false false = true := by decide
example : annualAdjustmentRequired true false false false false false false = false := by decide
example : annualAdjustmentRequired false true false false false false false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市国民经济和社会发展计划审批监督条例»
