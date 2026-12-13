import Std

/- 《邯郸市燃气管理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市燃气管理条例»

/- 原文
第七条　市、县级人民政府燃气行政主管部门会同自然资源和规划、发展改革等部门，组织编制本行政区域的燃气专项规划，报本级人民政府批准，并报上一级人民政府燃气行政主管部门备案。
-/

/- 燃气专项规划的审批与备案。市、县级燃气行政主管部门会同有关部门组织编制规划，报同级政府批准并向上一级政府燃气行政主管部门备案 -/
def gasPlanProcedure
    (jointlyPrepared approvedBySameLevel filedWithNextHigherGasAgency : Bool) : Bool :=
  jointlyPrepared && approvedBySameLevel && filedWithNextHigherGasAgency

theorem planRequiresApprovalAndFiling
    (jointlyPrepared approvedBySameLevel filedWithNextHigherGasAgency : Bool)
    (h : gasPlanProcedure jointlyPrepared approvedBySameLevel filedWithNextHigherGasAgency = true) :
    approvedBySameLevel = true ∧ filedWithNextHigherGasAgency = true := by
  simp [gasPlanProcedure, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : gasPlanProcedure true true true = true := by decide
example : gasPlanProcedure true true false = false := by decide

/- 原文
第三十三条　居民燃气用户自燃气计量装置以前（含计量装置）的燃气设施由燃气经营者负责运行、维护、抢修和更新改造；燃气计量装置之后的阀门、连接管、燃气燃烧器具等由燃气用户负责维护、更新。
非居民燃气用户和燃气经营者应当在供气用气合同中明确各自对燃气设施的管理责任。
-/

/- 居民维护更新责任和非居民合同责任。居民燃气计量装置之前及计量装置本身由经营者负责，装置之后的列明设施由用户维护更新；非居民责任须在合同中明确 -/
inductive GasFacilityPosition where
  | beforeMeter | meter | afterMeter
  deriving DecidableEq

inductive FacilityResponsibility where
  | operator | resident | specifiedInContract
  deriving DecidableEq

def maintenanceAndRenewal (residential : Bool) (position : GasFacilityPosition) :
    FacilityResponsibility :=
  if residential then
    match position with
    | .beforeMeter | .meter => .operator
    | .afterMeter => .resident
  else .specifiedInContract

theorem meterResponsibilityDependsOnUserCategory (residential : Bool) :
    maintenanceAndRenewal residential .meter = .operator ↔ residential = true := by
  cases residential <;> decide

example : maintenanceAndRenewal true .afterMeter = .resident := by decide
example : maintenanceAndRenewal false .meter ≠ .operator := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市燃气管理条例»
