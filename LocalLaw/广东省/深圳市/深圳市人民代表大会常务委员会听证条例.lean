import Std

/- 《深圳市人民代表大会常务委员会听证条例》
深圳市人民代表大会常务委员会 · 索引公布日 2001-12-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会听证条例»

/- 原文
第二条　常委会、市人民代表大会专门委员会（以下简称专门委员会）、常委会工作委员会（以下简称工作委员会）或者常委会特定问题调查委员会举行听证活动，适用本条例。
决定并组织听证会的常委会、专门委员会、工作委员会和特定问题调查委员会统称为听证机构。
-/

/- 听证机构的共同条件。法定主体决定并组织听证会时，属于本条例所称听证机构。 -/
def hearingBodyCriteriaCheck (isListedAuthority decidesHearing organizesHearing : Bool) : Bool :=
  isListedAuthority && decidesHearing && organizesHearing

theorem hearingBodyCriteria  :
    hearingBodyCriteriaCheck true true true = true := by
  decide

example : hearingBodyCriteriaCheck true true true = true := by decide
example : hearingBodyCriteriaCheck true true false = false := by decide

/- 原文
第十三条　有关组织和个人对确定的陈述人身份或者利害关系各方陈述人的人数有异议的，可以在听证会开始前向听证机构提出，由听证机构决定是否变更或者追加陈述人。
-/

/- 提出异议的时点和事项。有关组织个人可在听证开始前向听证机构提出陈述人身份或人数异议。 -/
def hearingObjectionSubmissionCheck (concernsPresenterIdentityOrNumber beforeHearingStarts submittedToHearingBody : Bool) : Bool :=
  concernsPresenterIdentityOrNumber && beforeHearingStarts && submittedToHearingBody

theorem hearingObjectionSubmission  :
    hearingObjectionSubmissionCheck true true true = true := by
  decide

example : hearingObjectionSubmissionCheck true true true = true := by decide
example : hearingObjectionSubmissionCheck true true false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会听证条例»
