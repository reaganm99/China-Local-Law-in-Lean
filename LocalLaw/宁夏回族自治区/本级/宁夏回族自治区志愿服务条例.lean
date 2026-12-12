import Std

/- 《宁夏回族自治区志愿服务条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-07-17，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区志愿服务条例»

/- 原文
第十一条　志愿服务组织可以通过志愿服务信息系统或者其他适当方式招募志愿者。招募志愿者时，应当公布服务内容、志愿者条件、招募人数等信息，并告知在志愿服务过程中可能发生的风险以及风险防范措施。
-/

/- 志愿者招募时的信息公布与告知。招募时公布服务内容、志愿者条件和招募人数，并告知可能发生的风险及防范措施。 -/
def recruitmentDisclosure (service qualifications headcount risks precautions : Bool) : Bool :=
  service && qualifications && headcount && risks && precautions

theorem recruitment_missing_precautions (service qualifications headcount risks : Bool) :
    recruitmentDisclosure service qualifications headcount risks false = false := by
  simp [recruitmentDisclosure]

example : recruitmentDisclosure true true true true true = true := by decide
example : recruitmentDisclosure true true false true true = false := by decide

/- 原文
第三十五条　志愿服务组织未按照本条例规定记录志愿服务信息或者出具志愿服务记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。
-/

/- 志愿服务记录和证明的逾期处理。未依规定记录服务信息或者出具记录证明，由民政部门警告并责令限期改正。逾期未改正时责令限期停止活动，并可通报。 -/
def volunteerRecordEnforcement (recordOmitted certificateOmitted overdueUncorrected : Bool) :
    Bool × Bool × Bool :=
  let requiresCorrection := recordOmitted || certificateOmitted
  let stopForPeriod := requiresCorrection && overdueUncorrected
  (requiresCorrection, stopForPeriod, stopForPeriod)

theorem overdue_record_omission (certificateOmitted : Bool) :
    volunteerRecordEnforcement true certificateOmitted true = (true, true, true) := by
  simp [volunteerRecordEnforcement]

example : volunteerRecordEnforcement false true false = (true, false, false) := by decide
example : volunteerRecordEnforcement false false true = (false, false, false) := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区志愿服务条例»
