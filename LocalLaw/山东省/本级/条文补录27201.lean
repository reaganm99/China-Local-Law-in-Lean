import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_6c39065599ce_63 : List String := ["县级以上人民政府及其有关部门"]
def check_6c39065599ce_63 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6c39065599ce_63 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6c39065599ce_63 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6c39065599ce_63 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6c39065599ce_63 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6c39065599ce_63]
example : check_6c39065599ce_63 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6c39065599ce_63 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6c39065599ce_63 "未列入" true true false (fun _ => true) = none := by decide
example : check_6c39065599ce_63 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_6c39065599ce_63 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_25adf47f94ad_13 : List String := ["乡镇人民政府", "街道办事处"]
def check_25adf47f94ad_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_25adf47f94ad_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_25adf47f94ad_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_25adf47f94ad_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_25adf47f94ad_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_25adf47f94ad_13]
example : check_25adf47f94ad_13 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_25adf47f94ad_13 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_25adf47f94ad_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_25adf47f94ad_13 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_25adf47f94ad_13 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二十四条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_25adf47f94ad_24 : List String := ["单位", "个人"]
def check_25adf47f94ad_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_25adf47f94ad_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_25adf47f94ad_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_25adf47f94ad_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_25adf47f94ad_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_25adf47f94ad_24]
example : check_25adf47f94ad_24 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_25adf47f94ad_24 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_25adf47f94ad_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_25adf47f94ad_24 "单位" true true true (fun _ => true) = none := by decide
example : check_25adf47f94ad_24 "单位" false true false (fun _ => true) = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十七条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_25adf47f94ad_37 : List String := ["单位", "个人"]
def check_25adf47f94ad_37 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_25adf47f94ad_37 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_25adf47f94ad_37 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_25adf47f94ad_37 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_25adf47f94ad_37 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_25adf47f94ad_37]
example : check_25adf47f94ad_37 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_25adf47f94ad_37 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_25adf47f94ad_37 "未列入" true true false (fun _ => true) = none := by decide
example : check_25adf47f94ad_37 "单位" true true true (fun _ => true) = none := by decide
example : check_25adf47f94ad_37 "单位" false true false (fun _ => true) = none := by decide

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十五条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_ea48909bb21a_15 : List String := ["单位", "个人"]
def check_ea48909bb21a_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ea48909bb21a_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_ea48909bb21a_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ea48909bb21a_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ea48909bb21a_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ea48909bb21a_15]
example : check_ea48909bb21a_15 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_ea48909bb21a_15 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_ea48909bb21a_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_ea48909bb21a_15 "单位" true true true (fun _ => true) = none := by decide
example : check_ea48909bb21a_15 "单位" false true false (fun _ => true) = none := by decide

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门、邮政管理机构应当
明示义务主体与共同条件
-/
def subjects_95a1acd2776b_36 : List String := ["县级以上人民政府及其有关部门、邮政管理机构"]
def check_95a1acd2776b_36 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_95a1acd2776b_36 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门、邮政管理机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_95a1acd2776b_36 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_95a1acd2776b_36 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_95a1acd2776b_36 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_95a1acd2776b_36]
example : check_95a1acd2776b_36 "县级以上人民政府及其有关部门、邮政管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_95a1acd2776b_36 "县级以上人民政府及其有关部门、邮政管理机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_95a1acd2776b_36 "未列入" true true false (fun _ => true) = none := by decide
example : check_95a1acd2776b_36 "县级以上人民政府及其有关部门、邮政管理机构" true true true (fun _ => true) = none := by decide
example : check_95a1acd2776b_36 "县级以上人民政府及其有关部门、邮政管理机构" false true false (fun _ => true) = none := by decide

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第十条（节选）　各行业、各单位应当
明示义务主体与共同条件
-/
def subjects_4a81bc7ce7e2_10 : List String := ["各行业、各单位"]
def check_4a81bc7ce7e2_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4a81bc7ce7e2_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各行业、各单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4a81bc7ce7e2_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4a81bc7ce7e2_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4a81bc7ce7e2_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4a81bc7ce7e2_10]
example : check_4a81bc7ce7e2_10 "各行业、各单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4a81bc7ce7e2_10 "各行业、各单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4a81bc7ce7e2_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_4a81bc7ce7e2_10 "各行业、各单位" true true true (fun _ => true) = none := by decide
example : check_4a81bc7ce7e2_10 "各行业、各单位" false true false (fun _ => true) = none := by decide

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第二十六条（节选）　省和有条件的设区的市人民政府应当
明示义务主体与共同条件
-/
def subjects_4b91f803c4ce_26 : List String := ["省和有条件的设区的市人民政府"]
def check_4b91f803c4ce_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4b91f803c4ce_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省和有条件的设区的市人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4b91f803c4ce_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4b91f803c4ce_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4b91f803c4ce_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4b91f803c4ce_26]
example : check_4b91f803c4ce_26 "省和有条件的设区的市人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4b91f803c4ce_26 "省和有条件的设区的市人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4b91f803c4ce_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_4b91f803c4ce_26 "省和有条件的设区的市人民政府" true true true (fun _ => true) = none := by decide
example : check_4b91f803c4ce_26 "省和有条件的设区的市人民政府" false true false (fun _ => true) = none := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第十条（节选）　铁路沿线设区的市、县（市、区）人民政府和铁路运输企业应当
明示义务主体与共同条件
-/
def subjects_643007594580_10 : List String := ["铁路沿线设区的市、县（市、区）人民政府和铁路运输企业"]
def check_643007594580_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_643007594580_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "铁路沿线设区的市、县（市、区）人民政府和铁路运输企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_643007594580_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_643007594580_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_643007594580_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_643007594580_10]
example : check_643007594580_10 "铁路沿线设区的市、县（市、区）人民政府和铁路运输企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_643007594580_10 "铁路沿线设区的市、县（市、区）人民政府和铁路运输企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_643007594580_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_643007594580_10 "铁路沿线设区的市、县（市、区）人民政府和铁路运输企业" true true true (fun _ => true) = none := by decide
example : check_643007594580_10 "铁路沿线设区的市、县（市、区）人民政府和铁路运输企业" false true false (fun _ => true) = none := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_715ec9a2c2e1_13 : List String := ["单位", "个人"]
def check_715ec9a2c2e1_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_715ec9a2c2e1_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_715ec9a2c2e1_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_715ec9a2c2e1_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_715ec9a2c2e1_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_715ec9a2c2e1_13]
example : check_715ec9a2c2e1_13 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_715ec9a2c2e1_13 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_715ec9a2c2e1_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_715ec9a2c2e1_13 "单位" true true true (fun _ => true) = none := by decide
example : check_715ec9a2c2e1_13 "单位" false true false (fun _ => true) = none := by decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第七条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_320154dd1bad_7 : List String := ["各级人民政府"]
def check_320154dd1bad_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_320154dd1bad_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_320154dd1bad_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_320154dd1bad_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_320154dd1bad_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_320154dd1bad_7]
example : check_320154dd1bad_7 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_320154dd1bad_7 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_320154dd1bad_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_320154dd1bad_7 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_320154dd1bad_7 "各级人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
