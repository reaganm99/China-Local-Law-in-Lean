import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第六条（节选）　县级以上人民政府发展改革、工业和信息化、商务、财政、住房城乡建设、国土资源、民政、公安、税务、审计、工商行政管理、市场监督管理、国有资产监督管理等部门和机构，按照各自职责做好相关工作。
按分工核对各方职责与具体任务
-/
def check_62e00ae2e86d_6 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、商务、财政、住房城乡建设、国土资源、民政、公安、税务、审计、工商行政管理、市场监督管理、国有资产监督管理等部门和机构", "，按照各自职责", "做好相关工作", .separate⟩
theorem rule_62e00ae2e86d_6 (e : Record) :
    confirmed check_62e00ae2e86d_6 e = true ↔ e.sameCase = true ∧
      e.scope check_62e00ae2e86d_6.bodies check_62e00ae2e86d_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_62e00ae2e86d_6 e a = true :=
  confirmed_iff check_62e00ae2e86d_6 e
example : tests check_62e00ae2e86d_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第五条（节选）　大运河沿线县级以上人民政府发展改革、教育、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村等有关部门在各自的职责范围内，负责有关的大运河文化遗产保护利用工作。
按分工核对各方职责与具体任务
-/
def check_c9a2d7f9d701_5 : Rule :=
  ⟨"大运河沿线县级以上人民政府发展改革、教育、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村等有关部门", "在各自的职责范围内，", "负责有关的大运河文化遗产保护利用工作", .separate⟩
theorem rule_c9a2d7f9d701_5 (e : Record) :
    confirmed check_c9a2d7f9d701_5 e = true ↔ e.sameCase = true ∧
      e.scope check_c9a2d7f9d701_5.bodies check_c9a2d7f9d701_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c9a2d7f9d701_5 e a = true :=
  confirmed_iff check_c9a2d7f9d701_5 e
example : tests check_c9a2d7f9d701_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六条（节选）　县级以上人民政府发展和改革、公安、自然资源和规划、住房和城乡建设、交通运输、文化旅游、卫生健康、应急管理、市场监督管理、广播电视、行政审批、城市管理等部门按照各自职责，负责学校安全的有关工作。
按分工核对各方职责与具体任务
-/
def check_e731cc5329d4_6 : Rule :=
  ⟨"县级以上人民政府发展和改革、公安、自然资源和规划、住房和城乡建设、交通运输、文化旅游、卫生健康、应急管理、市场监督管理、广播电视、行政审批、城市管理等部门", "按照各自职责，", "负责学校安全的有关工作", .separate⟩
theorem rule_e731cc5329d4_6 (e : Record) :
    confirmed check_e731cc5329d4_6 e = true ↔ e.sameCase = true ∧
      e.scope check_e731cc5329d4_6.bodies check_e731cc5329d4_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e731cc5329d4_6 e a = true :=
  confirmed_iff check_e731cc5329d4_6 e
example : tests check_e731cc5329d4_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第五条（节选）　发展改革、公安、自然资源、住房城乡建设、交通运输、工业和信息化、水行政、农业农村、卫生健康、文化旅游、市场监督管理、林业草原、城市管理、行政审批、气象、海洋、邮政管理、海事管理机构等部门应当按照各自职责做好生态环境保护的相关工作。
按分工核对各方职责与具体任务
-/
def check_11bc839b1335_5 : Rule :=
  ⟨"发展改革、公安、自然资源、住房城乡建设、交通运输、工业和信息化、水行政、农业农村、卫生健康、文化旅游、市场监督管理、林业草原、城市管理、行政审批、气象、海洋、邮政管理、海事管理机构等部门", "应当按照各自职责", "做好生态环境保护的相关工作", .separate⟩
theorem rule_11bc839b1335_5 (e : Record) :
    confirmed check_11bc839b1335_5 e = true ↔ e.sameCase = true ∧
      e.scope check_11bc839b1335_5.bodies check_11bc839b1335_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_11bc839b1335_5 e a = true :=
  confirmed_iff check_11bc839b1335_5 e
example : tests check_11bc839b1335_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第四条（节选）　长城所在地县级以上人民政府发展改革、教育、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文化和旅游、应急管理、审计等相关部门在各自的职责范围内，负责有关的长城保护工作。
按分工核对各方职责与具体任务
-/
def check_ef59704e481b_4 : Rule :=
  ⟨"长城所在地县级以上人民政府发展改革、教育、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文化和旅游、应急管理、审计等相关部门", "在各自的职责范围内，", "负责有关的长城保护工作", .separate⟩
theorem rule_ef59704e481b_4 (e : Record) :
    confirmed check_ef59704e481b_4 e = true ↔ e.sameCase = true ∧
      e.scope check_ef59704e481b_4.bodies check_ef59704e481b_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ef59704e481b_4 e a = true :=
  confirmed_iff check_ef59704e481b_4 e
example : tests check_ef59704e481b_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
