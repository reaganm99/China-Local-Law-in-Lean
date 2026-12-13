import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第二十二条（节选）　中小学校、幼儿园应当
明示义务主体与共同条件
-/
def subjects_2efcf87bd8c9_22 : List String := ["中小学校", "幼儿园"]
def check_2efcf87bd8c9_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2efcf87bd8c9_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "中小学校、幼儿园应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2efcf87bd8c9_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2efcf87bd8c9_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2efcf87bd8c9_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2efcf87bd8c9_22]
example : check_2efcf87bd8c9_22 "中小学校" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2efcf87bd8c9_22 "幼儿园" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2efcf87bd8c9_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_2efcf87bd8c9_22 "中小学校" true true true (fun _ => true) = none := by decide
example : check_2efcf87bd8c9_22 "中小学校" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
