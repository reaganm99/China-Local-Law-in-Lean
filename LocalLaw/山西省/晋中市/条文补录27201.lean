import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第十八条（节选）　各县（区、市）人民政府可以
行使选择权的主体范围
-/
def subjects_e9fe932e6b89_18 : List String := ["各县（区、市）人民政府"]
def check_e9fe932e6b89_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e9fe932e6b89_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各县（区、市）人民政府可以" then "已作选择" else "未作选择")
  else none
theorem rule_e9fe932e6b89_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e9fe932e6b89_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e9fe932e6b89_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e9fe932e6b89_18]
example : check_e9fe932e6b89_18 "各县（区、市）人民政府" true true false (fun _ => true) = some "已作选择" := by decide
example : check_e9fe932e6b89_18 "各县（区、市）人民政府" true true false (fun _ => false) = some "未作选择" := by decide
example : check_e9fe932e6b89_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_e9fe932e6b89_18 "各县（区、市）人民政府" true true true (fun _ => true) = none := by decide
example : check_e9fe932e6b89_18 "各县（区、市）人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
