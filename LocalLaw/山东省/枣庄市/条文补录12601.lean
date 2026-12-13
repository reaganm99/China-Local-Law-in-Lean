import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第五条（节选）　发展改革、经信、水利渔业、财政、国土资源、公安、卫生计生、交通运输、农业、林业、畜牧兽医、安监、规划、住房城乡建设、城市管理、工商、旅游等部门，按照各自职责做好饮用水水源保护工作。
按分工核对各方职责与具体任务
-/
def check_c4070f56d359_5 : Rule :=
  ⟨"发展改革、经信、水利渔业、财政、国土资源、公安、卫生计生、交通运输、农业、林业、畜牧兽医、安监、规划、住房城乡建设、城市管理、工商、旅游等部门", "，按照各自职责", "做好饮用水水源保护工作", .separate⟩
theorem rule_c4070f56d359_5 (e : Record) :
    confirmed check_c4070f56d359_5 e = true ↔ e.sameCase = true ∧
      e.scope check_c4070f56d359_5.bodies check_c4070f56d359_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c4070f56d359_5 e a = true :=
  confirmed_iff check_c4070f56d359_5 e
example : tests check_c4070f56d359_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
