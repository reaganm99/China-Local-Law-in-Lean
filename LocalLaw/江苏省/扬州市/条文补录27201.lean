import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二十条（节选）　公民应当文明上网
明示义务主体与共同条件
-/
def subjects_8833c3937c2f_20 : List String := ["公民"]
def check_8833c3937c2f_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8833c3937c2f_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "公民应当文明上网" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8833c3937c2f_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8833c3937c2f_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8833c3937c2f_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8833c3937c2f_20]
example : check_8833c3937c2f_20 "公民" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8833c3937c2f_20 "公民" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8833c3937c2f_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_8833c3937c2f_20 "公民" true true true (fun _ => true) = none := by decide
example : check_8833c3937c2f_20 "公民" false true false (fun _ => true) = none := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第三十五条（节选）　广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会应当
明示义务主体与共同条件
-/
def subjects_7479e7864e22_35 : List String := ["广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会"]
def check_7479e7864e22_35 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7479e7864e22_35 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7479e7864e22_35 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7479e7864e22_35 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7479e7864e22_35 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7479e7864e22_35]
example : check_7479e7864e22_35 "广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7479e7864e22_35 "广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7479e7864e22_35 "未列入" true true false (fun _ => true) = none := by decide
example : check_7479e7864e22_35 "广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会" true true true (fun _ => true) = none := by decide
example : check_7479e7864e22_35 "广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
