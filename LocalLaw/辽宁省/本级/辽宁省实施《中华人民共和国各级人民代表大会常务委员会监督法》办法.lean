import Std

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»

/- 原文
第五十八条　质询案在答复前，提出质询案的常务委员会组成人员书面要求撤回的，经主任会议决定，质询案即行终止。提出质询案的部分常务委员会组成人员要求撤回质询案后，仍然符合提出质询案的法定人数的，该质询案仍然有效。
-/

/- 质询案撤回。答复前原提案人书面要求撤回且主任会议决定时终止，部分撤回后仍达到法定人数则继续有效。 -/
def questionTerminates
    (beforeAnswer writtenRequest directorApproved partialWithdrawal enoughMembers : Bool) : Bool :=
  beforeAnswer && writtenRequest && directorApproved && !(partialWithdrawal && enoughMembers)

theorem partialWithdrawalKeepsQuestion (beforeAnswer writtenRequest directorApproved : Bool) :
    questionTerminates beforeAnswer writtenRequest directorApproved true true = false := by
  cases beforeAnswer <;> cases writtenRequest <;> cases directorApproved <;> rfl

example : questionTerminates true true true false false = true := rfl
example : questionTerminates false true true false false = false := rfl

/- 原文
第五十九条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
-/

/- 特定问题调查。事项在职权范围内、需要作出决议或决定、且有关重大事实不清时，可以组织调查委员会。 -/
def inquiryPermitted (withinJurisdiction needsDecision majorFactsUnclear : Bool) : Bool :=
  withinJurisdiction && needsDecision && majorFactsUnclear

theorem inquiryRequiresJurisdiction (needsDecision majorFactsUnclear : Bool) :
    inquiryPermitted false needsDecision majorFactsUnclear = false := rfl

example : inquiryPermitted true true true = true := rfl
example : inquiryPermitted true true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»
