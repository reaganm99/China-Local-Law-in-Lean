import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第三十二条（节选）　市、旗区人民政府城市园林绿化主管部门应当
明示义务主体与共同条件
-/
def subjects_0e45be31b32d_32 : List String := ["市、旗区人民政府城市园林绿化主管部门"]
def check_0e45be31b32d_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0e45be31b32d_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、旗区人民政府城市园林绿化主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0e45be31b32d_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0e45be31b32d_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0e45be31b32d_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0e45be31b32d_32]
example : check_0e45be31b32d_32 "市、旗区人民政府城市园林绿化主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0e45be31b32d_32 "市、旗区人民政府城市园林绿化主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0e45be31b32d_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_0e45be31b32d_32 "市、旗区人民政府城市园林绿化主管部门" true true true (fun _ => true) = none := by decide
example : check_0e45be31b32d_32 "市、旗区人民政府城市园林绿化主管部门" false true false (fun _ => true) = none := by decide

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十条（节选）　市、旗区人民政府林业草原行政主管部门应当
明示义务主体与共同条件
-/
def subjects_d1405020d9d6_30 : List String := ["市、旗区人民政府林业草原行政主管部门"]
def check_d1405020d9d6_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d1405020d9d6_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、旗区人民政府林业草原行政主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d1405020d9d6_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d1405020d9d6_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d1405020d9d6_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d1405020d9d6_30]
example : check_d1405020d9d6_30 "市、旗区人民政府林业草原行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d1405020d9d6_30 "市、旗区人民政府林业草原行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d1405020d9d6_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_d1405020d9d6_30 "市、旗区人民政府林业草原行政主管部门" true true true (fun _ => true) = none := by decide
example : check_d1405020d9d6_30 "市、旗区人民政府林业草原行政主管部门" false true false (fun _ => true) = none := by decide

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十五条（节选）　市、有关旗区人民政府应当积极发展农牧业社会化服务
明示义务主体与共同条件
-/
def subjects_64b1d751ff19_25 : List String := ["市、有关旗区人民政府"]
def check_64b1d751ff19_25 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_64b1d751ff19_25 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、有关旗区人民政府应当积极发展农牧业社会化服务" then "已记载履行" else "缺履行记录")
  else none
theorem rule_64b1d751ff19_25 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_64b1d751ff19_25 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_64b1d751ff19_25 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_64b1d751ff19_25]
example : check_64b1d751ff19_25 "市、有关旗区人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_64b1d751ff19_25 "市、有关旗区人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_64b1d751ff19_25 "未列入" true true false (fun _ => true) = none := by decide
example : check_64b1d751ff19_25 "市、有关旗区人民政府" true true true (fun _ => true) = none := by decide
example : check_64b1d751ff19_25 "市、有关旗区人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
