import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第六条（节选）　延安市发展计划、财政、公安、工商、文化、环境保护、城市规划、国土资源、旅游等有关行政管理部门和行政管理机构，应当在各自的职责范围内，配合文物行政管理机构做好延安革命遗址保护工作。
按分工核对职责与配合记录
-/
def check_da67c7d32c61_6 : Rule :=
  ⟨"延安市发展计划、财政、公安、工商、文化、环境保护、城市规划、国土资源、旅游等有关行政管理部门和行政管理机构", "，应当在各自的职责范围内，", "配合文物行政管理机构做好延安革命遗址保护工作", .support⟩
theorem rule_da67c7d32c61_6 (e : Record) :
    confirmed check_da67c7d32c61_6 e = true ↔ e.sameCase = true ∧
      e.scope check_da67c7d32c61_6.bodies check_da67c7d32c61_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_da67c7d32c61_6 e a = true :=
  confirmed_iff check_da67c7d32c61_6 e
example : tests check_da67c7d32c61_6 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第五条（节选）　发展改革、自然资源、住房城乡建设、公安、水利、林业、市场监管等有关行政主管部门，依照各自职责，协助交通运输主管部门做好公路路政管理工作。
按分工核对职责与配合记录
-/
def check_ac112346eb59_5 : Rule :=
  ⟨"发展改革、自然资源、住房城乡建设、公安、水利、林业、市场监管等有关行政主管部门", "，依照各自职责，", "协助交通运输主管部门做好公路路政管理工作", .support⟩
theorem rule_ac112346eb59_5 (e : Record) :
    confirmed check_ac112346eb59_5 e = true ↔ e.sameCase = true ∧
      e.scope check_ac112346eb59_5.bodies check_ac112346eb59_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ac112346eb59_5 e a = true :=
  confirmed_iff check_ac112346eb59_5 e
example : tests check_ac112346eb59_5 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第五条（节选）　县级以上人民政府教育、公安、民政、司法行政、财政、人力资源和社会保障、住房和城乡建设、文化和旅游、卫生健康、广播电视等部门，应当在各自职责范围内做好见义勇为人员奖励和保护的相关工作。
按分工核对各方职责与具体任务
-/
def check_4ca281ff9f8d_5 : Rule :=
  ⟨"县级以上人民政府教育、公安、民政、司法行政、财政、人力资源和社会保障、住房和城乡建设、文化和旅游、卫生健康、广播电视等部门", "，应当在各自职责范围内", "做好见义勇为人员奖励和保护的相关工作", .separate⟩
theorem rule_4ca281ff9f8d_5 (e : Record) :
    confirmed check_4ca281ff9f8d_5 e = true ↔ e.sameCase = true ∧
      e.scope check_4ca281ff9f8d_5.bodies check_4ca281ff9f8d_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4ca281ff9f8d_5 e a = true :=
  confirmed_iff check_4ca281ff9f8d_5 e
example : tests check_4ca281ff9f8d_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、人力资源社会保障、公安、文化旅游、卫生健康、住房城乡建设、自然资源、民政、市场监督管理、税务等有关部门在各自的职责范围内负责义务教育实施工作。
按分工核对各方职责与具体任务
-/
def check_d267e6151080_6 : Rule :=
  ⟨"县级以上人民政府发展改革、财政、人力资源社会保障、公安、文化旅游、卫生健康、住房城乡建设、自然资源、民政、市场监督管理、税务等有关部门", "在各自的职责范围内", "负责义务教育实施工作", .separate⟩
theorem rule_d267e6151080_6 (e : Record) :
    confirmed check_d267e6151080_6 e = true ↔ e.sameCase = true ∧
      e.scope check_d267e6151080_6.bodies check_d267e6151080_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d267e6151080_6 e a = true :=
  confirmed_iff check_d267e6151080_6 e
example : tests check_d267e6151080_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四条（节选）　民政、教育、公安、卫生健康、宣传、网信、发展和改革、司法行政、财政、人力资源和社会保障、应急管理、交通运输、文化和旅游、市场监督管理、广播电视、体育等有关部门，按照各自职责做好未成年人保护工作。
按分工核对各方职责与具体任务
-/
def check_22c5cd8c48b6_4 : Rule :=
  ⟨"民政、教育、公安、卫生健康、宣传、网信、发展和改革、司法行政、财政、人力资源和社会保障、应急管理、交通运输、文化和旅游、市场监督管理、广播电视、体育等有关部门", "，按照各自职责", "做好未成年人保护工作", .separate⟩
theorem rule_22c5cd8c48b6_4 (e : Record) :
    confirmed check_22c5cd8c48b6_4 e = true ↔ e.sameCase = true ∧
      e.scope check_22c5cd8c48b6_4.bodies check_22c5cd8c48b6_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_22c5cd8c48b6_4 e a = true :=
  confirmed_iff check_22c5cd8c48b6_4 e
example : tests check_22c5cd8c48b6_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第五条（节选）　县级以上人力资源社会保障行政部门及其他有关部门在各自职责范围内，分别负责有关的民办教育工作。
按分工核对各方职责与具体任务
-/
def check_87562f6119c7_5 : Rule :=
  ⟨"县级以上人力资源社会保障行政部门及其他有关部门", "在各自职责范围内，", "分别负责有关的民办教育工作", .separate⟩
theorem rule_87562f6119c7_5 (e : Record) :
    confirmed check_87562f6119c7_5 e = true ↔ e.sameCase = true ∧
      e.scope check_87562f6119c7_5.bodies check_87562f6119c7_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_87562f6119c7_5 e a = true :=
  confirmed_iff check_87562f6119c7_5 e
example : tests check_87562f6119c7_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
