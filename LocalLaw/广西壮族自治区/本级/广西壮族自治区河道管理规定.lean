import Std

/- 《广西壮族自治区河道管理规定》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区河道管理规定»

/- 原文
第二十四条　城市、村庄集镇建设和发展不得占用河道滩地。沿河城市规划、村庄集镇建设规划的临河界限，由河道主管机关会同城乡规划、建设等有关部门，根据下列标准确定：
（一）有堤防的河道，在护堤地以外15至30米；
（二）无堤防的河道，在防洪规划治导线以外30至100米；
（三）已规划展宽的河道，在规划堤防护堤地以外15至30米。
编制沿河城市规划、村庄集镇建设规划时，应当事先征求河道主管机关的意见。
-/

/- 第二款。按已规划展宽、有堤防、无堤防确定临河界限的量距基准及区间。 -/
inductive RiverBoundaryDatum where
  | currentProtectionZone
  | floodControlAlignment
  | plannedProtectionZone

def riverBoundaryDistance (widening levee : Bool) (datum : RiverBoundaryDatum)
    (meters : Nat) : Prop :=
  if widening then datum = .plannedProtectionZone ∧ 15 ≤ meters ∧ meters ≤ 30
  else if levee then datum = .currentProtectionZone ∧ 15 ≤ meters ∧ meters ≤ 30
  else datum = .floodControlAlignment ∧ 30 ≤ meters ∧ meters ≤ 100

theorem plannedWideningUsesPlannedProtectionZone (levee : Bool)
    (datum : RiverBoundaryDatum) (meters : Nat) :
    riverBoundaryDistance true levee datum meters ↔
      datum = .plannedProtectionZone ∧ 15 ≤ meters ∧ meters ≤ 30 := Iff.rfl

example : riverBoundaryDistance false false .floodControlAlignment 100 := by
  unfold riverBoundaryDistance
  simp

example : ¬ riverBoundaryDistance false true .currentProtectionZone 31 := by
  unfold riverBoundaryDistance
  simp

/- 原文
第二十五条　市、县以河道为边界的，在河道两岸外侧5公里以内，以及跨市、县的河道，未经有关各方达成协议或者上一级河道主管机关批准，禁止单方面修建排水、阻水、引水、蓄水工程及河道整治工程。
-/

/- 全条之禁止条件。市县界河两岸外侧五公里以内或跨市县河道的列明工程，单方修建须具备协议或上一级主管机关批准。 -/
def unilateralRiverProjectBarred (boundaryRiver crossesJurisdictions listedWork
    unilateral agreement higherApproval : Bool) (outsideBankMeters : Nat) : Prop :=
  ((boundaryRiver = true ∧ outsideBankMeters ≤ 5000) ∨ crossesJurisdictions = true) ∧
    listedWork = true ∧ unilateral = true ∧ agreement = false ∧ higherApproval = false

theorem crossJurisdictionProjectNeedsApprovalWithoutAgreement
    (boundaryRiver higherApproval : Bool) (meters : Nat) :
    unilateralRiverProjectBarred boundaryRiver true true true false higherApproval meters ↔
      higherApproval = false := by
  simp [unilateralRiverProjectBarred]

example : unilateralRiverProjectBarred true false true true false false 5000 := by
  simp [unilateralRiverProjectBarred]

example : ¬ unilateralRiverProjectBarred true false true true false false 5001 := by
  simp [unilateralRiverProjectBarred]

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区河道管理规定»
