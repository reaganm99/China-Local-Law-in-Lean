import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第七条（节选）　网信、教育、公安、民政、生态环境、住房和城乡建设、交通运输、文化和旅游、卫生健康、城市管理和综合执法等主管部门，应当按照各自职责做好文明行为促进工作。
按分工核对各方职责与具体任务
-/
def check_26b1e29f03cf_7 : Rule :=
  ⟨"网信、教育、公安、民政、生态环境、住房和城乡建设、交通运输、文化和旅游、卫生健康、城市管理和综合执法等主管部门", "，应当按照各自职责", "做好文明行为促进工作", .separate⟩
theorem rule_26b1e29f03cf_7 (e : Record) :
    confirmed check_26b1e29f03cf_7 e = true ↔ e.sameCase = true ∧
      e.scope check_26b1e29f03cf_7.bodies check_26b1e29f03cf_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_26b1e29f03cf_7 e a = true :=
  confirmed_iff check_26b1e29f03cf_7 e
example : tests check_26b1e29f03cf_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
