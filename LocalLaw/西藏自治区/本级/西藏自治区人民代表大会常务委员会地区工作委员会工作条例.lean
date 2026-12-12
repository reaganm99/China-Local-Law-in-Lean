import Std

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
西藏自治区人民代表大会常务委员会 · 索引公布日 2008-09-28
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
-/

namespace LocalLaw.«西藏自治区».«本级».«西藏自治区人民代表大会常务委员会地区工作委员会工作条例»

/- 原文
第六条　人大地区工作委员会会议由主任或副主任召集，每三个月至少举行一次。
人大地区工作委员会主任、副主任和秘书长组成主任会议，处理人大地区工作委员会的日常工作。
-/

/- 人大地区工作委员会会议。会议由主任或副主任召集，每三个月至少举行一次。 -/
def committeeMeetingCompliant (director deputy : Bool) (meetingsInThreeMonths : Nat) : Bool :=
  (director || deputy) && decide (1 ≤ meetingsInThreeMonths)

theorem one_properly_convened_meeting_is_sufficient (director deputy : Bool)
    (h : (director || deputy) = true) :
    committeeMeetingCompliant director deputy 1 = true := by
  simp [committeeMeetingCompliant, h]

example : committeeMeetingCompliant false true 1 = true := rfl
example : committeeMeetingCompliant true false 0 = false := rfl
example : committeeMeetingCompliant false false 2 = false := rfl

/- 原文
第十一条　报请任免地区行政公署工作部门局长、主任、处长等行政正职和地区中级人民法院法官、地区检察分院检察官，报请任免机关应当在报请任免前听取人大地区工作委员会的意见。
-/

/- 报请任免条例列举的地区行政正职、法官和检察官。报请任免机关对列举职位报请任免前应当听取人大地区工作委员会的意见。 -/
inductive AppointmentOffice where
  | prefecturalDepartmentHead
  | intermediateCourtJudge
  | prefecturalProcurator
  | other

def appointmentSubmissionCompliant
    (office : AppointmentOffice) (committeeHeardBeforeSubmission : Bool) : Bool :=
  match office with
  | .prefecturalDepartmentHead | .intermediateCourtJudge | .prefecturalProcurator =>
      committeeHeardBeforeSubmission
  | .other => true

theorem prosecutor_submission_requires_prior_consultation (heard : Bool)
    (h : appointmentSubmissionCompliant .prefecturalProcurator heard = true) :
    heard = true := h

example : appointmentSubmissionCompliant .intermediateCourtJudge true = true := rfl
example : appointmentSubmissionCompliant .prefecturalDepartmentHead false = false := rfl

end LocalLaw.«西藏自治区».«本级».«西藏自治区人民代表大会常务委员会地区工作委员会工作条例»
