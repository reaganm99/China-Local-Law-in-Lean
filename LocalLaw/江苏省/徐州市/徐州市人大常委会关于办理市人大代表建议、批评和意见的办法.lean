import Std

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
徐州市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市人大常委会关于办理市人大代表建议、批评和意见的办法»

/- 原文
第十三条　承办单位应当按照下列规定办理代表建议、批评和意见：
（一）符合法律、法规和政策规定，有条件解决的问题，应当及时解决并明确答复代表；
（二）应当解决但受客观条件限制一时难以解决的问题，应当如实向代表说明情况，并明确办理时限，积极采取措施解决，在妥善解决后再答复代表；
（三）不符合法律、法规和政策规定，确实不能解决的问题，应当向代表说明原因，作出解释。
-/

/- 受客观条件限制暂难解决的事项。应当如实说明情况、明确办理时限、积极采取措施，并在妥善解决后再作答复。 -/
def delayedResolutionCompliant
    (explainedTruthfully statedDeadline acted repliedAfterResolution : Bool) : Bool :=
  explainedTruthfully && statedDeadline && acted && repliedAfterResolution

theorem delayedResolutionNeedsDeadline (explainedTruthfully acted repliedAfterResolution : Bool) :
    delayedResolutionCompliant explainedTruthfully false acted repliedAfterResolution = false := by
  cases explainedTruthfully <;> rfl

example : delayedResolutionCompliant true true true true = true := rfl
example : delayedResolutionCompliant true true true false = false := rfl

/- 原文
第二十一条　市人民代表大会常务委员会、市人民政府对办理代表建议、批评和意见工作成绩显著的单位或者个人按照规定予以表彰、奖励。
对不认真办理代表建议、批评和意见的单位和个人，应当予以通报批评。
对提出建议、批评和意见的代表进行刁难、威胁、打击报复的，由所在单位或者上级机关责令改正，对直接负责的主管人员和其他责任人员依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 对提出意见的代表实施刁难、威胁或打击报复。任一种行为都触发责令改正，构成犯罪时另依法追究刑事责任。 -/
def retaliationConsequences
    (obstructed threatened retaliated constitutesCrime : Bool) : Bool × Bool :=
  let misconduct := obstructed || threatened || retaliated
  (misconduct, misconduct && constitutesCrime)

theorem retaliationTriggersCorrection (constitutesCrime : Bool) :
    retaliationConsequences false false true constitutesCrime = (true, constitutesCrime) := rfl

example : retaliationConsequences false true false false = (true, false) := rfl
example : retaliationConsequences false false false true = (false, false) := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市人大常委会关于办理市人大代表建议、批评和意见的办法»


/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
徐州市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市人大常委会关于办理市人大代表建议、批评和意见的办法».Extra2

/- 原文
第二条　本办法所称建议、批评和意见包括：代表在市人民代表大会会议期间提出的建议、批评和意见；代表在市人民代表大会闭会期间提出的建议、批评和意见。
-/

/- 代表建议、批评和意见的提出期间。市人大代表在会议期间或者闭会期间提出的建议、批评和意见均纳入办法 -/
inductive SubmissionPeriod where
  | inSession | betweenSessions | outsideCityCongressCalendar

def coveredSubmission (isCityDeputy isSuggestionCriticismOrOpinion : Bool)
    (period : SubmissionPeriod) : Bool :=
  isCityDeputy && isSuggestionCriticismOrOpinion &&
    match period with
    | .inSession | .betweenSessions => true
    | .outsideCityCongressCalendar => false

theorem coveredDuringOrBetweenSessions :
    coveredSubmission true true .inSession = true ∧
    coveredSubmission true true .betweenSessions = true := by decide

example : coveredSubmission true true .betweenSessions = true := by decide
example : coveredSubmission false true .inSession = false := by decide

/- 原文
第二十条　市人民政府、市中级人民法院、市人民检察院和市人民代表大会常务委员会代表工作机构每年向市人民代表大会常务委员会报告代表建议、批评和意见的办理情况。
-/

/- 向市人大常委会年度报告办理情况。市人民政府、市中级人民法院、市人民检察院和市人大常委会代表工作机构每年负有报告义务 -/
inductive ReportingBody where
  | cityGovernment | intermediateCourt | cityProcuratorate | deputyWorkOffice | other

inductive Recipient where
  | cityStandingCommittee | other

def annualHandlingReportRequired (body : ReportingBody) (recipient : Recipient) : Bool :=
  match body, recipient with
  | .cityGovernment, .cityStandingCommittee
  | .intermediateCourt, .cityStandingCommittee
  | .cityProcuratorate, .cityStandingCommittee
  | .deputyWorkOffice, .cityStandingCommittee => true
  | _, _ => false

theorem fourBodiesReportAnnually :
    annualHandlingReportRequired .cityGovernment .cityStandingCommittee = true ∧
    annualHandlingReportRequired .intermediateCourt .cityStandingCommittee = true ∧
    annualHandlingReportRequired .cityProcuratorate .cityStandingCommittee = true ∧
    annualHandlingReportRequired .deputyWorkOffice .cityStandingCommittee = true := by decide

example : annualHandlingReportRequired .intermediateCourt .cityStandingCommittee = true := by decide
example : annualHandlingReportRequired .cityGovernment .other = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市人大常委会关于办理市人大代表建议、批评和意见的办法».Extra2
