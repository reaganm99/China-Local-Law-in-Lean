import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第五条（节选）　发展改革、公安、财政、教育、商务、国有资产监督管理、人力资源和社会保障、科学技术、市场监督管理、生态环境、自然资源和规划、住房城乡建设、城市管理综合行政执法、行政审批等部门，应当按照各自职责，做好相关工作。
按分工核对各方职责与具体任务
-/
def check_138f7bc1137a_5 : Rule :=
  ⟨"发展改革、公安、财政、教育、商务、国有资产监督管理、人力资源和社会保障、科学技术、市场监督管理、生态环境、自然资源和规划、住房城乡建设、城市管理综合行政执法、行政审批等部门", "，应当按照各自职责，", "做好相关工作", .separate⟩
theorem rule_138f7bc1137a_5 (e : Record) :
    confirmed check_138f7bc1137a_5 e = true ↔ e.sameCase = true ∧
      e.scope check_138f7bc1137a_5.bodies check_138f7bc1137a_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_138f7bc1137a_5 e a = true :=
  confirmed_iff check_138f7bc1137a_5 e
example : tests check_138f7bc1137a_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第三条（节选）　发展改革、公安、自然资源和规划、生态环境、住房城乡建设、行政审批、市场监督管理、卫生健康、水利等有关行政主管部门，根据各自的职责，做好市政工程设施的建设和管理工作。
按分工核对各方职责与具体任务
-/
def check_935e61382b9c_3 : Rule :=
  ⟨"发展改革、公安、自然资源和规划、生态环境、住房城乡建设、行政审批、市场监督管理、卫生健康、水利等有关行政主管部门", "，根据各自的职责，", "做好市政工程设施的建设和管理工作", .separate⟩
theorem rule_935e61382b9c_3 (e : Record) :
    confirmed check_935e61382b9c_3 e = true ↔ e.sameCase = true ∧
      e.scope check_935e61382b9c_3.bodies check_935e61382b9c_3.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_935e61382b9c_3 e a = true :=
  confirmed_iff check_935e61382b9c_3 e
example : tests check_935e61382b9c_3 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第四条（节选）　发展改革、财政、公安、自然资源和规划、住房和城乡建设、交通运输、工业和信息化、水利、农业农村、卫生健康、商务、市场监督管理、应急管理、城市管理、科学技术、行政审批、文化广电和旅游、机关事务管理、海洋口岸和港航管理、气象、邮政管理等部门应当按照各自职责，做好生态环境保护的相关工作。
按分工核对各方职责与具体任务
-/
def check_f9474c35c808_4 : Rule :=
  ⟨"发展改革、财政、公安、自然资源和规划、住房和城乡建设、交通运输、工业和信息化、水利、农业农村、卫生健康、商务、市场监督管理、应急管理、城市管理、科学技术、行政审批、文化广电和旅游、机关事务管理、海洋口岸和港航管理、气象、邮政管理等部门", "应当按照各自职责，", "做好生态环境保护的相关工作", .separate⟩
theorem rule_f9474c35c808_4 (e : Record) :
    confirmed check_f9474c35c808_4 e = true ↔ e.sameCase = true ∧
      e.scope check_f9474c35c808_4.bodies check_f9474c35c808_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f9474c35c808_4 e a = true :=
  confirmed_iff check_f9474c35c808_4 e
example : tests check_f9474c35c808_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
