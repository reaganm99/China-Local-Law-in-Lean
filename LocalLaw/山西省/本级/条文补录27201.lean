import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第三十三条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_49e682f66b74_33 : List String := ["各级人民政府"]
def check_49e682f66b74_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_49e682f66b74_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_49e682f66b74_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_49e682f66b74_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_49e682f66b74_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_49e682f66b74_33]
example : check_49e682f66b74_33 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_49e682f66b74_33 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_49e682f66b74_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_49e682f66b74_33 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_49e682f66b74_33 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第二条（节选）　常委会组成人员应当高举中国特色社会主义伟大旗帜
明示义务主体与共同条件
-/
def subjects_a752b9a72230_2 : List String := ["常委会组成人员"]
def check_a752b9a72230_2 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a752b9a72230_2 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "常委会组成人员应当高举中国特色社会主义伟大旗帜" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a752b9a72230_2 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a752b9a72230_2 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a752b9a72230_2 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a752b9a72230_2]
example : check_a752b9a72230_2 "常委会组成人员" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a752b9a72230_2 "常委会组成人员" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a752b9a72230_2 "未列入" true true false (fun _ => true) = none := by decide
example : check_a752b9a72230_2 "常委会组成人员" true true true (fun _ => true) = none := by decide
example : check_a752b9a72230_2 "常委会组成人员" false true false (fun _ => true) = none := by decide

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第十二条（节选）　省人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_2a89dd8dc4c4_12 : List String := ["省人民政府及其有关部门"]
def check_2a89dd8dc4c4_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2a89dd8dc4c4_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2a89dd8dc4c4_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2a89dd8dc4c4_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2a89dd8dc4c4_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2a89dd8dc4c4_12]
example : check_2a89dd8dc4c4_12 "省人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2a89dd8dc4c4_12 "省人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2a89dd8dc4c4_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_2a89dd8dc4c4_12 "省人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_2a89dd8dc4c4_12 "省人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十四条（节选）　有关部门应当
明示义务主体与共同条件
-/
def subjects_d5ea0dcba52e_34 : List String := ["有关部门"]
def check_d5ea0dcba52e_34 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d5ea0dcba52e_34 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d5ea0dcba52e_34 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d5ea0dcba52e_34 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d5ea0dcba52e_34 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d5ea0dcba52e_34]
example : check_d5ea0dcba52e_34 "有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d5ea0dcba52e_34 "有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d5ea0dcba52e_34 "未列入" true true false (fun _ => true) = none := by decide
example : check_d5ea0dcba52e_34 "有关部门" true true true (fun _ => true) = none := by decide
example : check_d5ea0dcba52e_34 "有关部门" false true false (fun _ => true) = none := by decide

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第十三条（节选）　县级以上机关事务管理部门应当
明示义务主体与共同条件
-/
def subjects_4f43aa8b1966_13 : List String := ["县级以上机关事务管理部门"]
def check_4f43aa8b1966_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4f43aa8b1966_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上机关事务管理部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4f43aa8b1966_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4f43aa8b1966_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4f43aa8b1966_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4f43aa8b1966_13]
example : check_4f43aa8b1966_13 "县级以上机关事务管理部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4f43aa8b1966_13 "县级以上机关事务管理部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4f43aa8b1966_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_4f43aa8b1966_13 "县级以上机关事务管理部门" true true true (fun _ => true) = none := by decide
example : check_4f43aa8b1966_13 "县级以上机关事务管理部门" false true false (fun _ => true) = none := by decide

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第十一条（节选）　机关、团体、企业事业单位和其他组织应当
明示义务主体与共同条件
-/
def subjects_41982529919a_11 : List String := ["机关、团体、企业事业单位和其他组织"]
def check_41982529919a_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_41982529919a_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "机关、团体、企业事业单位和其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_41982529919a_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_41982529919a_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_41982529919a_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_41982529919a_11]
example : check_41982529919a_11 "机关、团体、企业事业单位和其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_41982529919a_11 "机关、团体、企业事业单位和其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_41982529919a_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_41982529919a_11 "机关、团体、企业事业单位和其他组织" true true true (fun _ => true) = none := by decide
example : check_41982529919a_11 "机关、团体、企业事业单位和其他组织" false true false (fun _ => true) = none := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十六条（节选）　有关部门和单位应当
明示义务主体与共同条件
-/
def subjects_6a9c7b1d79ed_26 : List String := ["有关部门和单位"]
def check_6a9c7b1d79ed_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6a9c7b1d79ed_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "有关部门和单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6a9c7b1d79ed_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6a9c7b1d79ed_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6a9c7b1d79ed_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6a9c7b1d79ed_26]
example : check_6a9c7b1d79ed_26 "有关部门和单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6a9c7b1d79ed_26 "有关部门和单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6a9c7b1d79ed_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_6a9c7b1d79ed_26 "有关部门和单位" true true true (fun _ => true) = none := by decide
example : check_6a9c7b1d79ed_26 "有关部门和单位" false true false (fun _ => true) = none := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二十二条（节选）　货运和邮政、快递等物流运营单位应当
明示义务主体与共同条件
-/
def subjects_71629d58bdc4_22 : List String := ["货运和邮政、快递等物流运营单位"]
def check_71629d58bdc4_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_71629d58bdc4_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "货运和邮政、快递等物流运营单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_71629d58bdc4_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_71629d58bdc4_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_71629d58bdc4_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_71629d58bdc4_22]
example : check_71629d58bdc4_22 "货运和邮政、快递等物流运营单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_71629d58bdc4_22 "货运和邮政、快递等物流运营单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_71629d58bdc4_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_71629d58bdc4_22 "货运和邮政、快递等物流运营单位" true true true (fun _ => true) = none := by decide
example : check_71629d58bdc4_22 "货运和邮政、快递等物流运营单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
