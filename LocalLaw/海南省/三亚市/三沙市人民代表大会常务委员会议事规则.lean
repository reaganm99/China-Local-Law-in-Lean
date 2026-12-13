import Std

/- 《三沙市人民代表大会常务委员会议事规则》
三亚市人民代表大会常务委员会 · 索引公布日 2026-06-25，施行日 2026-06-25
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
-/

namespace LocalLaw.«海南省».«三亚市».«三沙市人民代表大会常务委员会议事规则»

/- 原文
第十条　在常务委员会议事过程中，属于国家机密和不宜公开的问题，与会人员须遵守保密规则。
-/

/- 与会人员的议事保密义务。常委会议事时，国家机密和不宜公开的问题触发与会人员遵守保密规则的义务。 -/
def meetingConfidentialityDuty (attendee inDeliberation stateSecret unsuitableForPublication : Bool) : Bool :=
  attendee && inDeliberation && (stateSecret || unsuitableForPublication)

theorem nonPublicQuestionTriggersDuty :
    meetingConfidentialityDuty true true false true = true := by decide

example : meetingConfidentialityDuty true true true false = true := by decide
example : meetingConfidentialityDuty true true false false = false := by decide

/- 原文
第三十八条　交付表决的议案，如果有相关修正案的，先表决修正案。
-/

/- 议案和相关修正案的表决顺序。已经交付表决的议案如有相关修正案，先表决修正案。 -/
def voteOrderComplies (submitted hasRelatedAmendment amendmentFirst : Bool) : Bool :=
  !(submitted && hasRelatedAmendment) || amendmentFirst

theorem amendmentFirstSatisfiesOrder : voteOrderComplies true true true = true := by decide

example : voteOrderComplies true false false = true := by decide
example : voteOrderComplies true true false = false := by decide

end LocalLaw.«海南省».«三亚市».«三沙市人民代表大会常务委员会议事规则»
