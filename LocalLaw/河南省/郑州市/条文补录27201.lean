import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十八条（节选）　市、县（市、区）农业行政管理部门、乡（镇）人民政府应当
明示义务主体与共同条件
-/
def subjects_ca8aee5d1914_28 : List String := ["市、县（市、区）农业行政管理部门、乡（镇）人民政府"]
def check_ca8aee5d1914_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ca8aee5d1914_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（市、区）农业行政管理部门、乡（镇）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ca8aee5d1914_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ca8aee5d1914_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ca8aee5d1914_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ca8aee5d1914_28]
example : check_ca8aee5d1914_28 "市、县（市、区）农业行政管理部门、乡（镇）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ca8aee5d1914_28 "市、县（市、区）农业行政管理部门、乡（镇）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ca8aee5d1914_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_ca8aee5d1914_28 "市、县（市、区）农业行政管理部门、乡（镇）人民政府" true true true (fun _ => true) = none := by decide
example : check_ca8aee5d1914_28 "市、县（市、区）农业行政管理部门、乡（镇）人民政府" false true false (fun _ => true) = none := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第十八条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_1fed1a9eb02e_18 : List String := ["单位", "个人"]
def check_1fed1a9eb02e_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1fed1a9eb02e_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_1fed1a9eb02e_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1fed1a9eb02e_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1fed1a9eb02e_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1fed1a9eb02e_18]
example : check_1fed1a9eb02e_18 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_1fed1a9eb02e_18 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_1fed1a9eb02e_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_1fed1a9eb02e_18 "单位" true true true (fun _ => true) = none := by decide
example : check_1fed1a9eb02e_18 "单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
