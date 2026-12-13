import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_b04f1925291a_17 : List String := ["县级以上人民政府及其有关部门"]
def check_b04f1925291a_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b04f1925291a_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b04f1925291a_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b04f1925291a_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b04f1925291a_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b04f1925291a_17]
example : check_b04f1925291a_17 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b04f1925291a_17 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b04f1925291a_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_b04f1925291a_17 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_b04f1925291a_17 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二十三条（节选）　有关单位应当及时受理
明示义务主体与共同条件
-/
def subjects_861fa29a8974_23 : List String := ["有关单位"]
def check_861fa29a8974_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_861fa29a8974_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "有关单位应当及时受理" then "已记载履行" else "缺履行记录")
  else none
theorem rule_861fa29a8974_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_861fa29a8974_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_861fa29a8974_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_861fa29a8974_23]
example : check_861fa29a8974_23 "有关单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_861fa29a8974_23 "有关单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_861fa29a8974_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_861fa29a8974_23 "有关单位" true true true (fun _ => true) = none := by decide
example : check_861fa29a8974_23 "有关单位" false true false (fun _ => true) = none := by decide

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第九条（节选）　父母或其他监护人有义务保障其子女和抚养的学龄儿童按时入学，并受完当地规定年限的义务教育
明示义务主体与共同条件
-/
def subjects_8ea3a0226edc_9 : List String := ["父母或其他监护人"]
def check_8ea3a0226edc_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8ea3a0226edc_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "父母或其他监护人有义务保障其子女和抚养的学龄儿童按时入学，并受完当地规定年限的义务教育" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8ea3a0226edc_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8ea3a0226edc_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8ea3a0226edc_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8ea3a0226edc_9]
example : check_8ea3a0226edc_9 "父母或其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8ea3a0226edc_9 "父母或其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8ea3a0226edc_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_8ea3a0226edc_9 "父母或其他监护人" true true true (fun _ => true) = none := by decide
example : check_8ea3a0226edc_9 "父母或其他监护人" false true false (fun _ => true) = none := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第十四条（节选）　县级以上林业主管部门、国有林场和自然保护区管理机构应当
明示义务主体与共同条件
-/
def subjects_633c78c6f876_14 : List String := ["县级以上林业主管部门、国有林场和自然保护区管理机构"]
def check_633c78c6f876_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_633c78c6f876_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上林业主管部门、国有林场和自然保护区管理机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_633c78c6f876_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_633c78c6f876_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_633c78c6f876_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_633c78c6f876_14]
example : check_633c78c6f876_14 "县级以上林业主管部门、国有林场和自然保护区管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_633c78c6f876_14 "县级以上林业主管部门、国有林场和自然保护区管理机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_633c78c6f876_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_633c78c6f876_14 "县级以上林业主管部门、国有林场和自然保护区管理机构" true true true (fun _ => true) = none := by decide
example : check_633c78c6f876_14 "县级以上林业主管部门、国有林场和自然保护区管理机构" false true false (fun _ => true) = none := by decide

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第二十四条（节选）　县级以上人民政府林草、农业农村等部门应当
明示义务主体与共同条件
-/
def subjects_85c5596222b0_24 : List String := ["县级以上人民政府林草、农业农村等部门"]
def check_85c5596222b0_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_85c5596222b0_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府林草、农业农村等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_85c5596222b0_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_85c5596222b0_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_85c5596222b0_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_85c5596222b0_24]
example : check_85c5596222b0_24 "县级以上人民政府林草、农业农村等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_85c5596222b0_24 "县级以上人民政府林草、农业农村等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_85c5596222b0_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_85c5596222b0_24 "县级以上人民政府林草、农业农村等部门" true true true (fun _ => true) = none := by decide
example : check_85c5596222b0_24 "县级以上人民政府林草、农业农村等部门" false true false (fun _ => true) = none := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四十六条（节选）　邮政企业、快递企业应当
明示义务主体与共同条件
-/
def subjects_8bdce6e75612_46 : List String := ["邮政企业", "快递企业"]
def check_8bdce6e75612_46 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8bdce6e75612_46 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "邮政企业、快递企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8bdce6e75612_46 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8bdce6e75612_46 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8bdce6e75612_46 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8bdce6e75612_46]
example : check_8bdce6e75612_46 "邮政企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8bdce6e75612_46 "快递企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8bdce6e75612_46 "未列入" true true false (fun _ => true) = none := by decide
example : check_8bdce6e75612_46 "邮政企业" true true true (fun _ => true) = none := by decide
example : check_8bdce6e75612_46 "邮政企业" false true false (fun _ => true) = none := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第二十条（节选）　风景名胜区管理机构应当会同风景名胜区所在地人民政府有关部门
明示义务主体与共同条件
-/
def subjects_32153ea0e1b6_20 : List String := ["风景名胜区管理机构"]
def check_32153ea0e1b6_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_32153ea0e1b6_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "风景名胜区管理机构应当会同风景名胜区所在地人民政府有关部门" then "已记载履行" else "缺履行记录")
  else none
theorem rule_32153ea0e1b6_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_32153ea0e1b6_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_32153ea0e1b6_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_32153ea0e1b6_20]
example : check_32153ea0e1b6_20 "风景名胜区管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_32153ea0e1b6_20 "风景名胜区管理机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_32153ea0e1b6_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_32153ea0e1b6_20 "风景名胜区管理机构" true true true (fun _ => true) = none := by decide
example : check_32153ea0e1b6_20 "风景名胜区管理机构" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
