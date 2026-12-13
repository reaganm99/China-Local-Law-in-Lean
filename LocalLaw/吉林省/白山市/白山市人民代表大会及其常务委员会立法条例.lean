import Std

/- 《白山市人民代表大会及其常务委员会立法条例》
白山市人民代表大会 · 索引公布日 2017-03-29，施行日 2017-03-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
-/

namespace LocalLaw.«吉林省».«白山市».«白山市人民代表大会及其常务委员会立法条例»

/- 原文
第三十七条　立法规划、年度立法计划外增加立法项目的，应当经常务委员会主任会议通过后，以常务委员会党组名义向同级党委请示，经批准后印发常务委员会会议，并向社会公布。
-/

/- 立法规划和年度立法计划外新增项目的程序。主任会议通过后由常委会党组名义向同级党委请示，获批后印发常委会会议，并向社会公布。 -/
def meetsExtraProjectProcedure (committee referral approval circulation : Nat)
    (properReferral publicAnnouncement : Bool) : Prop :=
  committee < referral ∧ referral < approval ∧ approval < circulation ∧
    properReferral = true ∧ publicAnnouncement = true

theorem approvalAfterCirculationFails (committee referral approval circulation : Nat)
    (properReferral publicAnnouncement : Bool) (h : circulation ≤ approval) :
    ¬ meetsExtraProjectProcedure committee referral approval circulation
      properReferral publicAnnouncement := by
  intro compliant
  exact (Nat.not_lt_of_ge h) compliant.2.2.1

example : meetsExtraProjectProcedure 1 2 3 4 true true := by
  unfold meetsExtraProjectProcedure
  decide
example : ¬ meetsExtraProjectProcedure 1 2 4 3 true true := by
  unfold meetsExtraProjectProcedure
  decide

/- 原文
第四十四条　地方性法规由市人民代表大会及其常务委员会通过后，由常务委员会于三十日内报省人民代表大会常务委员会批准。
-/

/- 通过后的报批期限和报送机关。市人大或者其常委会通过地方性法规后，由市人大常委会在三十日内报省人大常委会批准。 -/
def meetsProvincialSubmissionRule (elapsedDays : Nat)
    (byCityStandingCommittee toProvinceStandingCommittee : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ byCityStandingCommittee = true ∧ toProvinceStandingCommittee = true

theorem submissionOnThirtiethDay (elapsedDays : Nat)
    (byCityStandingCommittee toProvinceStandingCommittee : Bool)
    (hDays : elapsedDays = 30) (hSender : byCityStandingCommittee = true)
    (hRecipient : toProvinceStandingCommittee = true) :
    meetsProvincialSubmissionRule elapsedDays byCityStandingCommittee
      toProvinceStandingCommittee := by
  subst elapsedDays
  exact ⟨Nat.le_refl 30, hSender, hRecipient⟩

example : meetsProvincialSubmissionRule 30 true true := by
  unfold meetsProvincialSubmissionRule
  decide
example : ¬ meetsProvincialSubmissionRule 31 true true := by
  unfold meetsProvincialSubmissionRule
  decide

end LocalLaw.«吉林省».«白山市».«白山市人民代表大会及其常务委员会立法条例»
