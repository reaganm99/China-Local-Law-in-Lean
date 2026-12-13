import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第十九条（节选）　市人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_c71f2b232db9_19 : List String := ["市人民政府及其有关部门"]
def check_c71f2b232db9_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c71f2b232db9_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c71f2b232db9_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c71f2b232db9_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c71f2b232db9_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c71f2b232db9_19]
example : check_c71f2b232db9_19 "市人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c71f2b232db9_19 "市人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c71f2b232db9_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_c71f2b232db9_19 "市人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_c71f2b232db9_19 "市人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第四条（节选）　乡镇人民政府、街道办事处负责辖区内野外用火日常监督管理、火源管控工作
明示办理主体与职责范围
-/
def subjects_f817f495db3f_4 : List String := ["乡镇人民政府", "街道办事处"]
def check_f817f495db3f_4 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f817f495db3f_4 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处负责辖区内野外用火日常监督管理、火源管控工作" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_f817f495db3f_4 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f817f495db3f_4 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f817f495db3f_4 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f817f495db3f_4]
example : check_f817f495db3f_4 "乡镇人民政府" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_f817f495db3f_4 "街道办事处" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_f817f495db3f_4 "未列入" true true false (fun _ => true) = none := by decide
example : check_f817f495db3f_4 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_f817f495db3f_4 "乡镇人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
