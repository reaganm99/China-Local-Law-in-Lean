import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第十二条（节选）　市、县(市、区)人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_394524b89665_12 : List String := ["市、县(市、区)人民政府及其有关部门"]
def check_394524b89665_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_394524b89665_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县(市、区)人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_394524b89665_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_394524b89665_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_394524b89665_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_394524b89665_12]
example : check_394524b89665_12 "市、县(市、区)人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_394524b89665_12 "市、县(市、区)人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_394524b89665_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_394524b89665_12 "市、县(市、区)人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_394524b89665_12 "市、县(市、区)人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文节选
第八条（节选）　任何单位和个人有权
权利行使者与适用条件
-/
def subjects_04b8ec46e703_8 : List String := ["单位", "个人"]
def check_04b8ec46e703_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_04b8ec46e703_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人有权" then "已行使" else "未行使")
  else none
theorem rule_04b8ec46e703_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_04b8ec46e703_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_04b8ec46e703_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_04b8ec46e703_8]
example : check_04b8ec46e703_8 "单位" true true false (fun _ => true) = some "已行使" := by decide
example : check_04b8ec46e703_8 "个人" true true false (fun _ => false) = some "未行使" := by decide
example : check_04b8ec46e703_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_04b8ec46e703_8 "单位" true true true (fun _ => true) = none := by decide
example : check_04b8ec46e703_8 "单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
