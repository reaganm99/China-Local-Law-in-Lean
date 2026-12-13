import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_b0874dab98fa_43 : List String := ["县级以上人民政府及其有关部门"]
def check_b0874dab98fa_43 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b0874dab98fa_43 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b0874dab98fa_43 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b0874dab98fa_43 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b0874dab98fa_43 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b0874dab98fa_43]
example : check_b0874dab98fa_43 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b0874dab98fa_43 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b0874dab98fa_43 "未列入" true true false (fun _ => true) = none := by decide
example : check_b0874dab98fa_43 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_b0874dab98fa_43 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第十一条（节选）　县级以上人民政府及其有关部门可以
行使选择权的主体范围
-/
def subjects_00325e101a4f_11 : List String := ["县级以上人民政府及其有关部门"]
def check_00325e101a4f_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_00325e101a4f_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门可以" then "已作选择" else "未作选择")
  else none
theorem rule_00325e101a4f_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_00325e101a4f_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_00325e101a4f_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_00325e101a4f_11]
example : check_00325e101a4f_11 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已作选择" := by decide
example : check_00325e101a4f_11 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "未作选择" := by decide
example : check_00325e101a4f_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_00325e101a4f_11 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_00325e101a4f_11 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第十九条（节选）　县级以上人民政府卫生健康主管部门和农业农村、林草等部门应当
明示义务主体与共同条件
-/
def subjects_00325e101a4f_19 : List String := ["县级以上人民政府卫生健康主管部门和农业农村、林草等部门"]
def check_00325e101a4f_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_00325e101a4f_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府卫生健康主管部门和农业农村、林草等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_00325e101a4f_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_00325e101a4f_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_00325e101a4f_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_00325e101a4f_19]
example : check_00325e101a4f_19 "县级以上人民政府卫生健康主管部门和农业农村、林草等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_00325e101a4f_19 "县级以上人民政府卫生健康主管部门和农业农村、林草等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_00325e101a4f_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_00325e101a4f_19 "县级以上人民政府卫生健康主管部门和农业农村、林草等部门" true true true (fun _ => true) = none := by decide
example : check_00325e101a4f_19 "县级以上人民政府卫生健康主管部门和农业农村、林草等部门" false true false (fun _ => true) = none := by decide

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第十九条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_98067b9f4748_19 : List String := ["单位", "个人"]
def check_98067b9f4748_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_98067b9f4748_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_98067b9f4748_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_98067b9f4748_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_98067b9f4748_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_98067b9f4748_19]
example : check_98067b9f4748_19 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_98067b9f4748_19 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_98067b9f4748_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_98067b9f4748_19 "单位" true true true (fun _ => true) = none := by decide
example : check_98067b9f4748_19 "单位" false true false (fun _ => true) = none := by decide

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第十六条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_cb302f924219_16 : List String := ["单位", "个人"]
def check_cb302f924219_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_cb302f924219_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_cb302f924219_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_cb302f924219_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_cb302f924219_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_cb302f924219_16]
example : check_cb302f924219_16 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_cb302f924219_16 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_cb302f924219_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_cb302f924219_16 "单位" true true true (fun _ => true) = none := by decide
example : check_cb302f924219_16 "单位" false true false (fun _ => true) = none := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_355d2b53d59e_33 : List String := ["单位", "个人"]
def check_355d2b53d59e_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_355d2b53d59e_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_355d2b53d59e_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_355d2b53d59e_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_355d2b53d59e_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_355d2b53d59e_33]
example : check_355d2b53d59e_33 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_355d2b53d59e_33 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_355d2b53d59e_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_355d2b53d59e_33 "单位" true true true (fun _ => true) = none := by decide
example : check_355d2b53d59e_33 "单位" false true false (fun _ => true) = none := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第十七条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_dc3f6704bba5_17 : List String := ["未成年人的父母或者其他监护人"]
def check_dc3f6704bba5_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dc3f6704bba5_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_dc3f6704bba5_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dc3f6704bba5_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dc3f6704bba5_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dc3f6704bba5_17]
example : check_dc3f6704bba5_17 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_dc3f6704bba5_17 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_dc3f6704bba5_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_dc3f6704bba5_17 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_dc3f6704bba5_17 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十六条（节选）　物流、邮政、快递、仓储等单位应当
明示义务主体与共同条件
-/
def subjects_dc3f6704bba5_26 : List String := ["物流、邮政、快递、仓储等单位"]
def check_dc3f6704bba5_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dc3f6704bba5_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "物流、邮政、快递、仓储等单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_dc3f6704bba5_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dc3f6704bba5_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dc3f6704bba5_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dc3f6704bba5_26]
example : check_dc3f6704bba5_26 "物流、邮政、快递、仓储等单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_dc3f6704bba5_26 "物流、邮政、快递、仓储等单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_dc3f6704bba5_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_dc3f6704bba5_26 "物流、邮政、快递、仓储等单位" true true true (fun _ => true) = none := by decide
example : check_dc3f6704bba5_26 "物流、邮政、快递、仓储等单位" false true false (fun _ => true) = none := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十八条（节选）　乡（镇）人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_dc3f6704bba5_28 : List String := ["乡（镇）人民政府、街道办事处"]
def check_dc3f6704bba5_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dc3f6704bba5_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡（镇）人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_dc3f6704bba5_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dc3f6704bba5_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dc3f6704bba5_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dc3f6704bba5_28]
example : check_dc3f6704bba5_28 "乡（镇）人民政府、街道办事处" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_dc3f6704bba5_28 "乡（镇）人民政府、街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_dc3f6704bba5_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_dc3f6704bba5_28 "乡（镇）人民政府、街道办事处" true true true (fun _ => true) = none := by decide
example : check_dc3f6704bba5_28 "乡（镇）人民政府、街道办事处" false true false (fun _ => true) = none := by decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十九条（节选）　各部门、各单位应当
明示义务主体与共同条件
-/
def subjects_90d2ae39de53_19 : List String := ["各部门、各单位"]
def check_90d2ae39de53_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_90d2ae39de53_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各部门、各单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_90d2ae39de53_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_90d2ae39de53_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_90d2ae39de53_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_90d2ae39de53_19]
example : check_90d2ae39de53_19 "各部门、各单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_90d2ae39de53_19 "各部门、各单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_90d2ae39de53_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_90d2ae39de53_19 "各部门、各单位" true true true (fun _ => true) = none := by decide
example : check_90d2ae39de53_19 "各部门、各单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
