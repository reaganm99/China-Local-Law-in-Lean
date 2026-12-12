import Std

/- 《江苏省水路交通运输条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水路交通运输条例»

/- 原文
第十六条　需同时使用土地、港口岸线和水域的港口设施项目，其所需的土地、港口岸线、水域应当由同一主体使用，使用期限应当一致。
-/

/- 同时使用三类资源的港口设施项目。土地、港口岸线和水域由同一主体使用，使用期限一致。 -/
def Art16ResourceAgreement (landUser shoreUser waterUser landTerm shoreTerm waterTerm : Nat) : Prop :=
  landUser = shoreUser ∧ shoreUser = waterUser ∧
    landTerm = shoreTerm ∧ shoreTerm = waterTerm

theorem art16_land_water_agree (lu su wu lt st wt : Nat)
    (h : Art16ResourceAgreement lu su wu lt st wt) : lu = wu ∧ lt = wt :=
  ⟨h.1.trans h.2.1, h.2.2.1.trans h.2.2.2⟩

example : Art16ResourceAgreement 1 1 1 30 30 30 := by
  unfold Art16ResourceAgreement
  decide

example : ¬ Art16ResourceAgreement 1 1 1 30 30 20 := by
  unfold Art16ResourceAgreement
  decide

/- 原文
第五十二条　内河交通事故引起的损害赔偿争议，可以申请交通运输综合执法机构调解。已经起诉或者申请仲裁的，交通运输综合执法机构不受理调解申请；已经受理的，终止调解。
-/

/- 内河交通事故损害赔偿争议调解。当事人已经起诉或者申请仲裁的，未受理的调解申请不予受理，已经受理的终止调解。 -/
inductive Art52MediationAction where
  | refuseApplication
  | terminateMediation
  | noProceduralBar
  deriving DecidableEq

def art52MediationAction (litigation arbitration accepted : Bool) : Art52MediationAction :=
  if litigation || arbitration then
    if accepted then .terminateMediation else .refuseApplication
  else .noProceduralBar

theorem art52_arbitration_ends_pending_mediation (litigation : Bool) :
    art52MediationAction litigation true true = .terminateMediation := by
  cases litigation <;> rfl

example : art52MediationAction true false false = .refuseApplication := rfl

example : art52MediationAction false false true ≠ .terminateMediation := by
  decide

end LocalLaw.«江苏省».«本级».«江苏省水路交通运输条例»
