import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第九条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_8b0ce4593f62_9 : List String := ["单位", "个人"]
def check_8b0ce4593f62_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8b0ce4593f62_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_8b0ce4593f62_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8b0ce4593f62_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8b0ce4593f62_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8b0ce4593f62_9]
example : check_8b0ce4593f62_9 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_8b0ce4593f62_9 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_8b0ce4593f62_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_8b0ce4593f62_9 "单位" true true true (fun _ => true) = none := by decide
example : check_8b0ce4593f62_9 "单位" false true false (fun _ => true) = none := by decide

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第七条（节选）　市、旗县级人民政府市场监督管理部门负责监督检查蒙药的经营和使用
明示办理主体与职责范围
-/
def subjects_18d7ca693cf3_7 : List String := ["市、旗县级人民政府市场监督管理部门"]
def check_18d7ca693cf3_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_18d7ca693cf3_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、旗县级人民政府市场监督管理部门负责监督检查蒙药的经营和使用" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_18d7ca693cf3_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_18d7ca693cf3_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_18d7ca693cf3_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_18d7ca693cf3_7]
example : check_18d7ca693cf3_7 "市、旗县级人民政府市场监督管理部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_18d7ca693cf3_7 "市、旗县级人民政府市场监督管理部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_18d7ca693cf3_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_18d7ca693cf3_7 "市、旗县级人民政府市场监督管理部门" true true true (fun _ => true) = none := by decide
example : check_18d7ca693cf3_7 "市、旗县级人民政府市场监督管理部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
