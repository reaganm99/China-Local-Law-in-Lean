import Std

/- 《杭州市城乡规划条例》
杭州市人民代表大会常务委员会 · 索引公布日 2017-12-08，施行日 2017-12-08
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城乡规划条例»

/- 原文
第三十六条　在建设用地规划许可证核定的用地界限（含项目建设用地和周边公共用地）内，按规定应当予以拆除的原有建筑物、构筑物和其他因施工需要临时搭建的设施，建设单位或者个人应当在申请建设工程竣工规划核实前自行拆除并清理完场地。
-/

/- 竣工规划核实申请前的拆除和清场。在核定用地界限内属于应拆范围时，申请前须自行拆除并清场。 -/
abbrev article36PreApplication
    (withinApprovedBoundary demolitionRequired selfDemolished siteCleared : Bool) : Prop :=
  (withinApprovedBoundary = true ∧ demolitionRequired = true) →
    selfDemolished = true ∧ siteCleared = true

theorem article36_clearing_required :
    ¬ article36PreApplication true true true false := by
  decide

example : article36PreApplication true true true true := by decide
example : ¬ article36PreApplication true true false true := by decide
example : article36PreApplication true false false false := by decide

/- 原文
第三十七条　在建设工程施工期间以及竣工阶段，市、县（市）人民政府城乡规划主管部门应当对城乡规划区内建设工程是否符合规划要求进行检查，任何单位和个人不得阻挠。
-/

/- 规划检查的阶段及不得阻挠。对城乡规划区内工程，市、县（市）人民政府城乡规划主管部门在施工和竣工阶段应当检查规划符合性；单位和个人均不得阻挠此类检查。 -/
inductive Article37Phase where
  | construction
  | completion
  | other

inductive Article37Authority where
  | competentMunicipalPlanningDepartment
  | competentCountyLevelPlanningDepartment
  | other

inductive Article37InterferingParty where
  | organization
  | individual

def article37CoveredPhase : Article37Phase → Bool
  | .construction | .completion => true
  | .other => false

def article37CompetentAuthority : Article37Authority → Bool
  | .competentMunicipalPlanningDepartment | .competentCountyLevelPlanningDepartment => true
  | .other => false

def article37InspectionRequired (insidePlanningArea : Bool)
    (phase : Article37Phase) (authority : Article37Authority) : Bool :=
  insidePlanningArea && article37CoveredPhase phase && article37CompetentAuthority authority

def article37InspectionDutyMet (insidePlanningArea : Bool)
    (phase : Article37Phase) (authority : Article37Authority)
    (planningComplianceChecked : Bool) : Bool :=
  !article37InspectionRequired insidePlanningArea phase authority || planningComplianceChecked

def article37NonObstructionDutyMet (insidePlanningArea : Bool)
    (phase : Article37Phase) (authority : Article37Authority)
    (inspectionTakingPlace : Bool) (party : Article37InterferingParty)
    (obstructs : Bool) : Bool :=
  match party with
  | .organization | .individual =>
      !(article37InspectionRequired insidePlanningArea phase authority &&
        inspectionTakingPlace && obstructs)

theorem article37_inspection_both_stages (phase : Article37Phase)
    (authority : Article37Authority) (party : Article37InterferingParty)
    (hPhase : article37CoveredPhase phase = true)
    (hAuthority : article37CompetentAuthority authority = true) :
    article37InspectionDutyMet true phase authority false = false ∧
    article37NonObstructionDutyMet true phase authority true party true = false := by
  constructor
  · simp [article37InspectionDutyMet, article37InspectionRequired, hPhase, hAuthority]
  · cases party <;>
      simp [article37NonObstructionDutyMet, article37InspectionRequired, hPhase, hAuthority]

example : article37InspectionDutyMet true .construction .competentMunicipalPlanningDepartment
    true = true := rfl
example : article37InspectionDutyMet true .completion .competentCountyLevelPlanningDepartment
    false = false := rfl
example : article37InspectionDutyMet true .other .competentMunicipalPlanningDepartment
    false = true := rfl
example : article37InspectionDutyMet false .construction .competentMunicipalPlanningDepartment
    false = true := rfl
example : article37InspectionDutyMet true .completion .other false = true := rfl
example : article37NonObstructionDutyMet true .construction .competentMunicipalPlanningDepartment
    true .organization true = false := rfl
example : article37NonObstructionDutyMet true .completion .competentCountyLevelPlanningDepartment
    true .individual false = true := rfl
example : article37NonObstructionDutyMet true .other .competentMunicipalPlanningDepartment
    true .individual true = true := rfl
example : article37NonObstructionDutyMet false .construction .competentMunicipalPlanningDepartment
    true .organization true = true := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市城乡规划条例»
