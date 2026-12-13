import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第四条（节选）　县级以上志愿服务工作领导机构负责本行政区域内志愿服务工作的指导、协调，其办事机构设在同级共青团组织
明示办理主体与职责范围
-/
def subjects_141abe6d9494_4 : List String := ["县级以上志愿服务工作领导机构"]
def check_141abe6d9494_4 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_141abe6d9494_4 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上志愿服务工作领导机构负责本行政区域内志愿服务工作的指导、协调，其办事机构设在同级共青团组织" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_141abe6d9494_4 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_141abe6d9494_4 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_141abe6d9494_4 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_141abe6d9494_4]
example : check_141abe6d9494_4 "县级以上志愿服务工作领导机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_141abe6d9494_4 "县级以上志愿服务工作领导机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_141abe6d9494_4 "未列入" true true false (fun _ => true) = none := by decide
example : check_141abe6d9494_4 "县级以上志愿服务工作领导机构" true true true (fun _ => true) = none := by decide
example : check_141abe6d9494_4 "县级以上志愿服务工作领导机构" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第六条（节选）　自治区文化行政主管部门、木卡姆艺术流传地人民政府文化行政主管部门负责本行政区域内的木卡姆艺术保护和管理工作
明示办理主体与职责范围
-/
def subjects_76852e1327f0_6 : List String := ["自治区文化行政主管部门", "木卡姆艺术流传地人民政府文化行政主管部门"]
def check_76852e1327f0_6 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_76852e1327f0_6 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治区文化行政主管部门、木卡姆艺术流传地人民政府文化行政主管部门负责本行政区域内的木卡姆艺术保护和管理工作" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_76852e1327f0_6 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_76852e1327f0_6 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_76852e1327f0_6 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_76852e1327f0_6]
example : check_76852e1327f0_6 "自治区文化行政主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_76852e1327f0_6 "木卡姆艺术流传地人民政府文化行政主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_76852e1327f0_6 "未列入" true true false (fun _ => true) = none := by decide
example : check_76852e1327f0_6 "自治区文化行政主管部门" true true true (fun _ => true) = none := by decide
example : check_76852e1327f0_6 "自治区文化行政主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
