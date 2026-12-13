import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第二十八条（节选）　市、县级市、区人民政府相关职能部门应当
明示义务主体与共同条件
-/
def subjects_87fabaf35add_28 : List String := ["市、县级市、区人民政府相关职能部门"]
def check_87fabaf35add_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_87fabaf35add_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县级市、区人民政府相关职能部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_87fabaf35add_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_87fabaf35add_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_87fabaf35add_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_87fabaf35add_28]
example : check_87fabaf35add_28 "市、县级市、区人民政府相关职能部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_87fabaf35add_28 "市、县级市、区人民政府相关职能部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_87fabaf35add_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_87fabaf35add_28 "市、县级市、区人民政府相关职能部门" true true true (fun _ => true) = none := by decide
example : check_87fabaf35add_28 "市、县级市、区人民政府相关职能部门" false true false (fun _ => true) = none := by decide

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十六条（节选）　市、县级市、区人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_e2b87a45285a_36 : List String := ["市、县级市、区人民政府及其有关部门"]
def check_e2b87a45285a_36 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e2b87a45285a_36 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县级市、区人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e2b87a45285a_36 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e2b87a45285a_36 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e2b87a45285a_36 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e2b87a45285a_36]
example : check_e2b87a45285a_36 "市、县级市、区人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e2b87a45285a_36 "市、县级市、区人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e2b87a45285a_36 "未列入" true true false (fun _ => true) = none := by decide
example : check_e2b87a45285a_36 "市、县级市、区人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_e2b87a45285a_36 "市、县级市、区人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第十条（节选）　区人民政府以及镇人民政府、街道办事处和有关部门应当
明示义务主体与共同条件
-/
def subjects_9dd445fd9ce9_10 : List String := ["区人民政府以及镇人民政府、街道办事处和有关部门"]
def check_9dd445fd9ce9_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9dd445fd9ce9_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "区人民政府以及镇人民政府、街道办事处和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_9dd445fd9ce9_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9dd445fd9ce9_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9dd445fd9ce9_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9dd445fd9ce9_10]
example : check_9dd445fd9ce9_10 "区人民政府以及镇人民政府、街道办事处和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_9dd445fd9ce9_10 "区人民政府以及镇人民政府、街道办事处和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_9dd445fd9ce9_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_9dd445fd9ce9_10 "区人民政府以及镇人民政府、街道办事处和有关部门" true true true (fun _ => true) = none := by decide
example : check_9dd445fd9ce9_10 "区人民政府以及镇人民政府、街道办事处和有关部门" false true false (fun _ => true) = none := by decide

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第三条（节选）　市、县级市人民政府应当
明示义务主体与共同条件
-/
def subjects_9ef4363a3ad0_3 : List String := ["市、县级市人民政府"]
def check_9ef4363a3ad0_3 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9ef4363a3ad0_3 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县级市人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_9ef4363a3ad0_3 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9ef4363a3ad0_3 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9ef4363a3ad0_3 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9ef4363a3ad0_3]
example : check_9ef4363a3ad0_3 "市、县级市人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_9ef4363a3ad0_3 "市、县级市人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_9ef4363a3ad0_3 "未列入" true true false (fun _ => true) = none := by decide
example : check_9ef4363a3ad0_3 "市、县级市人民政府" true true true (fun _ => true) = none := by decide
example : check_9ef4363a3ad0_3 "市、县级市人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
