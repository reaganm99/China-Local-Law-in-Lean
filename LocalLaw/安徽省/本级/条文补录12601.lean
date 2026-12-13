import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第五条（节选）　发展和改革、财政、人力资源和社会保障、国土资源、住房和城乡建设、规划、环保、公安、文化、卫生、工商、新闻出版等有关部门，在各自的职责范围内负责义务教育实施工作。
按分工核对各方职责与具体任务
-/
def check_32660792da83_5 : Rule :=
  ⟨"发展和改革、财政、人力资源和社会保障、国土资源、住房和城乡建设、规划、环保、公安、文化、卫生、工商、新闻出版等有关部门", "，在各自的职责范围内", "负责义务教育实施工作", .separate⟩
theorem rule_32660792da83_5 (e : Record) :
    confirmed check_32660792da83_5 e = true ↔ e.sameCase = true ∧
      e.scope check_32660792da83_5.bodies check_32660792da83_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_32660792da83_5 e a = true :=
  confirmed_iff check_32660792da83_5 e
example : tests check_32660792da83_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第四条（节选）　县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、农业农村、水行政、应急管理、林业、数据资源等部门和气象机构，按照各自职责做好航道管理的相关工作。
按分工核对各方职责与具体任务
-/
def check_b3248b2e4633_4 : Rule :=
  ⟨"县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、农业农村、水行政、应急管理、林业、数据资源等部门和气象机构", "，按照各自职责", "做好航道管理的相关工作", .separate⟩
theorem rule_b3248b2e4633_4 (e : Record) :
    confirmed check_b3248b2e4633_4 e = true ↔ e.sameCase = true ∧
      e.scope check_b3248b2e4633_4.bodies check_b3248b2e4633_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b3248b2e4633_4 e a = true :=
  confirmed_iff check_b3248b2e4633_4 e
example : tests check_b3248b2e4633_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第五条（节选）　省、引江济淮工程沿线设区的市、县级人民政府发展改革、水行政、交通运输、生态环境、自然资源、财政、住房城乡建设、农业农村、林业、公安、应急管理、文化和旅游、卫生健康、国有资产监督管理等有关部门应当按照职责分工，负责引江济淮工程管理和保护的有关工作。
按分工核对各方职责与具体任务
-/
def check_69948308459d_5 : Rule :=
  ⟨"省、引江济淮工程沿线设区的市、县级人民政府发展改革、水行政、交通运输、生态环境、自然资源、财政、住房城乡建设、农业农村、林业、公安、应急管理、文化和旅游、卫生健康、国有资产监督管理等有关部门", "应当按照职责分工，", "负责引江济淮工程管理和保护的有关工作", .separate⟩
theorem rule_69948308459d_5 (e : Record) :
    confirmed check_69948308459d_5 e = true ↔ e.sameCase = true ∧
      e.scope check_69948308459d_5.bodies check_69948308459d_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_69948308459d_5 e a = true :=
  confirmed_iff check_69948308459d_5 e
example : tests check_69948308459d_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第六条（节选）　县级以上人民政府教育、科技、公安、财政、人力资源和社会保障、住房和城乡建设、交通运输、商务、市场监督管理、数据资源、应急管理等有关部门应当按照各自职责做好促进新能源汽车产业集群发展的有关工作。
按分工核对各方职责与具体任务
-/
def check_935fed87757d_6 : Rule :=
  ⟨"县级以上人民政府教育、科技、公安、财政、人力资源和社会保障、住房和城乡建设、交通运输、商务、市场监督管理、数据资源、应急管理等有关部门", "应当按照各自职责", "做好促进新能源汽车产业集群发展的有关工作", .separate⟩
theorem rule_935fed87757d_6 (e : Record) :
    confirmed check_935fed87757d_6 e = true ↔ e.sameCase = true ∧
      e.scope check_935fed87757d_6.bodies check_935fed87757d_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_935fed87757d_6 e a = true :=
  confirmed_iff check_935fed87757d_6 e
example : tests check_935fed87757d_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第五条（节选）　县级以上人民政府发展改革、国土资源、住房和城乡建设、环境保护、交通运输等部门和气象主管机构，在各自职责范围内做好有关水文工作。
按分工核对各方职责与具体任务
-/
def check_bca1ff00ceb9_5 : Rule :=
  ⟨"县级以上人民政府发展改革、国土资源、住房和城乡建设、环境保护、交通运输等部门和气象主管机构", "，在各自职责范围内", "做好有关水文工作", .separate⟩
theorem rule_bca1ff00ceb9_5 (e : Record) :
    confirmed check_bca1ff00ceb9_5 e = true ↔ e.sameCase = true ∧
      e.scope check_bca1ff00ceb9_5.bodies check_bca1ff00ceb9_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_bca1ff00ceb9_5 e a = true :=
  confirmed_iff check_bca1ff00ceb9_5 e
example : tests check_bca1ff00ceb9_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
