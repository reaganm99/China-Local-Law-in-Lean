import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第五十五条（节选）　市和区（市）县人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_aafa900937ca_55 : List String := ["市和区（市）县人民政府及其有关部门"]
def check_aafa900937ca_55 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_aafa900937ca_55 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区（市）县人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_aafa900937ca_55 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_aafa900937ca_55 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_aafa900937ca_55 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_aafa900937ca_55]
example : check_aafa900937ca_55 "市和区（市）县人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_aafa900937ca_55 "市和区（市）县人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_aafa900937ca_55 "未列入" true true false (fun _ => true) = none := by decide
example : check_aafa900937ca_55 "市和区（市）县人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_aafa900937ca_55 "市和区（市）县人民政府及其有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
