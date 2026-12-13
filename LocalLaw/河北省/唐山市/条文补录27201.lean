import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十三条（节选）　市、县级人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_7d91180beef9_23 : List String := ["市、县级人民政府及其有关部门"]
def check_7d91180beef9_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7d91180beef9_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县级人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7d91180beef9_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7d91180beef9_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7d91180beef9_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7d91180beef9_23]
example : check_7d91180beef9_23 "市、县级人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7d91180beef9_23 "市、县级人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7d91180beef9_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_7d91180beef9_23 "市、县级人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_7d91180beef9_23 "市、县级人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第二十七条（节选）　市、县两级人民政府应当
明示义务主体与共同条件
-/
def subjects_effd397e1e1c_27 : List String := ["市、县两级人民政府"]
def check_effd397e1e1c_27 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_effd397e1e1c_27 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县两级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_effd397e1e1c_27 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_effd397e1e1c_27 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_effd397e1e1c_27 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_effd397e1e1c_27]
example : check_effd397e1e1c_27 "市、县两级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_effd397e1e1c_27 "市、县两级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_effd397e1e1c_27 "未列入" true true false (fun _ => true) = none := by decide
example : check_effd397e1e1c_27 "市、县两级人民政府" true true true (fun _ => true) = none := by decide
example : check_effd397e1e1c_27 "市、县两级人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
