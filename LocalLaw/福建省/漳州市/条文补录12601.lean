import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第五条（节选）　市、县级人民政府发展和改革、教育、财政、农业农村、商务、市场监督管理以及其他有关主管部门按照职责分工协同做好生活垃圾的管理工作。
按分工核对职责与协同记录
-/
def check_cbaa54626751_5 : Rule :=
  ⟨"市、县级人民政府发展和改革、教育、财政、农业农村、商务、市场监督管理以及其他有关主管部门", "按照职责分工", "协同做好生活垃圾的管理工作", .coordinated⟩
theorem rule_cbaa54626751_5 (e : Record) :
    confirmed check_cbaa54626751_5 e = true ↔ e.sameCase = true ∧
      e.scope check_cbaa54626751_5.bodies check_cbaa54626751_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_cbaa54626751_5 e a = true :=
  confirmed_iff check_cbaa54626751_5 e
example : tests check_cbaa54626751_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
