import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十三条（节选）　市、县（市、区）人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_8c5dca763ec2_43 : List String := ["市、县（市、区）人民政府及其有关部门"]
def check_8c5dca763ec2_43 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8c5dca763ec2_43 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（市、区）人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8c5dca763ec2_43 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8c5dca763ec2_43 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8c5dca763ec2_43 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8c5dca763ec2_43]
example : check_8c5dca763ec2_43 "市、县（市、区）人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8c5dca763ec2_43 "市、县（市、区）人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8c5dca763ec2_43 "未列入" true true false (fun _ => true) = none := by decide
example : check_8c5dca763ec2_43 "市、县（市、区）人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_8c5dca763ec2_43 "市、县（市、区）人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十七条（节选）　市、县（市、区）人民政府及其有关部门应当充分发挥数字化、智能化的赋能作用
明示义务主体与共同条件
-/
def subjects_8c5dca763ec2_47 : List String := ["市、县（市、区）人民政府及其有关部门"]
def check_8c5dca763ec2_47 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8c5dca763ec2_47 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（市、区）人民政府及其有关部门应当充分发挥数字化、智能化的赋能作用" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8c5dca763ec2_47 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8c5dca763ec2_47 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8c5dca763ec2_47 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8c5dca763ec2_47]
example : check_8c5dca763ec2_47 "市、县（市、区）人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8c5dca763ec2_47 "市、县（市、区）人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8c5dca763ec2_47 "未列入" true true false (fun _ => true) = none := by decide
example : check_8c5dca763ec2_47 "市、县（市、区）人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_8c5dca763ec2_47 "市、县（市、区）人民政府及其有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
