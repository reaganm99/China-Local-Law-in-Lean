import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第四条（节选）　发展和改革、经济和信息化、教育、科技、公安、财政、人力资源和社会保障、商务、税务、工商、质量技术监督、文化、海关等部门，依照各自职责做好相关工作。
按分工核对各方职责与具体任务
-/
def check_22d3c53fcb99_4 : Rule :=
  ⟨"发展和改革、经济和信息化、教育、科技、公安、财政、人力资源和社会保障、商务、税务、工商、质量技术监督、文化、海关等部门", "，依照各自职责", "做好相关工作", .separate⟩
theorem rule_22d3c53fcb99_4 (e : Record) :
    confirmed check_22d3c53fcb99_4 e = true ↔ e.sameCase = true ∧
      e.scope check_22d3c53fcb99_4.bodies check_22d3c53fcb99_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_22d3c53fcb99_4 e a = true :=
  confirmed_iff check_22d3c53fcb99_4 e
example : tests check_22d3c53fcb99_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第七条（节选）　发展改革、教育、公安、民政、财政、交通运输、文化和旅游、卫生健康、体育、医保、大数据、残联等有关部门以及金融监督管理机构按照职责分工，共同做好长三角一卡通服务管理的相关工作。
按分工核对职责与协同记录
-/
def check_5b730631ccdc_7 : Rule :=
  ⟨"发展改革、教育、公安、民政、财政、交通运输、文化和旅游、卫生健康、体育、医保、大数据、残联等有关部门以及金融监督管理机构", "按照职责分工，", "共同做好长三角一卡通服务管理的相关工作", .coordinated⟩
theorem rule_5b730631ccdc_7 (e : Record) :
    confirmed check_5b730631ccdc_7 e = true ↔ e.sameCase = true ∧
      e.scope check_5b730631ccdc_7.bodies check_5b730631ccdc_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_5b730631ccdc_7 e a = true :=
  confirmed_iff check_5b730631ccdc_7 e
example : tests check_5b730631ccdc_7 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
