import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第十七条（节选）　村民委员会、居民委员会负责
明示办理主体与职责范围
-/
def subjects_7d869faea8dd_17 : List String := ["村民委员会", "居民委员会"]
def check_7d869faea8dd_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7d869faea8dd_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、居民委员会负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_7d869faea8dd_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7d869faea8dd_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7d869faea8dd_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7d869faea8dd_17]
example : check_7d869faea8dd_17 "村民委员会" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_7d869faea8dd_17 "居民委员会" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_7d869faea8dd_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_7d869faea8dd_17 "村民委员会" true true true (fun _ => true) = none := by decide
example : check_7d869faea8dd_17 "村民委员会" false true false (fun _ => true) = none := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十六条（节选）　市应急管理行政主管部门应当会同有关部门
明示义务主体与共同条件
-/
def subjects_6ccc1caf355f_26 : List String := ["市应急管理行政主管部门"]
def check_6ccc1caf355f_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6ccc1caf355f_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市应急管理行政主管部门应当会同有关部门" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6ccc1caf355f_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6ccc1caf355f_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6ccc1caf355f_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6ccc1caf355f_26]
example : check_6ccc1caf355f_26 "市应急管理行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6ccc1caf355f_26 "市应急管理行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6ccc1caf355f_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_6ccc1caf355f_26 "市应急管理行政主管部门" true true true (fun _ => true) = none := by decide
example : check_6ccc1caf355f_26 "市应急管理行政主管部门" false true false (fun _ => true) = none := by decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第五条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_70f6535ed6b5_5 : List String := ["各级人民政府"]
def check_70f6535ed6b5_5 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_70f6535ed6b5_5 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_70f6535ed6b5_5 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_70f6535ed6b5_5 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_70f6535ed6b5_5 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_70f6535ed6b5_5]
example : check_70f6535ed6b5_5 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_70f6535ed6b5_5 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_70f6535ed6b5_5 "未列入" true true false (fun _ => true) = none := by decide
example : check_70f6535ed6b5_5 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_70f6535ed6b5_5 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十条（节选）　市、区人民政府和江北新区管理机构以及有关部门和单位应当
明示义务主体与共同条件
-/
def subjects_46663b52e1c9_30 : List String := ["市、区人民政府和江北新区管理机构以及有关部门和单位"]
def check_46663b52e1c9_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_46663b52e1c9_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区人民政府和江北新区管理机构以及有关部门和单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_46663b52e1c9_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_46663b52e1c9_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_46663b52e1c9_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_46663b52e1c9_30]
example : check_46663b52e1c9_30 "市、区人民政府和江北新区管理机构以及有关部门和单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_46663b52e1c9_30 "市、区人民政府和江北新区管理机构以及有关部门和单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_46663b52e1c9_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_46663b52e1c9_30 "市、区人民政府和江北新区管理机构以及有关部门和单位" true true true (fun _ => true) = none := by decide
example : check_46663b52e1c9_30 "市、区人民政府和江北新区管理机构以及有关部门和单位" false true false (fun _ => true) = none := by decide

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第二十九条（节选）　市、区人民政府和江北新区管理机构应当
明示义务主体与共同条件
-/
def subjects_5567adcc145b_29 : List String := ["市、区人民政府和江北新区管理机构"]
def check_5567adcc145b_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5567adcc145b_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区人民政府和江北新区管理机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5567adcc145b_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5567adcc145b_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5567adcc145b_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5567adcc145b_29]
example : check_5567adcc145b_29 "市、区人民政府和江北新区管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5567adcc145b_29 "市、区人民政府和江北新区管理机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5567adcc145b_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_5567adcc145b_29 "市、区人民政府和江北新区管理机构" true true true (fun _ => true) = none := by decide
example : check_5567adcc145b_29 "市、区人民政府和江北新区管理机构" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
