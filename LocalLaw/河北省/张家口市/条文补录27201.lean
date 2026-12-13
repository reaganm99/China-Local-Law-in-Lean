import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十九条（节选）　市、县（区）人民政府及有关部门应当
明示义务主体与共同条件
-/
def subjects_29ecb65061d1_19 : List String := ["市、县（区）人民政府及有关部门"]
def check_29ecb65061d1_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_29ecb65061d1_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（区）人民政府及有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_29ecb65061d1_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_29ecb65061d1_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_29ecb65061d1_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_29ecb65061d1_19]
example : check_29ecb65061d1_19 "市、县（区）人民政府及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_29ecb65061d1_19 "市、县（区）人民政府及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_29ecb65061d1_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_29ecb65061d1_19 "市、县（区）人民政府及有关部门" true true true (fun _ => true) = none := by decide
example : check_29ecb65061d1_19 "市、县（区）人民政府及有关部门" false true false (fun _ => true) = none := by decide

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十五条（节选）　生活垃圾收集、运输单位应当
明示义务主体与共同条件
-/
def subjects_1f51a4a674b7_25 : List String := ["生活垃圾收集、运输单位"]
def check_1f51a4a674b7_25 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1f51a4a674b7_25 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "生活垃圾收集、运输单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1f51a4a674b7_25 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1f51a4a674b7_25 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1f51a4a674b7_25 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1f51a4a674b7_25]
example : check_1f51a4a674b7_25 "生活垃圾收集、运输单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1f51a4a674b7_25 "生活垃圾收集、运输单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1f51a4a674b7_25 "未列入" true true false (fun _ => true) = none := by decide
example : check_1f51a4a674b7_25 "生活垃圾收集、运输单位" true true true (fun _ => true) = none := by decide
example : check_1f51a4a674b7_25 "生活垃圾收集、运输单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
