import Std

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
朔州市人民代表大会 · 索引公布日 2019-06-05，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表建议、批评和意见的提出和处理办法»

/- 原文
第十六条　代表建议、批评和意见需要两个以上单位共同研究处理的，交办时应当确定主办单位和协办单位，由主办单位会同协办单位共同研究处理。
-/

/- 共同研究处理的交办及处理要求。只有确需两个以上单位共同处理的情形才触发本条的主协办安排。 -/
def jointHandlingCompliant (unitsNeeded : Nat) (leadAssigned coorganizerAssigned jointHandling : Bool) : Bool :=
  if unitsNeeded >= 2 then leadAssigned && coorganizerAssigned && jointHandling else true

theorem jointHandlingNeedsCoorganizer (n : Nat) (lead joint : Bool) (h : 2 ≤ n) :
    jointHandlingCompliant n lead false joint = false := by
  simp [jointHandlingCompliant, h]

example : jointHandlingCompliant 2 true true true = true := rfl
example : jointHandlingCompliant 3 true false true = false := rfl

/- 原文
第二十二条　承办单位应当区别不同情况，将处理代表建议、批评和意见的结果答复代表：
（一）能够解决的问题，解决后及时明确答复代表；
（二）一时难以解决的问题，应当先向代表如实说明情况，做出办理计划，明确办理时限，在解决后再行答复代表；
（三）因法律、法规、政策的规定或者受客观条件限制确实不能解决的问题，应当如实向代表说明情况。
-/

/- 三种办理结果的答复要求。按问题可解决、暂难解决和确实不能解决分支检查。暂难解决分支的末项表示解决后再行答复。 -/
inductive ResolutionCapacity where
  | solvable
  | delayed
  | impossible

def replyCompliant (capacity : ResolutionCapacity)
    (timelyClearAfterResolution truthfulExplanation plan deadline followupAfterResolution : Bool) : Bool :=
  match capacity with
  | .solvable => timelyClearAfterResolution
  | .delayed => truthfulExplanation && plan && deadline && followupAfterResolution
  | .impossible => truthfulExplanation

theorem delayedReplyNeedsDeadline (a b c d : Bool) :
    replyCompliant .delayed a b c false d = false := by
  simp [replyCompliant]

example : replyCompliant .delayed false true true true true = true := rfl
example : replyCompliant .delayed false true true false true = false := rfl
example : replyCompliant .impossible false true false false false = true := rfl

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表建议、批评和意见的提出和处理办法»


/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
朔州市人民代表大会 · 索引公布日 2019-06-05，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表建议、批评和意见的提出和处理办法».Extra30

/- 原文
第三十条　市人大常委会每年听取并审议市人民政府、市中级人民法院、市人民检察院关于代表建议、批评和意见办理情况的报告，并将报告印发市人民代表大会会议。
-/

/- 代表建议办理报告的年度审议。市人大常委会每年听取审议政府法院检察院的办理报告并印发本级人大会议 -/
def annualDeputyProposalReporting (municipalStandingCommittee yearlyReportsFromGovernmentCourtAndProcuratorate heardAndReviewed circulatedToCongress : Bool) : Bool :=
  municipalStandingCommittee && yearlyReportsFromGovernmentCourtAndProcuratorate && heardAndReviewed && circulatedToCongress

theorem annualDeputyProposalReportingBoundary :
    annualDeputyProposalReporting true true true true = true ∧ annualDeputyProposalReporting true true true false = false := by decide

example : annualDeputyProposalReporting true true true true = true := by decide
example : annualDeputyProposalReporting true true true false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表建议、批评和意见的提出和处理办法».Extra30
