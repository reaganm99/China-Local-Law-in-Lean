import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第四条（节选）　财政、自然资源和规划、文化旅游、综合执法、应急管理、消防救援、园林和林业等部门，按照各自职责做好历史建筑和传统风貌建筑保护利用的相关工作。
按分工核对各方职责与具体任务
-/
def check_be1e75f810e4_4 : Rule :=
  ⟨"财政、自然资源和规划、文化旅游、综合执法、应急管理、消防救援、园林和林业等部门", "，按照各自职责", "做好历史建筑和传统风貌建筑保护利用的相关工作", .separate⟩
theorem rule_be1e75f810e4_4 (e : Record) :
    confirmed check_be1e75f810e4_4 e = true ↔ e.sameCase = true ∧
      e.scope check_be1e75f810e4_4.bodies check_be1e75f810e4_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_be1e75f810e4_4 e a = true :=
  confirmed_iff check_be1e75f810e4_4 e
example : tests check_be1e75f810e4_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第五条（节选）　市以及崂山、城阳、即墨等相关区城乡建设、发展改革、财政、城乡规划、文物、旅游、宗教、公安、林业、水利、环境保护、交通运输、土地、海洋、渔业、价格、工商行政管理、城管执法等行政主管部门应当按照各自职责，共同做好风景区的有关监督管理工作。
按分工核对职责与协同记录
-/
def check_2825c2053589_5 : Rule :=
  ⟨"市以及崂山、城阳、即墨等相关区城乡建设、发展改革、财政、城乡规划、文物、旅游、宗教、公安、林业、水利、环境保护、交通运输、土地、海洋、渔业、价格、工商行政管理、城管执法等行政主管部门", "应当按照各自职责，", "共同做好风景区的有关监督管理工作", .coordinated⟩
theorem rule_2825c2053589_5 (e : Record) :
    confirmed check_2825c2053589_5 e = true ↔ e.sameCase = true ∧
      e.scope check_2825c2053589_5.bodies check_2825c2053589_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2825c2053589_5 e a = true :=
  confirmed_iff check_2825c2053589_5 e
example : tests check_2825c2053589_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三条（节选）　其他有关行政管理部门，按照各自职责协同做好河道管理工作。
按分工核对职责与协同记录
-/
def check_a4849ce809c9_3 : Rule :=
  ⟨"其他有关行政管理部门", "，按照各自职责", "协同做好河道管理工作", .coordinated⟩
theorem rule_a4849ce809c9_3 (e : Record) :
    confirmed check_a4849ce809c9_3 e = true ↔ e.sameCase = true ∧
      e.scope check_a4849ce809c9_3.bodies check_a4849ce809c9_3.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a4849ce809c9_3 e a = true :=
  confirmed_iff check_a4849ce809c9_3 e
example : tests check_a4849ce809c9_3 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
