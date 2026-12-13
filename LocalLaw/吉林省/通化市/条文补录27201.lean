import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_46eb281add11_30 : List String := ["单位", "个人"]
def check_46eb281add11_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_46eb281add11_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_46eb281add11_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_46eb281add11_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_46eb281add11_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_46eb281add11_30]
example : check_46eb281add11_30 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_46eb281add11_30 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_46eb281add11_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_46eb281add11_30 "单位" true true true (fun _ => true) = none := by decide
example : check_46eb281add11_30 "单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
