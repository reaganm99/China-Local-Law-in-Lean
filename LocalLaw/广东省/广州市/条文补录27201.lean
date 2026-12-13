import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第十四条（节选）　国家机关、企业事业单位、人民团体以及其他社会组织应当
明示义务主体与共同条件
-/
def subjects_139a36455d9b_14 : List String := ["国家机关、企业事业单位、人民团体以及其他社会组织"]
def check_139a36455d9b_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_139a36455d9b_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家机关、企业事业单位、人民团体以及其他社会组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_139a36455d9b_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_139a36455d9b_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_139a36455d9b_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_139a36455d9b_14]
example : check_139a36455d9b_14 "国家机关、企业事业单位、人民团体以及其他社会组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_139a36455d9b_14 "国家机关、企业事业单位、人民团体以及其他社会组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_139a36455d9b_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_139a36455d9b_14 "国家机关、企业事业单位、人民团体以及其他社会组织" true true true (fun _ => true) = none := by decide
example : check_139a36455d9b_14 "国家机关、企业事业单位、人民团体以及其他社会组织" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
