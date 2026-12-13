import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第二十二条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_f589ed6a6f43_22 : List String := ["单位", "个人"]
def check_f589ed6a6f43_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f589ed6a6f43_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_f589ed6a6f43_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f589ed6a6f43_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f589ed6a6f43_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f589ed6a6f43_22]
example : check_f589ed6a6f43_22 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_f589ed6a6f43_22 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_f589ed6a6f43_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_f589ed6a6f43_22 "单位" true true true (fun _ => true) = none := by decide
example : check_f589ed6a6f43_22 "单位" false true false (fun _ => true) = none := by decide

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十六条（节选）　市、有关旗县区人民政府应当
明示义务主体与共同条件
-/
def subjects_e636eba15350_26 : List String := ["市、有关旗县区人民政府"]
def check_e636eba15350_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e636eba15350_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、有关旗县区人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e636eba15350_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e636eba15350_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e636eba15350_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e636eba15350_26]
example : check_e636eba15350_26 "市、有关旗县区人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e636eba15350_26 "市、有关旗县区人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e636eba15350_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_e636eba15350_26 "市、有关旗县区人民政府" true true true (fun _ => true) = none := by decide
example : check_e636eba15350_26 "市、有关旗县区人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
