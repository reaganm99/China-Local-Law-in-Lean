import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第五条（节选）　发展改革、财政、自然资源、生态环境、住房城乡建设、应急、审批服务、市场监管、大数据、城管等部门和气象主管机构按照职责分工，做好相关供热管理工作。
按分工核对各方职责与具体任务
-/
def check_43aa2e61ea56_5 : Rule :=
  ⟨"发展改革、财政、自然资源、生态环境、住房城乡建设、应急、审批服务、市场监管、大数据、城管等部门和气象主管机构", "按照职责分工，", "做好相关供热管理工作", .separate⟩
theorem rule_43aa2e61ea56_5 (e : Record) :
    confirmed check_43aa2e61ea56_5 e = true ↔ e.sameCase = true ∧
      e.scope check_43aa2e61ea56_5.bodies check_43aa2e61ea56_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_43aa2e61ea56_5 e a = true :=
  confirmed_iff check_43aa2e61ea56_5 e
example : tests check_43aa2e61ea56_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第五条（节选）　发展改革、教育、公安、民政、财政、人力资源社会保障、自然资源、住房城乡建设、农业农村、文化和旅游、卫生健康、审批服务、市场监管、城市管理等有关部门按照各自职责做好全民健身相关工作。
按分工核对各方职责与具体任务
-/
def check_01a8c92a13f5_5 : Rule :=
  ⟨"发展改革、教育、公安、民政、财政、人力资源社会保障、自然资源、住房城乡建设、农业农村、文化和旅游、卫生健康、审批服务、市场监管、城市管理等有关部门", "按照各自职责", "做好全民健身相关工作", .separate⟩
theorem rule_01a8c92a13f5_5 (e : Record) :
    confirmed check_01a8c92a13f5_5 e = true ↔ e.sameCase = true ∧
      e.scope check_01a8c92a13f5_5.bodies check_01a8c92a13f5_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_01a8c92a13f5_5 e a = true :=
  confirmed_iff check_01a8c92a13f5_5 e
example : tests check_01a8c92a13f5_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第五条（节选）　发展改革、公安、财政、自然资源、水利、生态环境、住房城乡建设、卫生健康、农业农村、应急管理、行政审批服务、市场监督管理、城市管理等部门按照各自职责，做好城乡供水相关工作。
按分工核对各方职责与具体任务
-/
def check_85f4f6db0340_5 : Rule :=
  ⟨"发展改革、公安、财政、自然资源、水利、生态环境、住房城乡建设、卫生健康、农业农村、应急管理、行政审批服务、市场监督管理、城市管理等部门", "按照各自职责，", "做好城乡供水相关工作", .separate⟩
theorem rule_85f4f6db0340_5 (e : Record) :
    confirmed check_85f4f6db0340_5 e = true ↔ e.sameCase = true ∧
      e.scope check_85f4f6db0340_5.bodies check_85f4f6db0340_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_85f4f6db0340_5 e a = true :=
  confirmed_iff check_85f4f6db0340_5 e
example : tests check_85f4f6db0340_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第五条（节选）　发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、城市管理等部门和河道管理机构，按照各自职责分工，共同做好大运河文化遗产保护传承利用工作。
按分工核对职责与协同记录
-/
def check_c277aa3a10cc_5 : Rule :=
  ⟨"发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、城市管理等部门和河道管理机构", "，按照各自职责分工，", "共同做好大运河文化遗产保护传承利用工作", .coordinated⟩
theorem rule_c277aa3a10cc_5 (e : Record) :
    confirmed check_c277aa3a10cc_5 e = true ↔ e.sameCase = true ∧
      e.scope check_c277aa3a10cc_5.bodies check_c277aa3a10cc_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c277aa3a10cc_5 e a = true :=
  confirmed_iff check_c277aa3a10cc_5 e
example : tests check_c277aa3a10cc_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第五条（节选）　发展改革、财政、生态环境、住房城乡建设、教育、公安、交通运输、农业农村、商务、文化和旅游、卫生健康、应急、市场监管、机关事务保障等部门、单位，在各自职责范围内做好生活垃圾分类管理工作。
按分工核对各方职责与具体任务
-/
def check_5258097beab7_5 : Rule :=
  ⟨"发展改革、财政、生态环境、住房城乡建设、教育、公安、交通运输、农业农村、商务、文化和旅游、卫生健康、应急、市场监管、机关事务保障等部门、单位", "，在各自职责范围内", "做好生活垃圾分类管理工作", .separate⟩
theorem rule_5258097beab7_5 (e : Record) :
    confirmed check_5258097beab7_5 e = true ↔ e.sameCase = true ∧
      e.scope check_5258097beab7_5.bodies check_5258097beab7_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_5258097beab7_5 e a = true :=
  confirmed_iff check_5258097beab7_5 e
example : tests check_5258097beab7_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
