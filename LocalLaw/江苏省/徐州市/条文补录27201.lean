import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第三十一条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_5de143724a26_31 : List String := ["单位", "个人"]
def check_5de143724a26_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5de143724a26_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_5de143724a26_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5de143724a26_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5de143724a26_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5de143724a26_31]
example : check_5de143724a26_31 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_5de143724a26_31 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_5de143724a26_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_5de143724a26_31 "单位" true true true (fun _ => true) = none := by decide
example : check_5de143724a26_31 "单位" false true false (fun _ => true) = none := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第四十四条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_87418de26d2b_44 : List String := ["各级人民政府"]
def check_87418de26d2b_44 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_87418de26d2b_44 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_87418de26d2b_44 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_87418de26d2b_44 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_87418de26d2b_44 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_87418de26d2b_44]
example : check_87418de26d2b_44 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_87418de26d2b_44 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_87418de26d2b_44 "未列入" true true false (fun _ => true) = none := by decide
example : check_87418de26d2b_44 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_87418de26d2b_44 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第十九条（节选）　单位和个人应当采取有效措施
明示义务主体与共同条件
-/
def subjects_e049e6c4dd10_19 : List String := ["单位", "个人"]
def check_e049e6c4dd10_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e049e6c4dd10_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "单位和个人应当采取有效措施" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e049e6c4dd10_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e049e6c4dd10_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e049e6c4dd10_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e049e6c4dd10_19]
example : check_e049e6c4dd10_19 "单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e049e6c4dd10_19 "个人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e049e6c4dd10_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_e049e6c4dd10_19 "单位" true true true (fun _ => true) = none := by decide
example : check_e049e6c4dd10_19 "单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
