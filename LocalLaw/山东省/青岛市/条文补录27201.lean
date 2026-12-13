import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第三十二条（节选）　社区养老服务中心、养老机构应当
明示义务主体与共同条件
-/
def subjects_ad080f2d3d6f_32 : List String := ["社区养老服务中心", "养老机构"]
def check_ad080f2d3d6f_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ad080f2d3d6f_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "社区养老服务中心、养老机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ad080f2d3d6f_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ad080f2d3d6f_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ad080f2d3d6f_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ad080f2d3d6f_32]
example : check_ad080f2d3d6f_32 "社区养老服务中心" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ad080f2d3d6f_32 "养老机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ad080f2d3d6f_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_ad080f2d3d6f_32 "社区养老服务中心" true true true (fun _ => true) = none := by decide
example : check_ad080f2d3d6f_32 "社区养老服务中心" false true false (fun _ => true) = none := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第十条（节选）　市、区（市）人民政府应当
明示义务主体与共同条件
-/
def subjects_628777519e11_10 : List String := ["市、区（市）人民政府"]
def check_628777519e11_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_628777519e11_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区（市）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_628777519e11_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_628777519e11_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_628777519e11_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_628777519e11_10]
example : check_628777519e11_10 "市、区（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_628777519e11_10 "市、区（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_628777519e11_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_628777519e11_10 "市、区（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_628777519e11_10 "市、区（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十一条（节选）　市和区（市）渔业、畜牧部门应当
明示义务主体与共同条件
-/
def subjects_0072a0012f50_31 : List String := ["市和区（市）渔业、畜牧部门"]
def check_0072a0012f50_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0072a0012f50_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区（市）渔业、畜牧部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0072a0012f50_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0072a0012f50_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0072a0012f50_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0072a0012f50_31]
example : check_0072a0012f50_31 "市和区（市）渔业、畜牧部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0072a0012f50_31 "市和区（市）渔业、畜牧部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0072a0012f50_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_0072a0012f50_31 "市和区（市）渔业、畜牧部门" true true true (fun _ => true) = none := by decide
example : check_0072a0012f50_31 "市和区（市）渔业、畜牧部门" false true false (fun _ => true) = none := by decide

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十四条（节选）　市、区（市）人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_911482436ee2_44 : List String := ["市、区（市）人民政府及其有关部门"]
def check_911482436ee2_44 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_911482436ee2_44 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区（市）人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_911482436ee2_44 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_911482436ee2_44 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_911482436ee2_44 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_911482436ee2_44]
example : check_911482436ee2_44 "市、区（市）人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_911482436ee2_44 "市、区（市）人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_911482436ee2_44 "未列入" true true false (fun _ => true) = none := by decide
example : check_911482436ee2_44 "市、区（市）人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_911482436ee2_44 "市、区（市）人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十七条（节选）　财政部门、预算部门应当
明示义务主体与共同条件
-/
def subjects_a4cb8e30f921_17 : List String := ["财政部门", "预算部门"]
def check_a4cb8e30f921_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a4cb8e30f921_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "财政部门、预算部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a4cb8e30f921_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a4cb8e30f921_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a4cb8e30f921_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a4cb8e30f921_17]
example : check_a4cb8e30f921_17 "财政部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a4cb8e30f921_17 "预算部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a4cb8e30f921_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_a4cb8e30f921_17 "财政部门" true true true (fun _ => true) = none := by decide
example : check_a4cb8e30f921_17 "财政部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
