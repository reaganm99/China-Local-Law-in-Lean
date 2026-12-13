import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第八条（节选）　村民委员会、养蜂单位和个人应当
明示义务主体与共同条件
-/
def subjects_08700f950505_8 : List String := ["村民委员会、养蜂单位和个人"]
def check_08700f950505_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_08700f950505_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、养蜂单位和个人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_08700f950505_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_08700f950505_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_08700f950505_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_08700f950505_8]
example : check_08700f950505_8 "村民委员会、养蜂单位和个人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_08700f950505_8 "村民委员会、养蜂单位和个人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_08700f950505_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_08700f950505_8 "村民委员会、养蜂单位和个人" true true true (fun _ => true) = none := by decide
example : check_08700f950505_8 "村民委员会、养蜂单位和个人" false true false (fun _ => true) = none := by decide

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二十四条（节选）　尼勒克县林业和草原主管部门应当
明示义务主体与共同条件
-/
def subjects_08700f950505_24 : List String := ["尼勒克县林业和草原主管部门"]
def check_08700f950505_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_08700f950505_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "尼勒克县林业和草原主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_08700f950505_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_08700f950505_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_08700f950505_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_08700f950505_24]
example : check_08700f950505_24 "尼勒克县林业和草原主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_08700f950505_24 "尼勒克县林业和草原主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_08700f950505_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_08700f950505_24 "尼勒克县林业和草原主管部门" true true true (fun _ => true) = none := by decide
example : check_08700f950505_24 "尼勒克县林业和草原主管部门" false true false (fun _ => true) = none := by decide

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十三条（节选）　各级渔业行政主管部门负责
明示办理主体与职责范围
-/
def subjects_44a28eeead2a_13 : List String := ["各级渔业行政主管部门"]
def check_44a28eeead2a_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_44a28eeead2a_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级渔业行政主管部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_44a28eeead2a_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_44a28eeead2a_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_44a28eeead2a_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_44a28eeead2a_13]
example : check_44a28eeead2a_13 "各级渔业行政主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_44a28eeead2a_13 "各级渔业行政主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_44a28eeead2a_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_44a28eeead2a_13 "各级渔业行政主管部门" true true true (fun _ => true) = none := by decide
example : check_44a28eeead2a_13 "各级渔业行政主管部门" false true false (fun _ => true) = none := by decide

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二十九条（节选）　城市绿化、林业和草原或者自然资源主管部门应当
明示义务主体与共同条件
-/
def subjects_8b92641bdabe_29 : List String := ["城市绿化、林业和草原或者自然资源主管部门"]
def check_8b92641bdabe_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8b92641bdabe_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "城市绿化、林业和草原或者自然资源主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8b92641bdabe_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8b92641bdabe_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8b92641bdabe_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8b92641bdabe_29]
example : check_8b92641bdabe_29 "城市绿化、林业和草原或者自然资源主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8b92641bdabe_29 "城市绿化、林业和草原或者自然资源主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8b92641bdabe_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_8b92641bdabe_29 "城市绿化、林业和草原或者自然资源主管部门" true true true (fun _ => true) = none := by decide
example : check_8b92641bdabe_29 "城市绿化、林业和草原或者自然资源主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
