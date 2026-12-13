import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十条（节选）　市建设主管部门应当及时公开国家明令禁止或者限制采用的技术及产品目录
明示义务主体与共同条件
-/
def subjects_72b048b017f6_10 : List String := ["市建设主管部门"]
def check_72b048b017f6_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_72b048b017f6_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市建设主管部门应当及时公开国家明令禁止或者限制采用的技术及产品目录" then "已记载履行" else "缺履行记录")
  else none
theorem rule_72b048b017f6_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_72b048b017f6_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_72b048b017f6_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_72b048b017f6_10]
example : check_72b048b017f6_10 "市建设主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_72b048b017f6_10 "市建设主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_72b048b017f6_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_72b048b017f6_10 "市建设主管部门" true true true (fun _ => true) = none := by decide
example : check_72b048b017f6_10 "市建设主管部门" false true false (fun _ => true) = none := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第二十九条（节选）　农业、林业等主管部门应当
明示义务主体与共同条件
-/
def subjects_41e768e84e07_29 : List String := ["农业、林业等主管部门"]
def check_41e768e84e07_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_41e768e84e07_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "农业、林业等主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_41e768e84e07_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_41e768e84e07_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_41e768e84e07_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_41e768e84e07_29]
example : check_41e768e84e07_29 "农业、林业等主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_41e768e84e07_29 "农业、林业等主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_41e768e84e07_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_41e768e84e07_29 "农业、林业等主管部门" true true true (fun _ => true) = none := by decide
example : check_41e768e84e07_29 "农业、林业等主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
