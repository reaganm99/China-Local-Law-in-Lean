import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第三十三条（节选）　市和区、县（市）交通运输主管部门可以
行使选择权的主体范围
-/
def subjects_a731c7e7d414_33 : List String := ["市和区、县（市）交通运输主管部门"]
def check_a731c7e7d414_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a731c7e7d414_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区、县（市）交通运输主管部门可以" then "已作选择" else "未作选择")
  else none
theorem rule_a731c7e7d414_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a731c7e7d414_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a731c7e7d414_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a731c7e7d414_33]
example : check_a731c7e7d414_33 "市和区、县（市）交通运输主管部门" true true false (fun _ => true) = some "已作选择" := by decide
example : check_a731c7e7d414_33 "市和区、县（市）交通运输主管部门" true true false (fun _ => false) = some "未作选择" := by decide
example : check_a731c7e7d414_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_a731c7e7d414_33 "市和区、县（市）交通运输主管部门" true true true (fun _ => true) = none := by decide
example : check_a731c7e7d414_33 "市和区、县（市）交通运输主管部门" false true false (fun _ => true) = none := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第六条（节选）　市和区、县（市）人民政府应当
明示义务主体与共同条件
-/
def subjects_6414920be96c_6 : List String := ["市和区、县（市）人民政府"]
def check_6414920be96c_6 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6414920be96c_6 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区、县（市）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6414920be96c_6 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6414920be96c_6 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6414920be96c_6 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6414920be96c_6]
example : check_6414920be96c_6 "市和区、县（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6414920be96c_6 "市和区、县（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6414920be96c_6 "未列入" true true false (fun _ => true) = none := by decide
example : check_6414920be96c_6 "市和区、县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_6414920be96c_6 "市和区、县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十六条（节选）　商务主管部门负责督促使用燃气的餐饮经营单位加强安全管理
明示办理主体与职责范围
-/
def subjects_3538b5e4481e_36 : List String := ["商务主管部门"]
def check_3538b5e4481e_36 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3538b5e4481e_36 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "商务主管部门负责督促使用燃气的餐饮经营单位加强安全管理" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_3538b5e4481e_36 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3538b5e4481e_36 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3538b5e4481e_36 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3538b5e4481e_36]
example : check_3538b5e4481e_36 "商务主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_3538b5e4481e_36 "商务主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_3538b5e4481e_36 "未列入" true true false (fun _ => true) = none := by decide
example : check_3538b5e4481e_36 "商务主管部门" true true true (fun _ => true) = none := by decide
example : check_3538b5e4481e_36 "商务主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
