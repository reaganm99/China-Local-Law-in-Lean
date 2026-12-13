import Std

/- 《山西省建设工程勘察设计管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
-/

namespace LocalLaw.«山西省».«本级».«山西省建设工程勘察设计管理条例»

/- 原文
第四十三条　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款。
-/

/- 单位罚款与直接责任人员的个人罚款。单位受罚且个人属于两类直接责任人员之一时，以单位罚款数额为基数适用百分之五至百分之十的闭区间 -/
inductive PersonnelRole where
  | directlyResponsibleManager
  | otherDirectlyResponsiblePerson
  | other
  deriving DecidableEq

def personnelFineWithinRange (unitFinedUnderRegulation : Bool) (role : PersonnelRole)
    (unitFine personalFine : Nat) : Prop :=
  unitFinedUnderRegulation = true ∧
    (role = .directlyResponsibleManager ∨ role = .otherDirectlyResponsiblePerson) ∧
    5 * unitFine ≤ 100 * personalFine ∧ 100 * personalFine ≤ 10 * unitFine

theorem personalFineRequiresUnitFineAndUpperBound {unitFined : Bool}
    {role : PersonnelRole} {unitFine personalFine : Nat}
    (h : personnelFineWithinRange unitFined role unitFine personalFine) :
    unitFined = true ∧ 100 * personalFine ≤ 10 * unitFine :=
  ⟨h.1, h.2.2.2⟩

example : personnelFineWithinRange true .directlyResponsibleManager 1000 50 := by
  unfold personnelFineWithinRange
  decide

example : ¬ personnelFineWithinRange true .otherDirectlyResponsiblePerson 1000 101 := by
  unfold personnelFineWithinRange
  decide

/- 原文
第四十六条　本条例规定的责令停业整顿、降低资质等级和吊销资质证书、资格证书的行政处罚，由颁发资质证书、资格证书的机关决定；其他行政处罚，由县级以上人民政府有关行政监督部门依据法定职权范围决定。
-/

/- 行政处罚决定机关的权限分配。列明的停业整顿、降级和吊销事项由发证机关决定，其他处罚要求相关行政监督部门达到县级以上并依法享有该职权 -/
inductive SurveyDesignPenalty where
  | suspensionForRectification
  | qualificationDowngrade
  | organizationCertificateRevocation
  | practitionerCertificateRevocation
  | other

def authorizedPenaltyAuthority (penalty : SurveyDesignPenalty)
    (certificateIssuer relevantSupervisoryDepartment countyLevelOrHigher
      withinStatutoryPowers : Bool) : Prop :=
  match penalty with
  | .suspensionForRectification | .qualificationDowngrade
  | .organizationCertificateRevocation | .practitionerCertificateRevocation =>
    certificateIssuer = true
  | .other =>
    relevantSupervisoryDepartment = true ∧ countyLevelOrHigher = true ∧
      withinStatutoryPowers = true

theorem otherPenaltyRequiresStatutoryJurisdiction
    {issuer department county powers : Bool}
    (h : authorizedPenaltyAuthority .other issuer department county powers) :
    department = true ∧ county = true ∧ powers = true :=
  h

example : authorizedPenaltyAuthority .qualificationDowngrade true false false false := by
  unfold authorizedPenaltyAuthority
  decide

example : ¬ authorizedPenaltyAuthority .other true true true false := by
  unfold authorizedPenaltyAuthority
  decide

end LocalLaw.«山西省».«本级».«山西省建设工程勘察设计管理条例»
