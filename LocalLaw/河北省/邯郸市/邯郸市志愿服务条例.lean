import Std

/- 《邯郸市志愿服务条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2022-04-08，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市志愿服务条例»

/- 原文
第十八条　志愿服务活动的组织者应当做好志愿服务记录，并根据志愿者的需要，以志愿服务记录信息为依据，为志愿者无偿、如实出具志愿服务记录证明。
-/

/- 志愿服务记录与记录证明。组织者应做好志愿服务记录。志愿者需要证明时，证明应依据记录并无偿、如实出具。 -/
def volunteerRecordCompliant
    (recorded requested issued basedOnRecord freeOfCharge truthful : Bool) : Bool :=
  recorded && (!requested || (issued && basedOnRecord && freeOfCharge && truthful))

theorem requestedVolunteerCertificateMustBeFree (recorded issued basedOnRecord truthful : Bool) :
    volunteerRecordCompliant recorded true issued basedOnRecord false truthful = false := by
  simp [volunteerRecordCompliant]

example : volunteerRecordCompliant true false false false false false = true := by decide
example : volunteerRecordCompliant true true true true true true = true := by decide
example : volunteerRecordCompliant true true true true true false = false := by decide

/- 原文
第二十三条　志愿服务组织不依法记录志愿服务信息或者出具志愿服务记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。
-/

/- 志愿服务记录或证明违法的民政处理。发生不依法记录或出具证明时，民政部门应当警告并责令限期改正。逾期不改正时，应责令限期停止活动，并可以通报。 -/
structure VolunteerRecordResponse where
  warningRequired : Bool
  correctionOrderRequired : Bool
  suspensionOrderRequired : Bool
  noticePermitted : Bool
  deriving DecidableEq

def volunteerRecordResponse
    (unlawfulRecording unlawfulCertification uncorrectedAfterDeadline : Bool) : VolunteerRecordResponse :=
  let violation := unlawfulRecording || unlawfulCertification
  let escalated := violation && uncorrectedAfterDeadline
  ⟨violation, violation, escalated, escalated⟩

theorem volunteerRecordViolationBeforeEscalation
    (unlawfulRecording unlawfulCertification : Bool)
    (violation : (unlawfulRecording || unlawfulCertification) = true) :
    volunteerRecordResponse unlawfulRecording unlawfulCertification false =
      ⟨true, true, false, false⟩ := by
  simp [volunteerRecordResponse, violation]

example : volunteerRecordResponse false true true = ⟨true, true, true, true⟩ := by decide
example : volunteerRecordResponse true false false = ⟨true, true, false, false⟩ := by decide
example : volunteerRecordResponse false false true = ⟨false, false, false, false⟩ := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市志愿服务条例»
