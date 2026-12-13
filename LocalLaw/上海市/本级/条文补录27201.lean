import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十条（节选）　进口冷链食品的储运、加工、销售企业应当
明示义务主体与共同条件
-/
def subjects_ebc060a6c84f_50 : List String := ["进口冷链食品的储运、加工、销售企业"]
def check_ebc060a6c84f_50 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ebc060a6c84f_50 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "进口冷链食品的储运、加工、销售企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ebc060a6c84f_50 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ebc060a6c84f_50 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ebc060a6c84f_50 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ebc060a6c84f_50]
example : check_ebc060a6c84f_50 "进口冷链食品的储运、加工、销售企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ebc060a6c84f_50 "进口冷链食品的储运、加工、销售企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ebc060a6c84f_50 "未列入" true true false (fun _ => true) = none := by decide
example : check_ebc060a6c84f_50 "进口冷链食品的储运、加工、销售企业" true true true (fun _ => true) = none := by decide
example : check_ebc060a6c84f_50 "进口冷链食品的储运、加工、销售企业" false true false (fun _ => true) = none := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第三十六条（节选）　市或者区绿化管理部门应当
明示义务主体与共同条件
-/
def subjects_56ed3d6c96c9_36 : List String := ["市或者区绿化管理部门"]
def check_56ed3d6c96c9_36 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_56ed3d6c96c9_36 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市或者区绿化管理部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_56ed3d6c96c9_36 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_56ed3d6c96c9_36 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_56ed3d6c96c9_36 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_56ed3d6c96c9_36]
example : check_56ed3d6c96c9_36 "市或者区绿化管理部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_56ed3d6c96c9_36 "市或者区绿化管理部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_56ed3d6c96c9_36 "未列入" true true false (fun _ => true) = none := by decide
example : check_56ed3d6c96c9_36 "市或者区绿化管理部门" true true true (fun _ => true) = none := by decide
example : check_56ed3d6c96c9_36 "市或者区绿化管理部门" false true false (fun _ => true) = none := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第二十二条（节选）　轨道交通企业应当采取以下管理措施
明示义务主体与共同条件
-/
def subjects_a0188ff8101d_22 : List String := ["轨道交通企业"]
def check_a0188ff8101d_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a0188ff8101d_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "轨道交通企业应当采取以下管理措施" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a0188ff8101d_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a0188ff8101d_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a0188ff8101d_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a0188ff8101d_22]
example : check_a0188ff8101d_22 "轨道交通企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a0188ff8101d_22 "轨道交通企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a0188ff8101d_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_a0188ff8101d_22 "轨道交通企业" true true true (fun _ => true) = none := by decide
example : check_a0188ff8101d_22 "轨道交通企业" false true false (fun _ => true) = none := by decide

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第九条（节选）　中国（上海）自由贸易试验区管理机构和中国（上海）自由贸易试验区临港新片区管理机构负责各自区域内的开发建设、改革发展和制度创新等任务，依法履行相关管理职责
明示办理主体与职责范围
-/
def subjects_61edc11408c6_9 : List String := ["中国（上海）自由贸易试验区管理机构和中国（上海）自由贸易试验区临港新片区管理机构"]
def check_61edc11408c6_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_61edc11408c6_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "中国（上海）自由贸易试验区管理机构和中国（上海）自由贸易试验区临港新片区管理机构负责各自区域内的开发建设、改革发展和制度创新等任务，依法履行相关管理职责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_61edc11408c6_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_61edc11408c6_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_61edc11408c6_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_61edc11408c6_9]
example : check_61edc11408c6_9 "中国（上海）自由贸易试验区管理机构和中国（上海）自由贸易试验区临港新片区管理机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_61edc11408c6_9 "中国（上海）自由贸易试验区管理机构和中国（上海）自由贸易试验区临港新片区管理机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_61edc11408c6_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_61edc11408c6_9 "中国（上海）自由贸易试验区管理机构和中国（上海）自由贸易试验区临港新片区管理机构" true true true (fun _ => true) = none := by decide
example : check_61edc11408c6_9 "中国（上海）自由贸易试验区管理机构和中国（上海）自由贸易试验区临港新片区管理机构" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
