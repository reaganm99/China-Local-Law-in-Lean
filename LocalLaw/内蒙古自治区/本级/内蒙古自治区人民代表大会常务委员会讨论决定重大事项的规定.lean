import Std

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第十一条　自治区人民政府提出的有关重大事项的议案或者报告，自治区监察委员会、高级人民法院、人民检察院提出的有关重大事项的报告，应当在自治区人民代表大会常务委员会会议举行的三十日前报送，因特殊情况需要临时报告的除外。
-/

/- 重大事项议案或报告报送。区政府议案或报告及其他列举机关报告适用会前三十日要求，特殊情况临时报告例外。 -/
inductive Submitter where
  | government | supervision | court | procuratorate | other

def coveredSubmission (submitter : Submitter) (isReport : Bool) : Bool :=
  match submitter with
  | .government => true
  | .supervision | .court | .procuratorate => isReport
  | .other => false

def lateMajorSubmission (submitter : Submitter) (isReport specialTemporary : Bool)
    (daysBefore : Nat) : Bool :=
  coveredSubmission submitter isReport && !(isReport && specialTemporary) && decide (daysBefore < 30)

theorem temporaryReportException (submitter : Submitter) (daysBefore : Nat) :
    lateMajorSubmission submitter true true daysBefore = false := by
  simp [lateMajorSubmission]

example : lateMajorSubmission .court true false 29 = true := by decide
example : lateMajorSubmission .government false false 30 = false := by decide
example : lateMajorSubmission .supervision false false 29 = false := by decide

/- 原文
第二十条　依照法律和本规定应当由自治区人民代表大会常务委员会作出决定的重大事项，有关国家机关越权作出决定的，自治区人民代表大会常务委员会应当依法予以纠正或者撤销。
依照本规定应当向自治区人民代表大会常务委员会报告的重大事项，有关国家机关未按要求报告的，应当作出说明，并限期报告。
-/

/- 重大事项越权决定及未按要求报告。越权决定触发纠正或撤销，未按要求报告触发说明及限期报告。 -/
def majorDecisionResponseSatisfied (reserved exceeded corrected revoked : Bool) : Bool :=
  !(reserved && exceeded) || corrected || revoked

def majorReportResponseSatisfied (required missed explained reportedWithinDeadline : Bool) : Bool :=
  !(required && missed) || (explained && reportedWithinDeadline)

theorem unauthorizedDecisionResponse (corrected revoked : Bool) :
    majorDecisionResponseSatisfied true true corrected revoked = (corrected || revoked) := rfl

example : majorDecisionResponseSatisfied true true false true = true := by decide
example : majorDecisionResponseSatisfied true true false false = false := by decide
example : majorReportResponseSatisfied true true true false = false := by decide
example : majorReportResponseSatisfied true true true true = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定»
