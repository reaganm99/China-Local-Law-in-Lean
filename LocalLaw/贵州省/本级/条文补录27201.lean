import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第五十一条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_3d4c7a530326_51 : List String := ["各级人民政府"]
def check_3d4c7a530326_51 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3d4c7a530326_51 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3d4c7a530326_51 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3d4c7a530326_51 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3d4c7a530326_51 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3d4c7a530326_51]
example : check_3d4c7a530326_51 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3d4c7a530326_51 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3d4c7a530326_51 "未列入" true true false (fun _ => true) = none := by decide
example : check_3d4c7a530326_51 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_3d4c7a530326_51 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第五十九条（节选）　各级人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_dfdc5c01499e_59 : List String := ["各级人民政府及其有关部门"]
def check_dfdc5c01499e_59 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dfdc5c01499e_59 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_dfdc5c01499e_59 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dfdc5c01499e_59 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dfdc5c01499e_59 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dfdc5c01499e_59]
example : check_dfdc5c01499e_59 "各级人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_dfdc5c01499e_59 "各级人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_dfdc5c01499e_59 "未列入" true true false (fun _ => true) = none := by decide
example : check_dfdc5c01499e_59 "各级人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_dfdc5c01499e_59 "各级人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第五条（节选）　村民委员会、居民委员会应当
明示义务主体与共同条件
-/
def subjects_77cfc6987009_5 : List String := ["村民委员会", "居民委员会"]
def check_77cfc6987009_5 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_77cfc6987009_5 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、居民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_77cfc6987009_5 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_77cfc6987009_5 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_77cfc6987009_5 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_77cfc6987009_5]
example : check_77cfc6987009_5 "村民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_77cfc6987009_5 "居民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_77cfc6987009_5 "未列入" true true false (fun _ => true) = none := by decide
example : check_77cfc6987009_5 "村民委员会" true true true (fun _ => true) = none := by decide
example : check_77cfc6987009_5 "村民委员会" false true false (fun _ => true) = none := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_77cfc6987009_17 : List String := ["乡镇人民政府", "街道办事处"]
def check_77cfc6987009_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_77cfc6987009_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_77cfc6987009_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_77cfc6987009_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_77cfc6987009_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_77cfc6987009_17]
example : check_77cfc6987009_17 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_77cfc6987009_17 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_77cfc6987009_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_77cfc6987009_17 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_77cfc6987009_17 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三十四条（节选）　任何组织和个人不得
行为限制对象与共同例外
-/
def subjects_8c87335f528a_34 : List String := ["组织", "个人"]
def check_8c87335f528a_34 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8c87335f528a_34 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何组织和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_8c87335f528a_34 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8c87335f528a_34 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8c87335f528a_34 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8c87335f528a_34]
example : check_8c87335f528a_34 "组织" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_8c87335f528a_34 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_8c87335f528a_34 "未列入" true true false (fun _ => true) = none := by decide
example : check_8c87335f528a_34 "组织" true true true (fun _ => true) = none := by decide
example : check_8c87335f528a_34 "组织" false true false (fun _ => true) = none := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十八条（节选）　各级人民政府及有关单位、村（居）民委员会应当
明示义务主体与共同条件
-/
def subjects_11dd5901e280_28 : List String := ["各级人民政府及有关单位、村（居）民委员会"]
def check_11dd5901e280_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_11dd5901e280_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及有关单位、村（居）民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_11dd5901e280_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_11dd5901e280_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_11dd5901e280_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_11dd5901e280_28]
example : check_11dd5901e280_28 "各级人民政府及有关单位、村（居）民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_11dd5901e280_28 "各级人民政府及有关单位、村（居）民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_11dd5901e280_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_11dd5901e280_28 "各级人民政府及有关单位、村（居）民委员会" true true true (fun _ => true) = none := by decide
example : check_11dd5901e280_28 "各级人民政府及有关单位、村（居）民委员会" false true false (fun _ => true) = none := by decide

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第十三条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_b2061f3dfb25_13 : List String := ["各级人民政府"]
def check_b2061f3dfb25_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b2061f3dfb25_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b2061f3dfb25_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b2061f3dfb25_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b2061f3dfb25_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b2061f3dfb25_13]
example : check_b2061f3dfb25_13 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b2061f3dfb25_13 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b2061f3dfb25_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_b2061f3dfb25_13 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_b2061f3dfb25_13 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十四条（节选）　发展改革、商务、外事、市场监督管理、税务、海关、金融管理、外汇管理等部门应当
明示义务主体与共同条件
-/
def subjects_8717252db81a_44 : List String := ["发展改革、商务、外事、市场监督管理、税务、海关、金融管理、外汇管理等部门"]
def check_8717252db81a_44 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8717252db81a_44 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "发展改革、商务、外事、市场监督管理、税务、海关、金融管理、外汇管理等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8717252db81a_44 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8717252db81a_44 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8717252db81a_44 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8717252db81a_44]
example : check_8717252db81a_44 "发展改革、商务、外事、市场监督管理、税务、海关、金融管理、外汇管理等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8717252db81a_44 "发展改革、商务、外事、市场监督管理、税务、海关、金融管理、外汇管理等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8717252db81a_44 "未列入" true true false (fun _ => true) = none := by decide
example : check_8717252db81a_44 "发展改革、商务、外事、市场监督管理、税务、海关、金融管理、外汇管理等部门" true true true (fun _ => true) = none := by decide
example : check_8717252db81a_44 "发展改革、商务、外事、市场监督管理、税务、海关、金融管理、外汇管理等部门" false true false (fun _ => true) = none := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_662daf1c56b6_18 : List String := ["乡镇人民政府", "街道办事处"]
def check_662daf1c56b6_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_662daf1c56b6_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_662daf1c56b6_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_662daf1c56b6_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_662daf1c56b6_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_662daf1c56b6_18]
example : check_662daf1c56b6_18 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_662daf1c56b6_18 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_662daf1c56b6_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_662daf1c56b6_18 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_662daf1c56b6_18 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第十二条（节选）　城市街道办事处、乡镇人民政府负责
明示办理主体与职责范围
-/
def subjects_e776f1680922_12 : List String := ["城市街道办事处", "乡镇人民政府"]
def check_e776f1680922_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e776f1680922_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "城市街道办事处、乡镇人民政府负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_e776f1680922_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e776f1680922_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e776f1680922_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e776f1680922_12]
example : check_e776f1680922_12 "城市街道办事处" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_e776f1680922_12 "乡镇人民政府" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_e776f1680922_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_e776f1680922_12 "城市街道办事处" true true true (fun _ => true) = none := by decide
example : check_e776f1680922_12 "城市街道办事处" false true false (fun _ => true) = none := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第十四条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_e776f1680922_14 : List String := ["未成年人的父母或者其他监护人"]
def check_e776f1680922_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e776f1680922_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e776f1680922_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e776f1680922_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e776f1680922_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e776f1680922_14]
example : check_e776f1680922_14 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e776f1680922_14 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e776f1680922_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_e776f1680922_14 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_e776f1680922_14 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
