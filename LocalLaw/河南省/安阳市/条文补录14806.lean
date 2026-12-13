import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第五条（节选）　市、县（市、区）人民政府教育、自然资源和规划、住房城乡建设部门是中小学校、幼儿园规划建设主管部门，按照各自职责共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
按分工核对职责与协同记录
-/
def check_1854fdbb75aa_5 : Rule :=
  ⟨"市、县（市、区）人民政府教育、自然资源和规划、住房城乡建设部门是中小学校、幼儿园规划建设主管部门", "，按照各自职责", "共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作", .coordinated⟩
theorem rule_1854fdbb75aa_5 (e : Record) :
    confirmed check_1854fdbb75aa_5 e = true ↔ e.sameCase = true ∧
      e.scope check_1854fdbb75aa_5.bodies check_1854fdbb75aa_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1854fdbb75aa_5 e a = true :=
  confirmed_iff check_1854fdbb75aa_5 e
example : tests check_1854fdbb75aa_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
