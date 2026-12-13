import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第五十五条（节选）　专门委员会、常务委员会工作机构可以
行使选择权的主体范围
-/
def subjects_be098a8d2e5b_55 : List String := ["专门委员会", "常务委员会工作机构"]
def check_be098a8d2e5b_55 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_be098a8d2e5b_55 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "专门委员会、常务委员会工作机构可以" then "已作选择" else "未作选择")
  else none
theorem rule_be098a8d2e5b_55 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_be098a8d2e5b_55 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_be098a8d2e5b_55 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_be098a8d2e5b_55]
example : check_be098a8d2e5b_55 "专门委员会" true true false (fun _ => true) = some "已作选择" := by decide
example : check_be098a8d2e5b_55 "常务委员会工作机构" true true false (fun _ => false) = some "未作选择" := by decide
example : check_be098a8d2e5b_55 "未列入" true true false (fun _ => true) = none := by decide
example : check_be098a8d2e5b_55 "专门委员会" true true true (fun _ => true) = none := by decide
example : check_be098a8d2e5b_55 "专门委员会" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
