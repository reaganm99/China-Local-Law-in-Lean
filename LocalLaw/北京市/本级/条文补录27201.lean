import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十八条（节选）　机关、单位应当
明示义务主体与共同条件
-/
def subjects_b82d056c48b1_18 : List String := ["机关", "单位"]
def check_b82d056c48b1_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b82d056c48b1_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "机关、单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b82d056c48b1_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b82d056c48b1_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b82d056c48b1_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b82d056c48b1_18]
example : check_b82d056c48b1_18 "机关" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b82d056c48b1_18 "单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b82d056c48b1_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_b82d056c48b1_18 "机关" true true true (fun _ => true) = none := by decide
example : check_b82d056c48b1_18 "机关" false true false (fun _ => true) = none := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十三条（节选）　机关、单位应当
明示义务主体与共同条件
-/
def subjects_b82d056c48b1_23 : List String := ["机关", "单位"]
def check_b82d056c48b1_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b82d056c48b1_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "机关、单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b82d056c48b1_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b82d056c48b1_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b82d056c48b1_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b82d056c48b1_23]
example : check_b82d056c48b1_23 "机关" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b82d056c48b1_23 "单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b82d056c48b1_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_b82d056c48b1_23 "机关" true true true (fun _ => true) = none := by decide
example : check_b82d056c48b1_23 "机关" false true false (fun _ => true) = none := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第二十八条（节选）　各相关单位、物业服务人和个人应当服从政府统一指挥
明示义务主体与共同条件
-/
def subjects_e7a45bffd17e_28 : List String := ["各相关单位、物业服务人和个人"]
def check_e7a45bffd17e_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e7a45bffd17e_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各相关单位、物业服务人和个人应当服从政府统一指挥" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e7a45bffd17e_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e7a45bffd17e_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e7a45bffd17e_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e7a45bffd17e_28]
example : check_e7a45bffd17e_28 "各相关单位、物业服务人和个人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e7a45bffd17e_28 "各相关单位、物业服务人和个人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e7a45bffd17e_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_e7a45bffd17e_28 "各相关单位、物业服务人和个人" true true true (fun _ => true) = none := by decide
example : check_e7a45bffd17e_28 "各相关单位、物业服务人和个人" false true false (fun _ => true) = none := by decide

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第三条（节选）　村民委员会、居民委员会应当
明示义务主体与共同条件
-/
def subjects_d211d8a36e15_3 : List String := ["村民委员会", "居民委员会"]
def check_d211d8a36e15_3 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d211d8a36e15_3 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、居民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d211d8a36e15_3 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d211d8a36e15_3 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d211d8a36e15_3 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d211d8a36e15_3]
example : check_d211d8a36e15_3 "村民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d211d8a36e15_3 "居民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d211d8a36e15_3 "未列入" true true false (fun _ => true) = none := by decide
example : check_d211d8a36e15_3 "村民委员会" true true true (fun _ => true) = none := by decide
example : check_d211d8a36e15_3 "村民委员会" false true false (fun _ => true) = none := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第七条（节选）　宾馆、酒店、婚庆服务经营等单位应当
明示义务主体与共同条件
-/
def subjects_5f1c931419f0_7 : List String := ["宾馆、酒店、婚庆服务经营等单位"]
def check_5f1c931419f0_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5f1c931419f0_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "宾馆、酒店、婚庆服务经营等单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5f1c931419f0_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5f1c931419f0_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5f1c931419f0_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5f1c931419f0_7]
example : check_5f1c931419f0_7 "宾馆、酒店、婚庆服务经营等单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5f1c931419f0_7 "宾馆、酒店、婚庆服务经营等单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5f1c931419f0_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_5f1c931419f0_7 "宾馆、酒店、婚庆服务经营等单位" true true true (fun _ => true) = none := by decide
example : check_5f1c931419f0_7 "宾馆、酒店、婚庆服务经营等单位" false true false (fun _ => true) = none := by decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十条（节选）　有关部门应当
明示义务主体与共同条件
-/
def subjects_d0d3c410d074_30 : List String := ["有关部门"]
def check_d0d3c410d074_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d0d3c410d074_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d0d3c410d074_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d0d3c410d074_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d0d3c410d074_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d0d3c410d074_30]
example : check_d0d3c410d074_30 "有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d0d3c410d074_30 "有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d0d3c410d074_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_d0d3c410d074_30 "有关部门" true true true (fun _ => true) = none := by decide
example : check_d0d3c410d074_30 "有关部门" false true false (fun _ => true) = none := by decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十一条（节选）　街道办事处、乡镇人民政府应当
明示义务主体与共同条件
-/
def subjects_d0d3c410d074_41 : List String := ["街道办事处", "乡镇人民政府"]
def check_d0d3c410d074_41 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d0d3c410d074_41 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "街道办事处、乡镇人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d0d3c410d074_41 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d0d3c410d074_41 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d0d3c410d074_41 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d0d3c410d074_41]
example : check_d0d3c410d074_41 "街道办事处" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d0d3c410d074_41 "乡镇人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d0d3c410d074_41 "未列入" true true false (fun _ => true) = none := by decide
example : check_d0d3c410d074_41 "街道办事处" true true true (fun _ => true) = none := by decide
example : check_d0d3c410d074_41 "街道办事处" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
