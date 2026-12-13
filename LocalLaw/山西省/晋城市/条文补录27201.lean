import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第二十一条（节选）　各有关部门和单位应当
明示义务主体与共同条件
-/
def subjects_e810d1c5a589_21 : List String := ["各有关部门和单位"]
def check_e810d1c5a589_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e810d1c5a589_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各有关部门和单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e810d1c5a589_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e810d1c5a589_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e810d1c5a589_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e810d1c5a589_21]
example : check_e810d1c5a589_21 "各有关部门和单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e810d1c5a589_21 "各有关部门和单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e810d1c5a589_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_e810d1c5a589_21 "各有关部门和单位" true true true (fun _ => true) = none := by decide
example : check_e810d1c5a589_21 "各有关部门和单位" false true false (fun _ => true) = none := by decide

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四十一条（节选）　市、县（市、区）人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_597826c4111f_41 : List String := ["市、县（市、区）人民政府及其有关部门"]
def check_597826c4111f_41 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_597826c4111f_41 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（市、区）人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_597826c4111f_41 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_597826c4111f_41 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_597826c4111f_41 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_597826c4111f_41]
example : check_597826c4111f_41 "市、县（市、区）人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_597826c4111f_41 "市、县（市、区）人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_597826c4111f_41 "未列入" true true false (fun _ => true) = none := by decide
example : check_597826c4111f_41 "市、县（市、区）人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_597826c4111f_41 "市、县（市、区）人民政府及其有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
