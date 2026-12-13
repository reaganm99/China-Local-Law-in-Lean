import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第五条（节选）　发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农牧、应急管理、能源、林业和草原、消防救援等有关部门和机构，按照各自职责共同做好不可移动文物保护管理工作。
按分工核对职责与协同记录
-/
def check_d45f46b5e009_5 : Rule :=
  ⟨"发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农牧、应急管理、能源、林业和草原、消防救援等有关部门和机构", "，按照各自职责", "共同做好不可移动文物保护管理工作", .coordinated⟩
theorem rule_d45f46b5e009_5 (e : Record) :
    confirmed check_d45f46b5e009_5 e = true ↔ e.sameCase = true ∧
      e.scope check_d45f46b5e009_5.bodies check_d45f46b5e009_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d45f46b5e009_5 e a = true :=
  confirmed_iff check_d45f46b5e009_5 e
example : tests check_d45f46b5e009_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第五条（节选）　市、旗区人民政府发展改革、能源、工业和信息化、公安、自然资源、财政、农牧、林业草原、水行政、交通运输、住房城乡建设、应急管理、市场监督管理等部门按照各自职责，做好天然气开发过程中生态环境保护相关工作。
按分工核对各方职责与具体任务
-/
def check_f22cbfba19cb_5 : Rule :=
  ⟨"市、旗区人民政府发展改革、能源、工业和信息化、公安、自然资源、财政、农牧、林业草原、水行政、交通运输、住房城乡建设、应急管理、市场监督管理等部门", "按照各自职责，", "做好天然气开发过程中生态环境保护相关工作", .separate⟩
theorem rule_f22cbfba19cb_5 (e : Record) :
    confirmed check_f22cbfba19cb_5 e = true ↔ e.sameCase = true ∧
      e.scope check_f22cbfba19cb_5.bodies check_f22cbfba19cb_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f22cbfba19cb_5 e a = true :=
  confirmed_iff check_f22cbfba19cb_5 e
example : tests check_f22cbfba19cb_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
