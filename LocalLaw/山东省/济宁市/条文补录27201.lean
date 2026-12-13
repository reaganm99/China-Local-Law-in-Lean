import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十六条（节选）　交通运输主管部门负责港口、码头和公路两侧边沟等区域水环境保护
明示办理主体与职责范围
-/
def subjects_037a28b8c8f0_16 : List String := ["交通运输主管部门"]
def check_037a28b8c8f0_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_037a28b8c8f0_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "交通运输主管部门负责港口、码头和公路两侧边沟等区域水环境保护" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_037a28b8c8f0_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_037a28b8c8f0_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_037a28b8c8f0_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_037a28b8c8f0_16]
example : check_037a28b8c8f0_16 "交通运输主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_037a28b8c8f0_16 "交通运输主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_037a28b8c8f0_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_037a28b8c8f0_16 "交通运输主管部门" true true true (fun _ => true) = none := by decide
example : check_037a28b8c8f0_16 "交通运输主管部门" false true false (fun _ => true) = none := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十八条（节选）　卫生健康主管部门负责生活饮用水卫生监督
明示办理主体与职责范围
-/
def subjects_037a28b8c8f0_18 : List String := ["卫生健康主管部门"]
def check_037a28b8c8f0_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_037a28b8c8f0_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "卫生健康主管部门负责生活饮用水卫生监督" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_037a28b8c8f0_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_037a28b8c8f0_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_037a28b8c8f0_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_037a28b8c8f0_18]
example : check_037a28b8c8f0_18 "卫生健康主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_037a28b8c8f0_18 "卫生健康主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_037a28b8c8f0_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_037a28b8c8f0_18 "卫生健康主管部门" true true true (fun _ => true) = none := by decide
example : check_037a28b8c8f0_18 "卫生健康主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
