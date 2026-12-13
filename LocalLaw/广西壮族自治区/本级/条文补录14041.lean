import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第五条（节选）　县级以上人民政府其他有关部门以及税务、海关、金融管理等部门，按照各自职责做好中小企业促进相关工作。
按分工核对各方职责与具体任务
-/
def check_1d5c2d7c2c8b_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门以及税务、海关、金融管理等部门", "，按照各自职责", "做好中小企业促进相关工作", .separate⟩
theorem rule_1d5c2d7c2c8b_5 (e : Record) :
    confirmed check_1d5c2d7c2c8b_5 e = true ↔ e.sameCase = true ∧
      e.scope check_1d5c2d7c2c8b_5.bodies check_1d5c2d7c2c8b_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1d5c2d7c2c8b_5 e a = true :=
  confirmed_iff check_1d5c2d7c2c8b_5 e
example : tests check_1d5c2d7c2c8b_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
