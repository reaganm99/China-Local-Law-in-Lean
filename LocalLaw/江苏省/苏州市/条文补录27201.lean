import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十九条（节选）　国家机构、社会团体、企业事业单位和其他组织应当
明示义务主体与共同条件
-/
def subjects_3bcc3d766935_29 : List String := ["国家机构、社会团体、企业事业单位和其他组织"]
def check_3bcc3d766935_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3bcc3d766935_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家机构、社会团体、企业事业单位和其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3bcc3d766935_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3bcc3d766935_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3bcc3d766935_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3bcc3d766935_29]
example : check_3bcc3d766935_29 "国家机构、社会团体、企业事业单位和其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3bcc3d766935_29 "国家机构、社会团体、企业事业单位和其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3bcc3d766935_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_3bcc3d766935_29 "国家机构、社会团体、企业事业单位和其他组织" true true true (fun _ => true) = none := by decide
example : check_3bcc3d766935_29 "国家机构、社会团体、企业事业单位和其他组织" false true false (fun _ => true) = none := by decide

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二十八条（节选）　林业、自然资源和规划、生态环境、水务、农业农村等部门应当
明示义务主体与共同条件
-/
def subjects_e1a12cb1528a_28 : List String := ["林业、自然资源和规划、生态环境、水务、农业农村等部门"]
def check_e1a12cb1528a_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e1a12cb1528a_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "林业、自然资源和规划、生态环境、水务、农业农村等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e1a12cb1528a_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e1a12cb1528a_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e1a12cb1528a_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e1a12cb1528a_28]
example : check_e1a12cb1528a_28 "林业、自然资源和规划、生态环境、水务、农业农村等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e1a12cb1528a_28 "林业、自然资源和规划、生态环境、水务、农业农村等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e1a12cb1528a_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_e1a12cb1528a_28 "林业、自然资源和规划、生态环境、水务、农业农村等部门" true true true (fun _ => true) = none := by decide
example : check_e1a12cb1528a_28 "林业、自然资源和规划、生态环境、水务、农业农村等部门" false true false (fun _ => true) = none := by decide

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位和其他组织应当
明示义务主体与共同条件
-/
def subjects_0e1e336e9ed1_9 : List String := ["国家机关、社会团体、企业事业单位和其他组织"]
def check_0e1e336e9ed1_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0e1e336e9ed1_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家机关、社会团体、企业事业单位和其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0e1e336e9ed1_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0e1e336e9ed1_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0e1e336e9ed1_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0e1e336e9ed1_9]
example : check_0e1e336e9ed1_9 "国家机关、社会团体、企业事业单位和其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0e1e336e9ed1_9 "国家机关、社会团体、企业事业单位和其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0e1e336e9ed1_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_0e1e336e9ed1_9 "国家机关、社会团体、企业事业单位和其他组织" true true true (fun _ => true) = none := by decide
example : check_0e1e336e9ed1_9 "国家机关、社会团体、企业事业单位和其他组织" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
