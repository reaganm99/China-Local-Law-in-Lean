import Std

/- 《伊春市城市绿化条例》
伊春市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市城市绿化条例»

/- 原文
第十六条　绿化工程的养护管理责任，建管交接日前由建设单位负责，建管交接日起由城市绿化行政主管部门或者绿化管理责任单位负责，法律、法规另有规定或者合同另有约定的除外。
-/

/- 建管交接前后的默认养护管理责任。法律法规另有规定或者合同另有约定时排除默认分工，否则交接日前由建设单位负责，自交接日起由主管部门或者责任单位负责 -/
inductive MaintenanceResponsibility where
  | constructionEntity
  | greeningAuthorityOrResponsibleEntity
  deriving DecidableEq

def defaultMaintenanceResponsibility
    (day handoverDay : Nat) (differentLawOrRegulation differentContract : Bool) :
    Option MaintenanceResponsibility :=
  if differentLawOrRegulation || differentContract then none
  else if day < handoverDay then some .constructionEntity
  else some .greeningAuthorityOrResponsibleEntity

theorem handover_day_begins_post_handover_responsibility
    (day handoverDay : Nat) (reached : handoverDay ≤ day) :
    defaultMaintenanceResponsibility day handoverDay false false =
      some .greeningAuthorityOrResponsibleEntity := by
  simp [defaultMaintenanceResponsibility, Nat.not_lt.mpr reached]

example : defaultMaintenanceResponsibility 9 10 false false = some .constructionEntity := by decide
example : defaultMaintenanceResponsibility 10 10 false false =
    some .greeningAuthorityOrResponsibleEntity := by decide
example : defaultMaintenanceResponsibility 10 10 false true = none := by decide

/- 原文
第三十六条　违反本条例第二十一条、第二十二条规定，擅自改变城市绿化用地性质的，或者擅自占用城市绿地、临时占用城市绿地超过批准期限拒不返还的，由城市绿化行政主管部门责令限期退还、恢复绿地，并按照绿地占用、挖掘赔偿费标准处以一至三倍罚款。
-/

/- 违规改变绿化用地性质及占用城市绿地的处理。符合本条列明的违法情形时，由绿化主管部门责令限期退还、恢复绿地，罚款为赔偿费标准的一至三倍 -/
def greeningLandViolation
    (unauthorizedChange unauthorizedOccupation temporaryOccupation expired refusesReturn : Bool) :
    Bool :=
  unauthorizedChange || unauthorizedOccupation || (temporaryOccupation && expired && refusesReturn)

def greeningLandFine
    (unauthorizedChange unauthorizedOccupation temporaryOccupation expired refusesReturn : Bool)
    (compensationFee fine : Nat) : Prop :=
  greeningLandViolation unauthorizedChange unauthorizedOccupation temporaryOccupation
    expired refusesReturn = true ∧ compensationFee ≤ fine ∧ fine ≤ 3 * compensationFee

theorem temporary_occupation_fine_requires_overstay_and_refusal
    (expired refusesReturn : Bool) (compensationFee fine : Nat) :
    greeningLandFine false false true expired refusesReturn compensationFee fine ↔
      expired = true ∧ refusesReturn = true ∧ compensationFee ≤ fine ∧
        fine ≤ 3 * compensationFee := by
  simp [greeningLandFine, greeningLandViolation, Bool.and_eq_true, and_assoc]

example : greeningLandFine false false true true true 100 300 := by
  unfold greeningLandFine
  decide

example : ¬ greeningLandFine false false true true false 100 200 := by
  unfold greeningLandFine
  decide

example : ¬ greeningLandFine true false false false false 100 301 := by
  unfold greeningLandFine
  decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市城市绿化条例»
