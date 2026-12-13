import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自职责范围内负责相关价格工作。
按分工核对各方职责与具体任务
-/
def check_3496d91579d0_4 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "在各自职责范围内", "负责相关价格工作", .separate⟩
theorem rule_3496d91579d0_4 (e : Record) :
    confirmed check_3496d91579d0_4 e = true ↔ e.sameCase = true ∧
      e.scope check_3496d91579d0_4.bodies check_3496d91579d0_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_3496d91579d0_4 e a = true :=
  confirmed_iff check_3496d91579d0_4 e
example : tests check_3496d91579d0_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十条（节选）　县级以上人民政府有关部门按照职责分工，负责本行政区域内水资源开发、利用、节约和保护的有关工作。
按分工核对各方职责与具体任务
-/
def check_0422c44dafe8_10 : Rule :=
  ⟨"县级以上人民政府有关部门", "按照职责分工，", "负责本行政区域内水资源开发、利用、节约和保护的有关工作", .separate⟩
theorem rule_0422c44dafe8_10 (e : Record) :
    confirmed check_0422c44dafe8_10 e = true ↔ e.sameCase = true ∧
      e.scope check_0422c44dafe8_10.bodies check_0422c44dafe8_10.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_0422c44dafe8_10 e a = true :=
  confirmed_iff check_0422c44dafe8_10 e
example : tests check_0422c44dafe8_10 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第五条（节选）　县级以上人民政府发展改革、自然资源、农业农村、粮食和储备部门按照职责分工负责粮食安全保障工作。
按分工核对各方职责与具体任务
-/
def check_35c773aaf66f_5 : Rule :=
  ⟨"县级以上人民政府发展改革、自然资源、农业农村、粮食和储备部门", "按照职责分工", "负责粮食安全保障工作", .separate⟩
theorem rule_35c773aaf66f_5 (e : Record) :
    confirmed check_35c773aaf66f_5 e = true ↔ e.sameCase = true ∧
      e.scope check_35c773aaf66f_5.bodies check_35c773aaf66f_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_35c773aaf66f_5 e a = true :=
  confirmed_iff check_35c773aaf66f_5 e
example : tests check_35c773aaf66f_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
