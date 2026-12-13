import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第二十三条（节选）　县（市）、区人民政府负责拟订本辖区内无居民海岛命名、更名和名称注销方案
明示办理主体与职责范围
-/
def subjects_f9bcf2b6665a_23 : List String := ["县（市）、区人民政府"]
def check_f9bcf2b6665a_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f9bcf2b6665a_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县（市）、区人民政府负责拟订本辖区内无居民海岛命名、更名和名称注销方案" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_f9bcf2b6665a_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f9bcf2b6665a_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f9bcf2b6665a_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f9bcf2b6665a_23]
example : check_f9bcf2b6665a_23 "县（市）、区人民政府" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_f9bcf2b6665a_23 "县（市）、区人民政府" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_f9bcf2b6665a_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_f9bcf2b6665a_23 "县（市）、区人民政府" true true true (fun _ => true) = none := by decide
example : check_f9bcf2b6665a_23 "县（市）、区人民政府" false true false (fun _ => true) = none := by decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第十六条（节选）　市和区县（市）人民政府以及有关部门、单位应当
明示义务主体与共同条件
-/
def subjects_34e2718ac47e_16 : List String := ["市和区县（市）人民政府以及有关部门、单位"]
def check_34e2718ac47e_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_34e2718ac47e_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区县（市）人民政府以及有关部门、单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_34e2718ac47e_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_34e2718ac47e_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_34e2718ac47e_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_34e2718ac47e_16]
example : check_34e2718ac47e_16 "市和区县（市）人民政府以及有关部门、单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_34e2718ac47e_16 "市和区县（市）人民政府以及有关部门、单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_34e2718ac47e_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_34e2718ac47e_16 "市和区县（市）人民政府以及有关部门、单位" true true true (fun _ => true) = none := by decide
example : check_34e2718ac47e_16 "市和区县（市）人民政府以及有关部门、单位" false true false (fun _ => true) = none := by decide

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第五条（节选）　市和区（县、市）人民政府负责
明示办理主体与职责范围
-/
def subjects_12ca3594e2e8_5 : List String := ["市和区（县、市）人民政府"]
def check_12ca3594e2e8_5 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_12ca3594e2e8_5 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区（县、市）人民政府负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_12ca3594e2e8_5 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_12ca3594e2e8_5 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_12ca3594e2e8_5 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_12ca3594e2e8_5]
example : check_12ca3594e2e8_5 "市和区（县、市）人民政府" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_12ca3594e2e8_5 "市和区（县、市）人民政府" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_12ca3594e2e8_5 "未列入" true true false (fun _ => true) = none := by decide
example : check_12ca3594e2e8_5 "市和区（县、市）人民政府" true true true (fun _ => true) = none := by decide
example : check_12ca3594e2e8_5 "市和区（县、市）人民政府" false true false (fun _ => true) = none := by decide

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第十一条（节选）　学校、幼儿园应当
明示义务主体与共同条件
-/
def subjects_12ca3594e2e8_11 : List String := ["学校", "幼儿园"]
def check_12ca3594e2e8_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_12ca3594e2e8_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "学校、幼儿园应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_12ca3594e2e8_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_12ca3594e2e8_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_12ca3594e2e8_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_12ca3594e2e8_11]
example : check_12ca3594e2e8_11 "学校" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_12ca3594e2e8_11 "幼儿园" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_12ca3594e2e8_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_12ca3594e2e8_11 "学校" true true true (fun _ => true) = none := by decide
example : check_12ca3594e2e8_11 "学校" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
