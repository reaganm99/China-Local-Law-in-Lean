import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第四条（节选）　发展改革、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、交通运输、城市管理、水行政、农业农村、商务、市场监管、大数据管理等有关部门，按照各自职责，共同做好机动车和非道路移动机械排气污染防治的监督管理。
按分工核对职责与协同记录
-/
def check_d63706766b0d_4 : Rule :=
  ⟨"发展改革、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、交通运输、城市管理、水行政、农业农村、商务、市场监管、大数据管理等有关部门", "，按照各自职责，", "共同做好机动车和非道路移动机械排气污染防治的监督管理", .coordinated⟩
theorem rule_d63706766b0d_4 (e : Record) :
    confirmed check_d63706766b0d_4 e = true ↔ e.sameCase = true ∧
      e.scope check_d63706766b0d_4.bodies check_d63706766b0d_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d63706766b0d_4 e a = true :=
  confirmed_iff check_d63706766b0d_4 e
example : tests check_d63706766b0d_4 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第六条（节选）　发展改革、公安、民政、财政、自然资源和规划、住房城乡建设、交通运输、城市管理、水行政、农业农村、畜牧、文化广电和旅游、卫生健康、应急管理等部门和沙澧河建设运行保障中心按照各自职责，做好水源地保护相关工作。
按分工核对各方职责与具体任务
-/
def check_3f0334e0b49b_6 : Rule :=
  ⟨"发展改革、公安、民政、财政、自然资源和规划、住房城乡建设、交通运输、城市管理、水行政、农业农村、畜牧、文化广电和旅游、卫生健康、应急管理等部门和沙澧河建设运行保障中心", "按照各自职责，", "做好水源地保护相关工作", .separate⟩
theorem rule_3f0334e0b49b_6 (e : Record) :
    confirmed check_3f0334e0b49b_6 e = true ↔ e.sameCase = true ∧
      e.scope check_3f0334e0b49b_6.bodies check_3f0334e0b49b_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_3f0334e0b49b_6 e a = true :=
  confirmed_iff check_3f0334e0b49b_6 e
example : tests check_3f0334e0b49b_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第五条（节选）　市、舞阳县人民政府发展改革、教育、公安、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、农业农村、文化广电和旅游、应急管理、审计、市场监管、消防救援等部门和机构在各自职责范围内，负责贾湖遗址保护相关工作。
按分工核对各方职责与具体任务
-/
def check_76d96d07e4de_5 : Rule :=
  ⟨"市、舞阳县人民政府发展改革、教育、公安、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、农业农村、文化广电和旅游、应急管理、审计、市场监管、消防救援等部门和机构", "在各自职责范围内，", "负责贾湖遗址保护相关工作", .separate⟩
theorem rule_76d96d07e4de_5 (e : Record) :
    confirmed check_76d96d07e4de_5 e = true ↔ e.sameCase = true ∧
      e.scope check_76d96d07e4de_5.bodies check_76d96d07e4de_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_76d96d07e4de_5 e a = true :=
  confirmed_iff check_76d96d07e4de_5 e
example : tests check_76d96d07e4de_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
