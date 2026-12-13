import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第六条（节选）　市、浮梁县人民政府发展改革、公安、民政、财政、自然资源和规划、生态环境、住房和城乡建设、水利、农业农村、文化广电新闻出版旅游、卫生健康、林业、市场监督、城市管理、宗教等主管部门按照职责分工，负责风景名胜区的有关监督管理工作。
按分工核对各方职责与具体任务
-/
def check_c261f9d6802e_6 : Rule :=
  ⟨"市、浮梁县人民政府发展改革、公安、民政、财政、自然资源和规划、生态环境、住房和城乡建设、水利、农业农村、文化广电新闻出版旅游、卫生健康、林业、市场监督、城市管理、宗教等主管部门", "按照职责分工，", "负责风景名胜区的有关监督管理工作", .separate⟩
theorem rule_c261f9d6802e_6 (e : Record) :
    confirmed check_c261f9d6802e_6 e = true ↔ e.sameCase = true ∧
      e.scope check_c261f9d6802e_6.bodies check_c261f9d6802e_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c261f9d6802e_6 e a = true :=
  confirmed_iff check_c261f9d6802e_6 e
example : tests check_c261f9d6802e_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
