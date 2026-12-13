import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第十五条（节选）　市和柯桥区、诸暨市、嵊州市林业行政主管部门应当
明示义务主体与共同条件
-/
def subjects_f2245953167f_15 : List String := ["市和柯桥区、诸暨市、嵊州市林业行政主管部门"]
def check_f2245953167f_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f2245953167f_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和柯桥区、诸暨市、嵊州市林业行政主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f2245953167f_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f2245953167f_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f2245953167f_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f2245953167f_15]
example : check_f2245953167f_15 "市和柯桥区、诸暨市、嵊州市林业行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f2245953167f_15 "市和柯桥区、诸暨市、嵊州市林业行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f2245953167f_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_f2245953167f_15 "市和柯桥区、诸暨市、嵊州市林业行政主管部门" true true true (fun _ => true) = none := by decide
example : check_f2245953167f_15 "市和柯桥区、诸暨市、嵊州市林业行政主管部门" false true false (fun _ => true) = none := by decide

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第十九条（节选）　市和柯桥区、诸暨市、嵊州市人民政府应当重视香榧基础研究
明示义务主体与共同条件
-/
def subjects_f2245953167f_19 : List String := ["市和柯桥区、诸暨市、嵊州市人民政府"]
def check_f2245953167f_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f2245953167f_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和柯桥区、诸暨市、嵊州市人民政府应当重视香榧基础研究" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f2245953167f_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f2245953167f_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f2245953167f_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f2245953167f_19]
example : check_f2245953167f_19 "市和柯桥区、诸暨市、嵊州市人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f2245953167f_19 "市和柯桥区、诸暨市、嵊州市人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f2245953167f_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_f2245953167f_19 "市和柯桥区、诸暨市、嵊州市人民政府" true true true (fun _ => true) = none := by decide
example : check_f2245953167f_19 "市和柯桥区、诸暨市、嵊州市人民政府" false true false (fun _ => true) = none := by decide

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第九条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_c7873ffdece3_9 : List String := ["各级人民政府和有关部门"]
def check_c7873ffdece3_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c7873ffdece3_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c7873ffdece3_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c7873ffdece3_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c7873ffdece3_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c7873ffdece3_9]
example : check_c7873ffdece3_9 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c7873ffdece3_9 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c7873ffdece3_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_c7873ffdece3_9 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_c7873ffdece3_9 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第十八条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_c7873ffdece3_18 : List String := ["各级人民政府和有关部门"]
def check_c7873ffdece3_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c7873ffdece3_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c7873ffdece3_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c7873ffdece3_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c7873ffdece3_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c7873ffdece3_18]
example : check_c7873ffdece3_18 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c7873ffdece3_18 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c7873ffdece3_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_c7873ffdece3_18 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_c7873ffdece3_18 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第十九条（节选）　宣传、文化、档案等部门和党史、社科、党校、高等学校等机构应当
明示义务主体与共同条件
-/
def subjects_c7873ffdece3_19 : List String := ["宣传、文化、档案等部门和党史、社科、党校、高等学校等机构"]
def check_c7873ffdece3_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c7873ffdece3_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "宣传、文化、档案等部门和党史、社科、党校、高等学校等机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c7873ffdece3_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c7873ffdece3_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c7873ffdece3_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c7873ffdece3_19]
example : check_c7873ffdece3_19 "宣传、文化、档案等部门和党史、社科、党校、高等学校等机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c7873ffdece3_19 "宣传、文化、档案等部门和党史、社科、党校、高等学校等机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c7873ffdece3_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_c7873ffdece3_19 "宣传、文化、档案等部门和党史、社科、党校、高等学校等机构" true true true (fun _ => true) = none := by decide
example : check_c7873ffdece3_19 "宣传、文化、档案等部门和党史、社科、党校、高等学校等机构" false true false (fun _ => true) = none := by decide

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第二十一条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_c7873ffdece3_21 : List String := ["各级人民政府和有关部门"]
def check_c7873ffdece3_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c7873ffdece3_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c7873ffdece3_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c7873ffdece3_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c7873ffdece3_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c7873ffdece3_21]
example : check_c7873ffdece3_21 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c7873ffdece3_21 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c7873ffdece3_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_c7873ffdece3_21 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_c7873ffdece3_21 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第二十三条（节选）　市人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_c7873ffdece3_23 : List String := ["市人民政府和有关部门"]
def check_c7873ffdece3_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c7873ffdece3_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c7873ffdece3_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c7873ffdece3_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c7873ffdece3_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c7873ffdece3_23]
example : check_c7873ffdece3_23 "市人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c7873ffdece3_23 "市人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c7873ffdece3_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_c7873ffdece3_23 "市人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_c7873ffdece3_23 "市人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当
明示义务主体与共同条件
-/
def subjects_94a8a79196ed_29 : List String := ["市和区、县（市）人民政府"]
def check_94a8a79196ed_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_94a8a79196ed_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区、县（市）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_94a8a79196ed_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_94a8a79196ed_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_94a8a79196ed_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_94a8a79196ed_29]
example : check_94a8a79196ed_29 "市和区、县（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_94a8a79196ed_29 "市和区、县（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_94a8a79196ed_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_94a8a79196ed_29 "市和区、县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_94a8a79196ed_29 "市和区、县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第十五条（节选）　市和县（市、区）人民政府应当
明示义务主体与共同条件
-/
def subjects_6d4f9e0783da_15 : List String := ["市和县（市、区）人民政府"]
def check_6d4f9e0783da_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6d4f9e0783da_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和县（市、区）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6d4f9e0783da_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6d4f9e0783da_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6d4f9e0783da_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6d4f9e0783da_15]
example : check_6d4f9e0783da_15 "市和县（市、区）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6d4f9e0783da_15 "市和县（市、区）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6d4f9e0783da_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_6d4f9e0783da_15 "市和县（市、区）人民政府" true true true (fun _ => true) = none := by decide
example : check_6d4f9e0783da_15 "市和县（市、区）人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
