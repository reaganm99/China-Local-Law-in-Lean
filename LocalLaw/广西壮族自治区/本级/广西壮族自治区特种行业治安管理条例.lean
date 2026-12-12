import Std

/- 《广西壮族自治区特种行业治安管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区特种行业治安管理条例»

/- 原文
第九条　旅馆业由县级人民政府公安机关审查许可。符合法定条件的，自受理之日起二十个工作日内作出准予行政许可的书面决定；不符合法定条件的，依法作出不予行政许可的书面决定，并说明理由。
-/

/- 旅馆业行政许可书面决定。符合法定条件时应在受理后二十个工作日内书面准予。不符合法定条件时应书面不予并说明理由。 -/
inductive LicenseOutcome where
  | grant | deny
  deriving DecidableEq

def HotelLicenseDecision (qualifies written reasons : Bool) (workdays : Nat)
    (outcome : LicenseOutcome) : Prop :=
  if qualifies then written = true ∧ outcome = .grant ∧ workdays ≤ 20
  else written = true ∧ outcome = .deny ∧ reasons = true

theorem hotelLicenseDecisionBranches :
    HotelLicenseDecision true true false 20 .grant ∧
    HotelLicenseDecision false true true 20 .deny := by
  unfold HotelLicenseDecision
  decide

example : ¬ HotelLicenseDecision true true true 21 .grant := by
  unfold HotelLicenseDecision
  decide
example : ¬ HotelLicenseDecision false true false 10 .deny := by
  unfold HotelLicenseDecision
  decide

/- 原文
第十条　取得《特种行业许可证》的经营者变更名称、经营场所、法定代表人或者负责人等事项或者歇业的，应当在市场监督管理部门办理变更登记或者歇业备案后三日内，向作出行政许可决定的公安机关备案。
-/

/- 旅馆业经营事项变更或歇业后的备案。持证经营者变更名称、经营场所、法定代表人或负责人，或者歇业，在办理相应市场登记或备案后三日内向原许可决定机关备案。 -/
inductive HotelFilingEvent where
  | nameChange | premisesChange | legalRepresentativeChange | responsiblePersonChange | closure
  deriving DecidableEq

def HotelFilingRequired (licensed : Bool) (event : HotelFilingEvent)
    (changeRegistered closureFiled : Bool) : Prop :=
  licensed = true ∧
    (if event = .closure then closureFiled = true else changeRegistered = true)

def HotelFilingCompliant (licensed : Bool) (event : HotelFilingEvent)
    (changeRegistered closureFiled originalDecisionAuthority : Bool) (daysAfter : Nat) : Prop :=
  HotelFilingRequired licensed event changeRegistered closureFiled ∧
    originalDecisionAuthority = true ∧ daysAfter ≤ 3

theorem hotelFilingMeetsThirdDayLimit :
    HotelFilingCompliant true .nameChange true false true 3 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide

example : HotelFilingCompliant true .closure false true true 0 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide
example : ¬ HotelFilingCompliant true .premisesChange true false true 4 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide
example : ¬ HotelFilingCompliant true .closure true true false 2 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区特种行业治安管理条例»
