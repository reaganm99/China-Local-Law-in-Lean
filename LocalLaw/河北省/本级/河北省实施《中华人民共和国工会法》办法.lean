import Std

/- 《河北省实施《中华人民共和国工会法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国工会法》办法»

/- 原文
第九条　职工二百人以上的企业、事业单位、社会组织工会，可以设专职工会主席。工会专职工作人员的人数由工会与企业、事业单位、社会组织协商确定。
-/

/- 专职工会主席设置门槛。企业、事业单位、社会组织的职工人数须达到二百人。 -/
inductive UnionHost where
  | enterprise | publicInstitution | socialOrganization | other

def mayAppointFullTimeChair (host : UnionHost) (employees : Nat) : Bool :=
  match host with
  | .enterprise | .publicInstitution | .socialOrganization => decide (200 ≤ employees)
  | .other => false

theorem mayAppointFullTimeChairAtThreshold (employees : Nat) (h : 200 ≤ employees) :
    mayAppointFullTimeChair .socialOrganization employees = true := by
  simp [mayAppointFullTimeChair, h]

example : mayAppointFullTimeChair .enterprise 200 = true := by decide
example : mayAppointFullTimeChair .publicInstitution 199 = false := by decide
example : mayAppointFullTimeChair .other 400 = false := by decide

/- 原文
第十八条　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。
用人单位单方面解除职工劳动合同时，应当事先将理由通知工会，工会认为用人单位违反法律、法规和有关合同，要求重新研究处理时，用人单位应当研究工会的意见，并将处理结果书面通知工会。
-/

/- 单方解除劳动合同时的工会复议程序。用人单位单方解除劳动合同，工会认为违反法律、法规和有关合同并要求重新研究处理时，用人单位应研究工会意见并书面通知结果。 -/
def mustReviewUnionOpinion (unilateralTermination unionFindsViolation
    unionRequestsReconsideration : Bool) : Bool :=
  unilateralTermination && unionFindsViolation && unionRequestsReconsideration

theorem reviewObligationRequiresUnionRequest (termination violation : Bool)
    (h : mustReviewUnionOpinion termination violation false = true) : False := by
  simp [mustReviewUnionOpinion] at h

example : mustReviewUnionOpinion true true true = true := by decide
example : mustReviewUnionOpinion true false true = false := by decide
example : mustReviewUnionOpinion false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国工会法》办法»
