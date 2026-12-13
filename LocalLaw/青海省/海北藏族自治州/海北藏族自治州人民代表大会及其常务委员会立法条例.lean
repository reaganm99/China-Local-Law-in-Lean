import Std

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
海北藏族自治州人民代表大会 · 索引公布日 2024-04-08，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
-/

namespace LocalLaw.«青海省».«海北藏族自治州».«海北藏族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第七条　州人民代表大会及其常务委员会根据本州的具体情况和实际需要，在不与宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对制定地方性法规事项另有规定的，从其规定。
-/

/- 地方性法规制定的一般权限。一般权限以地方需要、属于授权事项、符合上位法和遵循法律特别规定为条件。 -/
def localLegislationAuthority (localNeed : Bool) (authorizedSubject : Bool) (higherLawCompatible : Bool) (specialRulesRespected : Bool) : Bool :=
  localNeed && authorizedSubject && higherLawCompatible && specialRulesRespected

theorem localLegislationAuthorityRequiresHigherLawCompatible (localNeed : Bool) (authorizedSubject : Bool) (higherLawCompatible : Bool) (specialRulesRespected : Bool)
    (h : localLegislationAuthority localNeed authorizedSubject higherLawCompatible specialRulesRespected = true) : higherLawCompatible = true := by
  simp [localLegislationAuthority, Bool.and_eq_true] at h
  grind

example : localLegislationAuthority true true true true = true := by decide
example : localLegislationAuthority true true false true = false := by decide

/- 原文
第十九条　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由州人民代表大会法制委员会根据各代表团和州人民代表大会有关专门委员会的审议意见，对自治条例、单行条例、地方性法规案进行统一审议，向主席团提出审议结果报告和草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 统一审议及送印程序。法制委员会统一审议并报送审议结果报告与修改稿，主席团会议审议通过后印发。 -/
def billCirculation (reviewedByCommittee : Bool) (reportAndRevisionSubmitted : Bool) (presidiumApproved : Bool) : Bool :=
  reviewedByCommittee && reportAndRevisionSubmitted && presidiumApproved

theorem billCirculationRequiresPresidiumApproved (reviewedByCommittee : Bool) (reportAndRevisionSubmitted : Bool) (presidiumApproved : Bool)
    (h : billCirculation reviewedByCommittee reportAndRevisionSubmitted presidiumApproved = true) : presidiumApproved = true := by
  simp [billCirculation, Bool.and_eq_true] at h
  grind

example : billCirculation true true true = true := by decide
example : billCirculation true true false = false := by decide

/- 原文
第二十二条　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对自治条例、单行条例、地方性法规案的审议即行终止。
-/

/- 交付表决前撤回。交付表决前，提案人要求撤回并说明理由，经主席团同意且向大会报告后终止审议。 -/
def billWithdrawal (beforeVote : Bool) (proponentRequested : Bool) (reasonsStated : Bool) (presidiumAgreed : Bool) (reportedToAssembly : Bool) : Bool :=
  beforeVote && proponentRequested && reasonsStated && presidiumAgreed && reportedToAssembly

theorem billWithdrawalRequiresPresidiumAgreed (beforeVote : Bool) (proponentRequested : Bool) (reasonsStated : Bool) (presidiumAgreed : Bool) (reportedToAssembly : Bool)
    (h : billWithdrawal beforeVote proponentRequested reasonsStated presidiumAgreed reportedToAssembly = true) : presidiumAgreed = true := by
  simp [billWithdrawal, Bool.and_eq_true] at h
  grind

example : billWithdrawal true true true true true = true := by decide
example : billWithdrawal true true true false true = false := by decide

/- 原文
第五十五条　州人民代表大会闭会期间，常务委员会可以根据国家、省有关规定和本州实际需要，对州人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
-/

/- 闭会期间的部分补充和修改。州人大常委会在闭会期间依有关规定和实际需要作部分补充、修改，并保持法规基本原则。 -/
def recessAmendment (assemblyInRecess : Bool) (rulesAndNeedsMet : Bool) (partialChange : Bool) (principlesPreserved : Bool) : Bool :=
  assemblyInRecess && rulesAndNeedsMet && partialChange && principlesPreserved

theorem recessAmendmentRequiresPrinciplesPreserved (assemblyInRecess : Bool) (rulesAndNeedsMet : Bool) (partialChange : Bool) (principlesPreserved : Bool)
    (h : recessAmendment assemblyInRecess rulesAndNeedsMet partialChange principlesPreserved = true) : principlesPreserved = true := by
  simp [recessAmendment, Bool.and_eq_true] at h
  grind

example : recessAmendment true true true true = true := by decide
example : recessAmendment true true true false = false := by decide

end LocalLaw.«青海省».«海北藏族自治州».«海北藏族自治州人民代表大会及其常务委员会立法条例»
