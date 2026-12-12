import Std

/- 《河北省企业民主管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
-/

namespace LocalLaw.«河北省».«本级».«河北省企业民主管理条例»

/- 原文
第二十二条　职工代表大会闭会期间，除法律法规规定应当提交职工代表大会审议通过的事项外，可以根据职工代表大会的授权，对需要及时处理的重要事项，由企业工会召集职工代表团（组）长和专门委员会负责人召开联席会议，处理结果应当及时向职工公布，并提请下一次职工代表大会确认。
-/

/- 职工代表大会闭会期间的联席会议。在大会授权、重要事项需要及时处理且依法无须提交大会审议通过时，由企业工会召集联席会议 -/
def jointMeetingPermitted (inRecess authorized important urgent requiresAssemblyApproval : Bool) : Bool :=
  inRecess && authorized && important && urgent && !requiresAssemblyApproval

theorem assemblyApprovalExcludesJointMeeting (recess authorized important urgent : Bool) :
    jointMeetingPermitted recess authorized important urgent true = false := by
  simp [jointMeetingPermitted]

example : jointMeetingPermitted true true true true false = true := by decide
example : jointMeetingPermitted true false true true false = false := by decide

/- 原文
第四十一条　职工董事、职工监事的候选人由公司制企业工会提名，也可以由三分之一以上的职工代表或者十分之一以上的职工联名推荐，经职工代表大会以无记名投票方式差额选举产生。
-/

/- 职工董事和职工监事候选人提名或推荐。工会提名、至少三分之一职工代表联名推荐、至少十分之一职工联名推荐可独立满足候选人来源要求 -/
def workerCandidateSource (unionNomination : Bool)
    (representativeSignatures representatives workerSignatures workers : Nat) : Bool :=
  unionNomination ||
    decide (0 < representatives ∧ representatives ≤ 3 * representativeSignatures) ||
    decide (0 < workers ∧ workers ≤ 10 * workerSignatures)

theorem exactRecommendationThresholdsQualify :
    workerCandidateSource false 2 6 0 20 = true ∧
    workerCandidateSource false 0 6 2 20 = true := by decide

example : workerCandidateSource true 0 6 0 20 = true := by decide
example : workerCandidateSource false 1 6 1 20 = false := by decide

end LocalLaw.«河北省».«本级».«河北省企业民主管理条例»
