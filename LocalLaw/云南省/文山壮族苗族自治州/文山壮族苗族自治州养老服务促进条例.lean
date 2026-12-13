import Std

/- 《文山壮族苗族自治州养老服务促进条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州养老服务促进条例»

/- 原文
第二十四条　设立养老服务机构，应当依法办理相关登记手续，方可开展服务活动。
（一）设立非营利性养老服务机构，经批准设置为事业单位的，应当依法向事业单位登记管理机关办理登记手续；符合社会服务机构登记条件的，应当依法向民政部门办理登记手续。
（二）设立营利性养老服务机构，应当依法向市场监管部门办理登记手续。
养老服务机构应当在收住老年人后10个工作日以内按照规定向民政部门办理备案；备案信息发生变化的，应当及时办理变更手续。
-/

/- 登记与收住后的备案期限。设立养老服务机构须先依法办理相关登记才可开展服务，收住老年人后十个工作日内须按规定向民政部门备案。 -/
def admissionAdministration (registeredBeforeService : Bool) (filingDelay : Option Nat) : Prop :=
  registeredBeforeService = true ∧
    match filingDelay with
    | some workdays => workdays ≤ 10
    | none => False

theorem late_filing_violates_admission_rule {registered : Bool} {workdays : Nat}
    (h : 10 < workdays) : ¬ admissionAdministration registered (some workdays) := by
  intro valid
  exact (Nat.not_lt_of_ge valid.2) h

example : admissionAdministration true (some 10) := by
  unfold admissionAdministration
  decide

example : ¬ admissionAdministration true (some 11) := by
  unfold admissionAdministration
  decide

example : ¬ admissionAdministration false (some 1) := by
  unfold admissionAdministration
  decide

/- 原文
第二十五条　政府投资兴办的养老服务机构和公建民营养老服务机构在满足特困老年人集中供养需求的前提下，剩余床位可以向社会开放，优先为经济困难失能、计划生育特殊家庭老年人提供无偿或者低收费托养服务，收益用于支持机构内兜底保障对象养老服务及自身发展需要。
支持民办养老服务机构接收城乡特困老年人以及政府承担照料责任的其他老年人。
-/

/- 公办及公建民营机构剩余床位开放。政府投资兴办和公建民营机构在满足特困老年人集中供养需求后，才可以向社会开放剩余床位。 -/
inductive FacilityKind where
  | governmentFunded | publiclyBuiltPrivatelyRun | other
  deriving DecidableEq

def remainingBedsMayOpen (kind : FacilityKind) (supportNeedsMet : Bool) (remainingBeds : Nat) : Prop :=
  (kind = .governmentFunded ∨ kind = .publiclyBuiltPrivatelyRun) ∧
    supportNeedsMet = true ∧ 0 < remainingBeds

theorem publicOpening_requires_supply_and_capacity {kind : FacilityKind}
    {supportNeedsMet : Bool} {remainingBeds : Nat}
    (h : remainingBedsMayOpen kind supportNeedsMet remainingBeds) :
    supportNeedsMet = true ∧ 0 < remainingBeds := h.2

example : remainingBedsMayOpen .publiclyBuiltPrivatelyRun true 1 := by
  unfold remainingBedsMayOpen
  decide

example : ¬ remainingBedsMayOpen .governmentFunded false 5 := by
  unfold remainingBedsMayOpen
  decide

example : ¬ remainingBedsMayOpen .governmentFunded true 0 := by
  unfold remainingBedsMayOpen
  decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州养老服务促进条例»


/- 《文山壮族苗族自治州养老服务促进条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州养老服务促进条例».Extra33

/- 原文
第三十三条　养老服务机构与医疗机构应该开展双向合作，形成医疗护理与养老服务之间的转介机制，建立康复病床、医疗巡诊、预约就医、双向转诊、急诊急救以及远程会诊等医疗服务绿色通道。
-/

/- 养老机构和医疗机构的合作安排。养老机构与医疗机构应建立双向合作及医疗护理与养老服务的转介机制 -/
def elderCareReciprocalReferral (elderCareProvider medicalProvider reciprocalCooperation referralMechanism : Bool) : Bool :=
  elderCareProvider && medicalProvider && reciprocalCooperation && referralMechanism

theorem elderCareReciprocalReferralBoundary :
    elderCareReciprocalReferral true true true true = true ∧ elderCareReciprocalReferral true true true false = false := by decide

example : elderCareReciprocalReferral true true true true = true := by decide
example : elderCareReciprocalReferral true true true false = false := by decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州养老服务促进条例».Extra33
