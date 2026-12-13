import Std

/- 《儋州市制定地方性法规条例》
儋州市人民代表大会 · 索引公布日 2025-04-10，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
-/

namespace LocalLaw.«海南省».«儋州市».«儋州市制定地方性法规条例»

/- 原文
第二条　本市地方性法规的制定、修改、废止和解释，以及其他相关立法活动，适用本条例。
-/

/- 本市地方立法活动。条例涵盖本市地方性法规的制定、修改、废止、解释及相关立法活动 -/
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | related | unrelated

def legislationInScope (ofThisCity : Bool) (activity : LegislativeActivity) : Bool :=
  ofThisCity && match activity with
  | .enact | .amend | .repeal | .interpret | .related => true
  | .unrelated => false

theorem localLegislationRequiresCity (activity : LegislativeActivity) :
    legislationInScope false activity = false := rfl

example : legislationInScope true .interpret = true := by decide
example : legislationInScope true .unrelated = false := by decide

/- 原文
第八条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在与宪法、法律、行政法规和本省省级地方性法规不相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律另有规定的，从其规定。
法律规定由地方人民代表大会制定的地方性法规、涉及本市特别重大事项的地方性法规以及市人民代表大会认为应当由其制定的地方性法规，应当由市人民代表大会审议通过。
在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称市人大常委会）可以对市人民代表大会制定的地方性法规进行部分补充、修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 地方立法权限及常委会闭会期间的部分补充和修改。一般权限以地方实际需要、事项范围及与各上位规范相容为条件，法律特别规定优先，法定事项、特别重大事项及大会认定事项由大会审议通过 -/
def ordinaryLawmaking (localNeed coveredSubject constitution statutes regulations provincial specialLaw : Bool) : Bool :=
  localNeed && coveredSubject && constitution && statutes && regulations && provincial && !specialLaw

def assemblyApprovalRequired (assignedByLaw majorCityMatter reservedByAssembly : Bool) : Bool :=
  assignedByLaw || majorCityMatter || reservedByAssembly

def recessChangeAllowed (inRecess assemblyEnacted partialChange basicPrinciplesPreserved : Bool) : Bool :=
  inRecess && assemblyEnacted && partialChange && basicPrinciplesPreserved

theorem recessChangesPreservePrinciples (inRecess assemblyEnacted partialChange : Bool) :
    recessChangeAllowed inRecess assemblyEnacted partialChange false = false := by
  simp [recessChangeAllowed]

example : ordinaryLawmaking true true true true true true false = true := by decide
example : ordinaryLawmaking true true true true true true true = false := by decide
example : assemblyApprovalRequired false true false = true := by decide
example : recessChangeAllowed true true true false = false := by decide

/- 原文
第三十五条　市人大常委会会议审议地方性法规案，主要就法规草案内容的合法性、制度规范的合理性、具体规定的适当性、体例结构的科学性以及法律用语的规范性进行审议。
-/

/- 市人大常委会审议法规案。主要审议维度包括内容合法、制度合理、具体规定适当、结构科学和用语规范 -/
def coversMainReviewTopics (legality reasonableness appropriateness draftStructure terminology : Bool) : Bool :=
  legality && reasonableness && appropriateness && draftStructure && terminology

theorem draftReviewIncludesTerminology (a b c d : Bool) :
    coversMainReviewTopics a b c d false = false := by simp [coversMainReviewTopics]

example : coversMainReviewTopics true true true true true = true := by decide
example : coversMainReviewTopics true false true true true = false := by decide

/- 原文
第五十八条　交付市人民代表大会及其常委会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 表决未通过的法规案重新提出。提案人认为必须制定的可依程序重新提出，由主席团或主任会议决定是否列入议程 -/
def mayResubmit (failedPlenaryVote proponentDeemsNecessary procedureFollowed : Bool) : Bool :=
  failedPlenaryVote && proponentDeemsNecessary && procedureFollowed

def resubmittedOnAgenda (failedPlenaryVote proponentDeemsNecessary procedureFollowed agendaBodyApproves : Bool) : Bool :=
  mayResubmit failedPlenaryVote proponentDeemsNecessary procedureFollowed && agendaBodyApproves

theorem resubmissionDoesNotPlaceOnAgenda (failed necessary procedure : Bool) :
    resubmittedOnAgenda failed necessary procedure false = false := by
  simp [resubmittedOnAgenda]

example : resubmittedOnAgenda true true true true = true := by decide
example : mayResubmit true true false = false := by decide

end LocalLaw.«海南省».«儋州市».«儋州市制定地方性法规条例»
