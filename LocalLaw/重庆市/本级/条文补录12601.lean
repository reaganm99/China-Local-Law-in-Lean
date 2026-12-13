import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第四条（节选）　发展改革、公安、财政、规划自然资源、生态环境、住房城乡建设、水利、农业农村、文化旅游、应急管理、经济信息、林业等部门，按照各自职责做好农村公路相关工作。
按分工核对各方职责与具体任务
-/
def check_ad3359e67892_4 : Rule :=
  ⟨"发展改革、公安、财政、规划自然资源、生态环境、住房城乡建设、水利、农业农村、文化旅游、应急管理、经济信息、林业等部门", "，按照各自职责", "做好农村公路相关工作", .separate⟩
theorem rule_ad3359e67892_4 (e : Record) :
    confirmed check_ad3359e67892_4 e = true ↔ e.sameCase = true ∧
      e.scope check_ad3359e67892_4.bodies check_ad3359e67892_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ad3359e67892_4 e a = true :=
  confirmed_iff check_ad3359e67892_4 e
example : tests check_ad3359e67892_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第六条（节选）　财政、教育、城乡建设、农业、公安、司法行政、人力资源和社会保障、国土房管、文化、卫生计生、审计、税务、统计、扶贫、物价等部门依据各自职责，负责有关的最低生活保障工作。
按分工核对各方职责与具体任务
-/
def check_5d91112b9b8a_6 : Rule :=
  ⟨"财政、教育、城乡建设、农业、公安、司法行政、人力资源和社会保障、国土房管、文化、卫生计生、审计、税务、统计、扶贫、物价等部门", "依据各自职责，", "负责有关的最低生活保障工作", .separate⟩
theorem rule_5d91112b9b8a_6 (e : Record) :
    confirmed check_5d91112b9b8a_6 e = true ↔ e.sameCase = true ∧
      e.scope check_5d91112b9b8a_6.bodies check_5d91112b9b8a_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_5d91112b9b8a_6 e a = true :=
  confirmed_iff check_5d91112b9b8a_6 e
example : tests check_5d91112b9b8a_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二十三条（节选）　市场监督管理、公安、生态环境、水利、林业、交通、规划自然资源等有关部门按照职责分工做好渔业管理工作。
按分工核对各方职责与具体任务
-/
def check_d8770e9b5b00_23 : Rule :=
  ⟨"市场监督管理、公安、生态环境、水利、林业、交通、规划自然资源等有关部门", "按照职责分工", "做好渔业管理工作", .separate⟩
theorem rule_d8770e9b5b00_23 (e : Record) :
    confirmed check_d8770e9b5b00_23 e = true ↔ e.sameCase = true ∧
      e.scope check_d8770e9b5b00_23.bodies check_d8770e9b5b00_23.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d8770e9b5b00_23 e a = true :=
  confirmed_iff check_d8770e9b5b00_23 e
example : tests check_d8770e9b5b00_23 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第六条（节选）　教育、科技、经济信息、公安、司法行政、财政、人力社保、规划自然资源、生态环境、住房城乡建设、城市管理、农业农村、商务、市场监管、统计、大数据发展、口岸物流、地方金融、税务等部门按照各自职责，开展促进民营经济发展有关工作。
按分工核对各方职责与具体任务
-/
def check_b9136bcbbbc2_6 : Rule :=
  ⟨"教育、科技、经济信息、公安、司法行政、财政、人力社保、规划自然资源、生态环境、住房城乡建设、城市管理、农业农村、商务、市场监管、统计、大数据发展、口岸物流、地方金融、税务等部门", "按照各自职责，", "开展促进民营经济发展有关工作", .separate⟩
theorem rule_b9136bcbbbc2_6 (e : Record) :
    confirmed check_b9136bcbbbc2_6 e = true ↔ e.sameCase = true ∧
      e.scope check_b9136bcbbbc2_6.bodies check_b9136bcbbbc2_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b9136bcbbbc2_6 e a = true :=
  confirmed_iff check_b9136bcbbbc2_6 e
example : tests check_b9136bcbbbc2_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
