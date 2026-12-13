import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第四十条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_efe8b96558f0_40 : List String := ["单位", "个人"]
def check_efe8b96558f0_40 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_efe8b96558f0_40 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_efe8b96558f0_40 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_efe8b96558f0_40 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_efe8b96558f0_40 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_efe8b96558f0_40]
example : check_efe8b96558f0_40 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_efe8b96558f0_40 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_efe8b96558f0_40 "未列入" true true false (fun _ => true) = none := by decide
example : check_efe8b96558f0_40 "单位" true true true (fun _ => true) = none := by decide
example : check_efe8b96558f0_40 "单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
