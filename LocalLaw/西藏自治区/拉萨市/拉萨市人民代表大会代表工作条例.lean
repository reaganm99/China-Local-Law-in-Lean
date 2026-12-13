import Std

/- 《拉萨市人民代表大会代表工作条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2006-01-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会代表工作条例»

/- 原文
第三条　代表是本市地方国家权力机关的组成人员，代表人民的利益和意志，依照宪法和法律赋予市人民代表大会的各项职权，参加行使管理地方国家事务的权力。
-/

/- 说明：原文所列条件。代表作为市人大组成人员依照法定职权参加管理地方国家事务 -/
def mayExerciseLocalPowers (member authorized : Bool) : Bool := member && authorized

theorem exerciseRequiresAuthority (member : Bool) : mayExerciseLocalPowers member false = false := by cases member <;> decide

example : mayExerciseLocalPowers true true = true := by decide
example : mayExerciseLocalPowers true false = false := by decide

/- 原文
第六条　出席市人民代表大会会议，审议各项议案和报告，对各项决议、决定进行表决。
-/

/- 说明：原文所列条件。代表会议履职包括出席、审议和表决 -/
def performsSessionDuties (attends deliberates votes : Bool) : Bool := attends && deliberates && votes

theorem attendanceAloneInsufficient : performsSessionDuties true false false = false := by decide

example : performsSessionDuties true true true = true := by decide
example : performsSessionDuties true false true = false := by decide

/- 原文
第八条　依照法律规定的程序向市人民代表大会提出属于市人民代表大会职权范围内的议案。
依法提出建议、批评和意见。
-/

/- 说明：原文所列条件。议案须符合法定程序且属于市人大职权范围 -/
def mayIntroduceMotion (procedure jurisdiction : Bool) : Bool := procedure && jurisdiction

theorem procedureDoesNotCureLackOfJurisdiction (procedure : Bool) : mayIntroduceMotion procedure false = false := by cases procedure <;> decide

example : mayIntroduceMotion true true = true := by decide
example : mayIntroduceMotion false true = false := by decide

/- 原文
第十四条　代表在闭会期间的活动以集体活动为主，以代表小组活动为基本形式。
-/

/- 说明：原文所列条件。闭会期间以集体活动为主且以代表小组活动为基本形式 -/
def recessActivityComplies (inRecess collectiveWithGroupBasis : Bool) : Bool := !inRecess || collectiveWithGroupBasis

theorem recessRequiresGroupBasis : recessActivityComplies true false = false := by decide

example : recessActivityComplies true true = true := by decide
example : recessActivityComplies true false = false := by decide

/- 原文
第十五条　代表根据代表选举单位和所在行业、地域划分若干代表小组，每个代表小组推选组长1人，副组长1至2人。
-/

/- 说明：原文所列条件。小组推选一名组长和一至两名副组长 -/
def validGroupLeadership (leaders deputies : Nat) : Bool := decide (leaders = 1 ∧ 1 ≤ deputies ∧ deputies ≤ 2)

theorem deputyUpperLimit : validGroupLeadership 1 2 = true ∧ validGroupLeadership 1 3 = false := by decide

example : validGroupLeadership 1 1 = true := by decide
example : validGroupLeadership 2 1 = false := by decide

/- 原文
第三十八条　凡涉及解决代表本人及其亲属个人问题的，代转人民群众来信的，属于学术探讨、产品推介的，或者没有实际内容的，不作为代表建议、批评和意见提出。
-/

/- 说明：原文所列条件。排除个人问题、代转来信、学术探讨、产品推介及无实质内容的事项 -/
def qualifiesAsRepresentativeProposal (personal forwarded academic promotion empty : Bool) : Bool := !(personal || forwarded || academic || promotion || empty)

theorem forwardedLettersExcluded : qualifiesAsRepresentativeProposal false true false false false = false := by decide

example : qualifiesAsRepresentativeProposal false false false false false = true := by decide
example : qualifiesAsRepresentativeProposal false false false true false = false := by decide

/- 原文
第四十二条　承办单位应当区别不同情况，将办理代表建议、批评和意见的结果答复代表：
（一）能够解决的问题，应当尽快解决并明确答复代表；
（二）应该解决但一时难以落实解决措施的问题，应当先向代表如实说明情况，明确办理时限，在妥善解决后再行答复；
（三）确实不能解决的问题，应当充分说明原因。
-/

/- 说明：原文所列条件。应解决但暂难落实的事项需要说明情况、明确时限并在解决后答复 -/
def difficultCaseReplyComplies (explanation deadline laterReply : Bool) : Bool := explanation && deadline && laterReply

theorem difficultCasesRequireTimeLimit : difficultCaseReplyComplies true false true = false := by decide

example : difficultCaseReplyComplies true true true = true := by decide
example : difficultCaseReplyComplies false true true = false := by decide

/- 原文
第四十五条　代表对答复不满意的，可以将具体意见及时告知市人民代表大会常务委员会工作机构，由市人民代表大会常务委员会工作机构交由有关机关、组织再作研究，承办单位应当在三个月内再次答复代表。
-/

/- 说明：原文所列条件。交有关机关组织再研究后承办单位应在三个月内再次答复 -/
def timelyRepeatReply (referred : Bool) (months : Nat) : Bool := referred && decide (months ≤ 3)

theorem replyDeadlineIsThreeMonths : timelyRepeatReply true 3 = true ∧ timelyRepeatReply true 4 = false := by decide

example : timelyRepeatReply true 2 = true := by decide
example : timelyRepeatReply true 5 = false := by decide

/- 原文
第四十八条　常务委员会举行会议或者组织重大活动，要及时向代表通报情况，征求代表意见。
-/

/- 说明：原文所列条件。常委会开会或组织重大活动时须及时通报并征求代表意见 -/
def committeeNotifiesAndConsults (meeting majorEvent timelyNotice consulted : Bool) : Bool := !(meeting || majorEvent) || (timelyNotice && consulted)

theorem majorActivitiesRequireConsultation : committeeNotifiesAndConsults false true true false = false := by decide

example : committeeNotifiesAndConsults true false true true = true := by decide
example : committeeNotifiesAndConsults true false false true = false := by decide

/- 原文
第五十条　常务委员会组成人员到基层视察、调查研究时，要走访所在地的代表，听取他们的意见和要求。
-/

/- 说明：原文所列条件。常委会组成人员赴基层视察或调研时须走访当地代表并听取意见和要求 -/
def localVisitComplies (inspection research visit heard : Bool) : Bool := !(inspection || research) || (visit && heard)

theorem inspectionRequiresLocalVisit : localVisitComplies true false false true = false := by decide

example : localVisitComplies false true true true = true := by decide
example : localVisitComplies false true true false = false := by decide

/- 原文
第五十三条　各县（区）人民代表大会常务委员会受市人民代表大会常务委员会委托负责联系本行政区的市人民代表大会代表，邀请参加本级人大及其常务委员会活动，并为代表开展闭会期间的活动提供服务。
-/

/- 说明：原文所列条件。受委托的县区人大常委会负责联系本行政区相关市人大代表并提供闭会活动服务 -/
def countyDelegateSupport (delegated contact invite service : Bool) : Bool := !delegated || (contact && invite && service)

theorem delegationRequiresLocalSupport : countyDelegateSupport true true true false = false := by decide

example : countyDelegateSupport true true true true = true := by decide
example : countyDelegateSupport true false true true = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会代表工作条例»
