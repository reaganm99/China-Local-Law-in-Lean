import Std

/- 《山西省高速公路管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-11-22，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
-/

namespace LocalLaw.«山西省».«本级».«山西省高速公路管理条例»

/- 原文
第十条　省人民政府交通运输主管部门应当制定高速公路养护工程预算定额并动态调整。
高速公路经营者应当按照前款规定的定额保障所需养护资金，编制年度养护实施计划，并向省人民政府交通运输主管部门报告。
-/

/- 省级养护预算定额及高速公路经营者年度养护工作。经营者按定额保障养护资金，编制年度实施计划并向省交通运输主管部门报告。 -/
def annualMaintenanceComplete (fundedByQuota annualPlan reportToProvincialTransport : Bool) : Bool :=
  fundedByQuota && annualPlan && reportToProvincialTransport

theorem annualMaintenanceRequiresFundingPlanAndReport
    (funded planned reported : Bool) :
    annualMaintenanceComplete funded planned reported = true ↔
      funded = true ∧ planned = true ∧ reported = true := by
  cases funded <;> cases planned <;> cases reported <;> decide

example : annualMaintenanceComplete true true true = true := by decide
example : annualMaintenanceComplete true true false = false := by decide

/- 原文
第十六条　除高速公路及其附属设施外，上跨高速公路的桥梁、下穿高速公路的道路以及连接线，应当在建成验收合格后移交当地交通运输主管部门或者其他产权单位管理和养护。
-/

/- 上跨桥梁、下穿道路及连接线的移交条件。高速公路及其附属设施属于除外情形，适用设施建成且验收合格后移交。 -/
inductive CrossingFacility where
  | overheadBridge
  | underpassingRoad
  | connector
  | other
  deriving DecidableEq

def handoverRequired (facility : CrossingFacility)
    (expresswayOrAccessory completed accepted : Bool) : Bool :=
  match facility with
  | .overheadBridge | .underpassingRoad | .connector =>
    !expresswayOrAccessory && completed && accepted
  | .other => false

theorem handoverRequiresCompletionAndAcceptance
    (facility : CrossingFacility) (excluded completed accepted : Bool)
    (required : handoverRequired facility excluded completed accepted = true) :
    excluded = false ∧ completed = true ∧ accepted = true := by
  cases facility <;> cases excluded <;> cases completed <;> cases accepted <;>
    simp_all [handoverRequired]

example : handoverRequired .overheadBridge false true true = true := by decide
example : handoverRequired .underpassingRoad false true false = false := by decide
example : handoverRequired .connector true true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省高速公路管理条例»
