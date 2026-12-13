import Std

/- 《山西省建筑市场管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
-/

namespace LocalLaw.«山西省».«本级».«山西省建筑市场管理条例»

/- 原文
第三十八条　县级以上人民政府住房和城乡建设主管部门对建设工程企业资质依法实施监督管理时，通过单位注册登记的信息无法联系到建筑市场主体，向社会公告三个月后，相关建筑市场主体未作出回应的，可以按照不再符合资质标准要求予以处置。
-/

/- 建设工程企业资质监督管理。登记信息无法联系、向社会公告满三个月且未回应时，主管部门可以按不再符合资质标准要求处置 -/
def mayDisposeQualification (unreachable announced unanswered : Bool) (months : Nat) : Bool :=
  unreachable && announced && decide (3 ≤ months) && unanswered

theorem qualificationDispositionConditions (unreachable announced unanswered : Bool) (months : Nat) :
    mayDisposeQualification unreachable announced unanswered months = true ↔
      unreachable = true ∧ announced = true ∧ 3 ≤ months ∧ unanswered = true := by
  simp [mayDisposeQualification, Bool.and_eq_true, and_assoc]

example : mayDisposeQualification true true true 3 = true := by decide
example : mayDisposeQualification true true true 2 = false := by decide
example : mayDisposeQualification true true false 3 = false := by decide

/- 原文
第四十条　建设工程项目取得施工许可证后不再满足开工条件的，县级以上人民政府住房和城乡建设主管部门应当责令停止建设，限期整改。
-/

/- 施工许可后开工条件监督。取得施工许可证后不再满足开工条件的，主管部门须同时责令停建和限期整改 -/
def requiredConstructionOrders (permit lostConditions : Bool) : Bool × Bool :=
  (permit && lostConditions, permit && lostConditions)

theorem postPermitOrdersRequired (permit lostConditions : Bool) :
    requiredConstructionOrders permit lostConditions = (true, true) ↔
      permit = true ∧ lostConditions = true := by
  cases permit <;> cases lostConditions <;> decide

example : requiredConstructionOrders true true = (true, true) := by decide
example : requiredConstructionOrders true false = (false, false) := by decide

end LocalLaw.«山西省».«本级».«山西省建筑市场管理条例»
