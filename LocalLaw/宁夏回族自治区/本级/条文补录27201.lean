import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_76a53ed93c63_27 : List String := ["县级以上人民政府及其有关部门"]
def check_76a53ed93c63_27 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_76a53ed93c63_27 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_76a53ed93c63_27 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_76a53ed93c63_27 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_76a53ed93c63_27 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_76a53ed93c63_27]
example : check_76a53ed93c63_27 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_76a53ed93c63_27 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_76a53ed93c63_27 "未列入" true true false (fun _ => true) = none := by decide
example : check_76a53ed93c63_27 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_76a53ed93c63_27 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十条（节选）　各级人民政府及有关部门应当统筹发展和安全
明示义务主体与共同条件
-/
def subjects_c19e42ea53c4_50 : List String := ["各级人民政府及有关部门"]
def check_c19e42ea53c4_50 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c19e42ea53c4_50 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及有关部门应当统筹发展和安全" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c19e42ea53c4_50 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c19e42ea53c4_50 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c19e42ea53c4_50 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c19e42ea53c4_50]
example : check_c19e42ea53c4_50 "各级人民政府及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c19e42ea53c4_50 "各级人民政府及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c19e42ea53c4_50 "未列入" true true false (fun _ => true) = none := by decide
example : check_c19e42ea53c4_50 "各级人民政府及有关部门" true true true (fun _ => true) = none := by decide
example : check_c19e42ea53c4_50 "各级人民政府及有关部门" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_5c38f80eb4a8_16 : List String := ["县级以上人民政府及其有关部门"]
def check_5c38f80eb4a8_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5c38f80eb4a8_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5c38f80eb4a8_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5c38f80eb4a8_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5c38f80eb4a8_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5c38f80eb4a8_16]
example : check_5c38f80eb4a8_16 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5c38f80eb4a8_16 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5c38f80eb4a8_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_5c38f80eb4a8_16 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_5c38f80eb4a8_16 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十一条（节选）　公共体育场地设施、经营性体育场地设施的管理者或者经营者应当
明示义务主体与共同条件
-/
def subjects_d998ad322815_51 : List String := ["公共体育场地设施、经营性体育场地设施的管理者或者经营者"]
def check_d998ad322815_51 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d998ad322815_51 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "公共体育场地设施、经营性体育场地设施的管理者或者经营者应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d998ad322815_51 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d998ad322815_51 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d998ad322815_51 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d998ad322815_51]
example : check_d998ad322815_51 "公共体育场地设施、经营性体育场地设施的管理者或者经营者" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d998ad322815_51 "公共体育场地设施、经营性体育场地设施的管理者或者经营者" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d998ad322815_51 "未列入" true true false (fun _ => true) = none := by decide
example : check_d998ad322815_51 "公共体育场地设施、经营性体育场地设施的管理者或者经营者" true true true (fun _ => true) = none := by decide
example : check_d998ad322815_51 "公共体育场地设施、经营性体育场地设施的管理者或者经营者" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十二条（节选）　人力资源和社会保障行政主管部门应当
明示义务主体与共同条件
-/
def subjects_5f8ced0e476d_32 : List String := ["人力资源和社会保障行政主管部门"]
def check_5f8ced0e476d_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5f8ced0e476d_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "人力资源和社会保障行政主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5f8ced0e476d_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5f8ced0e476d_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5f8ced0e476d_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5f8ced0e476d_32]
example : check_5f8ced0e476d_32 "人力资源和社会保障行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5f8ced0e476d_32 "人力资源和社会保障行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5f8ced0e476d_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_5f8ced0e476d_32 "人力资源和社会保障行政主管部门" true true true (fun _ => true) = none := by decide
example : check_5f8ced0e476d_32 "人力资源和社会保障行政主管部门" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_a517d136b85e_41 : List String := ["县级以上人民政府及其有关部门"]
def check_a517d136b85e_41 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a517d136b85e_41 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a517d136b85e_41 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a517d136b85e_41 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a517d136b85e_41 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a517d136b85e_41]
example : check_a517d136b85e_41 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a517d136b85e_41 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a517d136b85e_41 "未列入" true true false (fun _ => true) = none := by decide
example : check_a517d136b85e_41 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_a517d136b85e_41 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十三条（节选）　自治区人民政府和枸杞产区设区的市、县（市、区）人民政府应当
明示义务主体与共同条件
-/
def subjects_acb9fa39af93_13 : List String := ["自治区人民政府和枸杞产区设区的市、县（市、区）人民政府"]
def check_acb9fa39af93_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_acb9fa39af93_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_acb9fa39af93_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_acb9fa39af93_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_acb9fa39af93_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_acb9fa39af93_13]
example : check_acb9fa39af93_13 "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_acb9fa39af93_13 "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_acb9fa39af93_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_acb9fa39af93_13 "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府" true true true (fun _ => true) = none := by decide
example : check_acb9fa39af93_13 "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十五条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_acb9fa39af93_45 : List String := ["单位", "个人"]
def check_acb9fa39af93_45 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_acb9fa39af93_45 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_acb9fa39af93_45 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_acb9fa39af93_45 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_acb9fa39af93_45 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_acb9fa39af93_45]
example : check_acb9fa39af93_45 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_acb9fa39af93_45 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_acb9fa39af93_45 "未列入" true true false (fun _ => true) = none := by decide
example : check_acb9fa39af93_45 "单位" true true true (fun _ => true) = none := by decide
example : check_acb9fa39af93_45 "单位" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第五条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_26f009961dfc_5 : List String := ["各级人民政府"]
def check_26f009961dfc_5 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_26f009961dfc_5 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_26f009961dfc_5 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_26f009961dfc_5 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_26f009961dfc_5 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_26f009961dfc_5]
example : check_26f009961dfc_5 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_26f009961dfc_5 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_26f009961dfc_5 "未列入" true true false (fun _ => true) = none := by decide
example : check_26f009961dfc_5 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_26f009961dfc_5 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第九条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_26f009961dfc_9 : List String := ["单位", "个人"]
def check_26f009961dfc_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_26f009961dfc_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_26f009961dfc_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_26f009961dfc_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_26f009961dfc_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_26f009961dfc_9]
example : check_26f009961dfc_9 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_26f009961dfc_9 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_26f009961dfc_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_26f009961dfc_9 "单位" true true true (fun _ => true) = none := by decide
example : check_26f009961dfc_9 "单位" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十三条（节选）　县级以上人民政府应急管理部门应当
明示义务主体与共同条件
-/
def subjects_26f009961dfc_13 : List String := ["县级以上人民政府应急管理部门"]
def check_26f009961dfc_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_26f009961dfc_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府应急管理部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_26f009961dfc_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_26f009961dfc_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_26f009961dfc_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_26f009961dfc_13]
example : check_26f009961dfc_13 "县级以上人民政府应急管理部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_26f009961dfc_13 "县级以上人民政府应急管理部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_26f009961dfc_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_26f009961dfc_13 "县级以上人民政府应急管理部门" true true true (fun _ => true) = none := by decide
example : check_26f009961dfc_13 "县级以上人民政府应急管理部门" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_7927c0488fde_27 : List String := ["乡镇人民政府", "街道办事处"]
def check_7927c0488fde_27 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7927c0488fde_27 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7927c0488fde_27 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7927c0488fde_27 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7927c0488fde_27 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7927c0488fde_27]
example : check_7927c0488fde_27 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7927c0488fde_27 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7927c0488fde_27 "未列入" true true false (fun _ => true) = none := by decide
example : check_7927c0488fde_27 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_7927c0488fde_27 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十八条（节选）　任何单位或者个人不得
行为限制对象与共同例外
-/
def subjects_9eda0f7342eb_18 : List String := ["单位", "个人"]
def check_9eda0f7342eb_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9eda0f7342eb_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位或者个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_9eda0f7342eb_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9eda0f7342eb_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9eda0f7342eb_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9eda0f7342eb_18]
example : check_9eda0f7342eb_18 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_9eda0f7342eb_18 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_9eda0f7342eb_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_9eda0f7342eb_18 "单位" true true true (fun _ => true) = none := by decide
example : check_9eda0f7342eb_18 "单位" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十一条（节选）　二级以上旅客运输站（场）经营者应当
明示义务主体与共同条件
-/
def subjects_3e211e1dfab8_31 : List String := ["二级以上旅客运输站（场）经营者"]
def check_3e211e1dfab8_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3e211e1dfab8_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "二级以上旅客运输站（场）经营者应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3e211e1dfab8_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3e211e1dfab8_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3e211e1dfab8_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3e211e1dfab8_31]
example : check_3e211e1dfab8_31 "二级以上旅客运输站（场）经营者" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3e211e1dfab8_31 "二级以上旅客运输站（场）经营者" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3e211e1dfab8_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_3e211e1dfab8_31 "二级以上旅客运输站（场）经营者" true true true (fun _ => true) = none := by decide
example : check_3e211e1dfab8_31 "二级以上旅客运输站（场）经营者" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十九条（节选）　县级以上人民政府林业草原、农业农村等部门应当
明示义务主体与共同条件
-/
def subjects_e821804081ee_19 : List String := ["县级以上人民政府林业草原、农业农村等部门"]
def check_e821804081ee_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e821804081ee_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府林业草原、农业农村等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e821804081ee_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e821804081ee_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e821804081ee_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e821804081ee_19]
example : check_e821804081ee_19 "县级以上人民政府林业草原、农业农村等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e821804081ee_19 "县级以上人民政府林业草原、农业农村等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e821804081ee_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_e821804081ee_19 "县级以上人民政府林业草原、农业农村等部门" true true true (fun _ => true) = none := by decide
example : check_e821804081ee_19 "县级以上人民政府林业草原、农业农村等部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
