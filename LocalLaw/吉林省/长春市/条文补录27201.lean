import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十一条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_50454684dd2d_41 : List String := ["单位", "个人"]
def check_50454684dd2d_41 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_50454684dd2d_41 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_50454684dd2d_41 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_50454684dd2d_41 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_50454684dd2d_41 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_50454684dd2d_41]
example : check_50454684dd2d_41 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_50454684dd2d_41 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_50454684dd2d_41 "未列入" true true false (fun _ => true) = none := by decide
example : check_50454684dd2d_41 "单位" true true true (fun _ => true) = none := by decide
example : check_50454684dd2d_41 "单位" false true false (fun _ => true) = none := by decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十条（节选）　各级林业行政主管部门负责
明示办理主体与职责范围
-/
def subjects_08b28a7c83e7_20 : List String := ["各级林业行政主管部门"]
def check_08b28a7c83e7_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_08b28a7c83e7_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级林业行政主管部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_08b28a7c83e7_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_08b28a7c83e7_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_08b28a7c83e7_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_08b28a7c83e7_20]
example : check_08b28a7c83e7_20 "各级林业行政主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_08b28a7c83e7_20 "各级林业行政主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_08b28a7c83e7_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_08b28a7c83e7_20 "各级林业行政主管部门" true true true (fun _ => true) = none := by decide
example : check_08b28a7c83e7_20 "各级林业行政主管部门" false true false (fun _ => true) = none := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十四条（节选）　市、县（市）、双阳区、九台区动物卫生监督机构负责
明示办理主体与职责范围
-/
def subjects_d77b6c85b624_14 : List String := ["市、县（市）、双阳区、九台区动物卫生监督机构"]
def check_d77b6c85b624_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d77b6c85b624_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（市）、双阳区、九台区动物卫生监督机构负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_d77b6c85b624_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d77b6c85b624_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d77b6c85b624_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d77b6c85b624_14]
example : check_d77b6c85b624_14 "市、县（市）、双阳区、九台区动物卫生监督机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_d77b6c85b624_14 "市、县（市）、双阳区、九台区动物卫生监督机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_d77b6c85b624_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_d77b6c85b624_14 "市、县（市）、双阳区、九台区动物卫生监督机构" true true true (fun _ => true) = none := by decide
example : check_d77b6c85b624_14 "市、县（市）、双阳区、九台区动物卫生监督机构" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
