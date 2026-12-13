import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第三十二条（节选）　动物养殖单位、相关管理协会、动物保护组织等社会团体可以
行使选择权的主体范围
-/
def subjects_f0827efcffa1_32 : List String := ["动物养殖单位", "相关管理协会", "动物保护组织等社会团体"]
def check_f0827efcffa1_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f0827efcffa1_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "动物养殖单位、相关管理协会、动物保护组织等社会团体可以" then "已作选择" else "未作选择")
  else none
theorem rule_f0827efcffa1_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f0827efcffa1_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f0827efcffa1_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f0827efcffa1_32]
example : check_f0827efcffa1_32 "动物养殖单位" true true false (fun _ => true) = some "已作选择" := by decide
example : check_f0827efcffa1_32 "动物保护组织等社会团体" true true false (fun _ => false) = some "未作选择" := by decide
example : check_f0827efcffa1_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_f0827efcffa1_32 "动物养殖单位" true true true (fun _ => true) = none := by decide
example : check_f0827efcffa1_32 "动物养殖单位" false true false (fun _ => true) = none := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十七条（节选）　公民应当文明上网
明示义务主体与共同条件
-/
def subjects_c340d8a07de7_17 : List String := ["公民"]
def check_c340d8a07de7_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c340d8a07de7_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "公民应当文明上网" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c340d8a07de7_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c340d8a07de7_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c340d8a07de7_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c340d8a07de7_17]
example : check_c340d8a07de7_17 "公民" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c340d8a07de7_17 "公民" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c340d8a07de7_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_c340d8a07de7_17 "公民" true true true (fun _ => true) = none := by decide
example : check_c340d8a07de7_17 "公民" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
