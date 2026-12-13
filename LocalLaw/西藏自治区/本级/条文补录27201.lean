import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第九条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_9996afb87eda_9 : List String := ["各级人民政府和有关部门"]
def check_9996afb87eda_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9996afb87eda_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_9996afb87eda_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9996afb87eda_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9996afb87eda_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9996afb87eda_9]
example : check_9996afb87eda_9 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_9996afb87eda_9 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_9996afb87eda_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_9996afb87eda_9 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_9996afb87eda_9 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第五十二条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_1c5e40ec8ca9_52 : List String := ["单位", "个人"]
def check_1c5e40ec8ca9_52 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1c5e40ec8ca9_52 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_1c5e40ec8ca9_52 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1c5e40ec8ca9_52 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1c5e40ec8ca9_52 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1c5e40ec8ca9_52]
example : check_1c5e40ec8ca9_52 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_1c5e40ec8ca9_52 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_1c5e40ec8ca9_52 "未列入" true true false (fun _ => true) = none := by decide
example : check_1c5e40ec8ca9_52 "单位" true true true (fun _ => true) = none := by decide
example : check_1c5e40ec8ca9_52 "单位" false true false (fun _ => true) = none := by decide

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二十九条（节选）　卫生健康、农业农村、林业和草原、海关等部门应当
明示义务主体与共同条件
-/
def subjects_ea614c42eb4b_29 : List String := ["卫生健康、农业农村、林业和草原、海关等部门"]
def check_ea614c42eb4b_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ea614c42eb4b_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "卫生健康、农业农村、林业和草原、海关等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ea614c42eb4b_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ea614c42eb4b_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ea614c42eb4b_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ea614c42eb4b_29]
example : check_ea614c42eb4b_29 "卫生健康、农业农村、林业和草原、海关等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ea614c42eb4b_29 "卫生健康、农业农村、林业和草原、海关等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ea614c42eb4b_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_ea614c42eb4b_29 "卫生健康、农业农村、林业和草原、海关等部门" true true true (fun _ => true) = none := by decide
example : check_ea614c42eb4b_29 "卫生健康、农业农村、林业和草原、海关等部门" false true false (fun _ => true) = none := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第四十一条（节选）　药品上市许可持有人、药品生产企业应当
明示义务主体与共同条件
-/
def subjects_bcd8c72adc58_41 : List String := ["药品上市许可持有人、药品生产企业"]
def check_bcd8c72adc58_41 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_bcd8c72adc58_41 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "药品上市许可持有人、药品生产企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_bcd8c72adc58_41 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_bcd8c72adc58_41 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_bcd8c72adc58_41 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_bcd8c72adc58_41]
example : check_bcd8c72adc58_41 "药品上市许可持有人、药品生产企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_bcd8c72adc58_41 "药品上市许可持有人、药品生产企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_bcd8c72adc58_41 "未列入" true true false (fun _ => true) = none := by decide
example : check_bcd8c72adc58_41 "药品上市许可持有人、药品生产企业" true true true (fun _ => true) = none := by decide
example : check_bcd8c72adc58_41 "药品上市许可持有人、药品生产企业" false true false (fun _ => true) = none := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十一条（节选）　邮政企业及其从业人员不得
行为限制对象与共同例外
-/
def subjects_0d2d1d5d9e34_31 : List String := ["邮政企业及其从业人员"]
def check_0d2d1d5d9e34_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0d2d1d5d9e34_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "邮政企业及其从业人员不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_0d2d1d5d9e34_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0d2d1d5d9e34_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0d2d1d5d9e34_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0d2d1d5d9e34_31]
example : check_0d2d1d5d9e34_31 "邮政企业及其从业人员" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_0d2d1d5d9e34_31 "邮政企业及其从业人员" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_0d2d1d5d9e34_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_0d2d1d5d9e34_31 "邮政企业及其从业人员" true true true (fun _ => true) = none := by decide
example : check_0d2d1d5d9e34_31 "邮政企业及其从业人员" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
