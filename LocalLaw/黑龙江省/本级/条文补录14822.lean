import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第五条（节选）　各级人民政府的其他有关职能部门，在各自职责范围内负责体育场所管理工作。
按分工核对各方职责与具体任务
-/
def check_c19d20ccd193_5 : Rule :=
  ⟨"各级人民政府的其他有关职能部门", "，在各自职责范围内", "负责体育场所管理工作", .separate⟩
theorem rule_c19d20ccd193_5 (e : Record) :
    confirmed check_c19d20ccd193_5 e = true ↔ e.sameCase = true ∧
      e.scope check_c19d20ccd193_5.bodies check_c19d20ccd193_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c19d20ccd193_5 e a = true :=
  confirmed_iff check_c19d20ccd193_5 e
example : tests check_c19d20ccd193_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第五条（节选）　各级工商行政管理、财政、税务、金融等有关部门应在各自的职责范围内做好技术市场管理工作。
按分工核对各方职责与具体任务
-/
def check_67b1e7f64844_5 : Rule :=
  ⟨"各级工商行政管理、财政、税务、金融等有关部门", "应在各自的职责范围内", "做好技术市场管理工作", .separate⟩
theorem rule_67b1e7f64844_5 (e : Record) :
    confirmed check_67b1e7f64844_5 e = true ↔ e.sameCase = true ∧
      e.scope check_67b1e7f64844_5.bodies check_67b1e7f64844_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_67b1e7f64844_5 e a = true :=
  confirmed_iff check_67b1e7f64844_5 e
example : tests check_67b1e7f64844_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
