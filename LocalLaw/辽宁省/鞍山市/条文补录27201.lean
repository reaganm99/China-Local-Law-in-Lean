import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十七条（节选）　房屋所有人、使用人必须
明示义务主体与共同条件
-/
def subjects_0b7d940cc60a_17 : List String := ["房屋所有人", "使用人"]
def check_0b7d940cc60a_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0b7d940cc60a_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "房屋所有人、使用人必须" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0b7d940cc60a_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0b7d940cc60a_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0b7d940cc60a_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0b7d940cc60a_17]
example : check_0b7d940cc60a_17 "房屋所有人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0b7d940cc60a_17 "使用人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0b7d940cc60a_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_0b7d940cc60a_17 "房屋所有人" true true true (fun _ => true) = none := by decide
example : check_0b7d940cc60a_17 "房屋所有人" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
