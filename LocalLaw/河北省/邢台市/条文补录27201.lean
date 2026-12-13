import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处负责
明示办理主体与职责范围
-/
def subjects_b4d157941a6c_8 : List String := ["乡（镇）人民政府、街道办事处"]
def check_b4d157941a6c_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b4d157941a6c_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡（镇）人民政府、街道办事处负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_b4d157941a6c_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b4d157941a6c_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b4d157941a6c_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b4d157941a6c_8]
example : check_b4d157941a6c_8 "乡（镇）人民政府、街道办事处" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_b4d157941a6c_8 "乡（镇）人民政府、街道办事处" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_b4d157941a6c_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_b4d157941a6c_8 "乡（镇）人民政府、街道办事处" true true true (fun _ => true) = none := by decide
example : check_b4d157941a6c_8 "乡（镇）人民政府、街道办事处" false true false (fun _ => true) = none := by decide

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第十九条（节选）　市和有关县级人民政府及其农业农村、林业草原、生态环境等主管部门应当指导农业生产者科学合理地施用化肥、农药
明示义务主体与共同条件
-/
def subjects_256c269c871b_19 : List String := ["市和有关县级人民政府及其农业农村、林业草原、生态环境等主管部门"]
def check_256c269c871b_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_256c269c871b_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和有关县级人民政府及其农业农村、林业草原、生态环境等主管部门应当指导农业生产者科学合理地施用化肥、农药" then "已记载履行" else "缺履行记录")
  else none
theorem rule_256c269c871b_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_256c269c871b_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_256c269c871b_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_256c269c871b_19]
example : check_256c269c871b_19 "市和有关县级人民政府及其农业农村、林业草原、生态环境等主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_256c269c871b_19 "市和有关县级人民政府及其农业农村、林业草原、生态环境等主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_256c269c871b_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_256c269c871b_19 "市和有关县级人民政府及其农业农村、林业草原、生态环境等主管部门" true true true (fun _ => true) = none := by decide
example : check_256c269c871b_19 "市和有关县级人民政府及其农业农村、林业草原、生态环境等主管部门" false true false (fun _ => true) = none := by decide

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文节选
第八条（节选）　各级人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_2e91f1077eee_8 : List String := ["各级人民政府及其有关部门"]
def check_2e91f1077eee_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2e91f1077eee_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2e91f1077eee_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2e91f1077eee_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2e91f1077eee_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2e91f1077eee_8]
example : check_2e91f1077eee_8 "各级人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2e91f1077eee_8 "各级人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2e91f1077eee_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_2e91f1077eee_8 "各级人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_2e91f1077eee_8 "各级人民政府及其有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
