import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十八条（节选）　建设工程勘察、设计单位不得
行为限制对象与共同例外
-/
def subjects_09679902a487_18 : List String := ["建设工程勘察、设计单位"]
def check_09679902a487_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_09679902a487_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "建设工程勘察、设计单位不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_09679902a487_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_09679902a487_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_09679902a487_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_09679902a487_18]
example : check_09679902a487_18 "建设工程勘察、设计单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_09679902a487_18 "建设工程勘察、设计单位" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_09679902a487_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_09679902a487_18 "建设工程勘察、设计单位" true true true (fun _ => true) = none := by decide
example : check_09679902a487_18 "建设工程勘察、设计单位" false true false (fun _ => true) = none := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第二十二条（节选）　机动车辆、非机动车辆所有人或者使用人应当
明示义务主体与共同条件
-/
def subjects_0ca721803c3d_22 : List String := ["机动车辆、非机动车辆所有人", "使用人"]
def check_0ca721803c3d_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0ca721803c3d_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "机动车辆、非机动车辆所有人或者使用人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0ca721803c3d_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0ca721803c3d_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0ca721803c3d_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0ca721803c3d_22]
example : check_0ca721803c3d_22 "机动车辆、非机动车辆所有人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0ca721803c3d_22 "使用人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0ca721803c3d_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_0ca721803c3d_22 "机动车辆、非机动车辆所有人" true true true (fun _ => true) = none := by decide
example : check_0ca721803c3d_22 "机动车辆、非机动车辆所有人" false true false (fun _ => true) = none := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十四条（节选）　农业农村、林业行政主管部门应当
明示义务主体与共同条件
-/
def subjects_d3c2dd0ec7f5_54 : List String := ["农业农村、林业行政主管部门"]
def check_d3c2dd0ec7f5_54 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d3c2dd0ec7f5_54 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "农业农村、林业行政主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d3c2dd0ec7f5_54 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d3c2dd0ec7f5_54 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d3c2dd0ec7f5_54 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d3c2dd0ec7f5_54]
example : check_d3c2dd0ec7f5_54 "农业农村、林业行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d3c2dd0ec7f5_54 "农业农村、林业行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d3c2dd0ec7f5_54 "未列入" true true false (fun _ => true) = none := by decide
example : check_d3c2dd0ec7f5_54 "农业农村、林业行政主管部门" true true true (fun _ => true) = none := by decide
example : check_d3c2dd0ec7f5_54 "农业农村、林业行政主管部门" false true false (fun _ => true) = none := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第二十一条（节选）　养犬人、养犬单位应当
明示义务主体与共同条件
-/
def subjects_763c0c26e42b_21 : List String := ["养犬人", "养犬单位"]
def check_763c0c26e42b_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_763c0c26e42b_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "养犬人、养犬单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_763c0c26e42b_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_763c0c26e42b_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_763c0c26e42b_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_763c0c26e42b_21]
example : check_763c0c26e42b_21 "养犬人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_763c0c26e42b_21 "养犬单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_763c0c26e42b_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_763c0c26e42b_21 "养犬人" true true true (fun _ => true) = none := by decide
example : check_763c0c26e42b_21 "养犬人" false true false (fun _ => true) = none := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三十六条（节选）　社区居民委员会、村民委员会、业主委员会可以
行使选择权的主体范围
-/
def subjects_763c0c26e42b_36 : List String := ["社区居民委员会", "村民委员会", "业主委员会"]
def check_763c0c26e42b_36 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_763c0c26e42b_36 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "社区居民委员会、村民委员会、业主委员会可以" then "已作选择" else "未作选择")
  else none
theorem rule_763c0c26e42b_36 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_763c0c26e42b_36 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_763c0c26e42b_36 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_763c0c26e42b_36]
example : check_763c0c26e42b_36 "社区居民委员会" true true false (fun _ => true) = some "已作选择" := by decide
example : check_763c0c26e42b_36 "业主委员会" true true false (fun _ => false) = some "未作选择" := by decide
example : check_763c0c26e42b_36 "未列入" true true false (fun _ => true) = none := by decide
example : check_763c0c26e42b_36 "社区居民委员会" true true true (fun _ => true) = none := by decide
example : check_763c0c26e42b_36 "社区居民委员会" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
