import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十六条（节选）　交通运输主管部门、海事管理机构可以根据城市市区通航水域周围环境对限制大气污染及环境噪声污染的要求，拟定禁止船舶航行的区域和时段，经设区的市、县（市）人民政府批准后公告实施
行使选择权的主体范围
-/
def subjects_7881c7da7e2e_16 : List String := ["交通运输主管部门", "海事管理机构"]
def check_7881c7da7e2e_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7881c7da7e2e_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "交通运输主管部门、海事管理机构可以根据城市市区通航水域周围环境对限制大气污染及环境噪声污染的要求，拟定禁止船舶航行的区域和时段，经设区的市、县（市）人民政府批准后公告实施" then "已作选择" else "未作选择")
  else none
theorem rule_7881c7da7e2e_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7881c7da7e2e_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7881c7da7e2e_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7881c7da7e2e_16]
example : check_7881c7da7e2e_16 "交通运输主管部门" true true false (fun _ => true) = some "已作选择" := by decide
example : check_7881c7da7e2e_16 "海事管理机构" true true false (fun _ => false) = some "未作选择" := by decide
example : check_7881c7da7e2e_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_7881c7da7e2e_16 "交通运输主管部门" true true true (fun _ => true) = none := by decide
example : check_7881c7da7e2e_16 "交通运输主管部门" false true false (fun _ => true) = none := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第三十二条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_1328765c49c7_32 : List String := ["单位", "个人"]
def check_1328765c49c7_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1328765c49c7_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_1328765c49c7_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1328765c49c7_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1328765c49c7_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1328765c49c7_32]
example : check_1328765c49c7_32 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_1328765c49c7_32 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_1328765c49c7_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_1328765c49c7_32 "单位" true true true (fun _ => true) = none := by decide
example : check_1328765c49c7_32 "单位" false true false (fun _ => true) = none := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第四十五条（节选）　设区的市、县（市）人民政府可以根据城市规划和大气环境质量功能区划等要求，确定禁止高排放机动车行驶的区域、时段，设置禁止行驶标志和高排放机动车自动识别系统
行使选择权的主体范围
-/
def subjects_30fd59594ff7_45 : List String := ["设区的市、县（市）人民政府"]
def check_30fd59594ff7_45 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_30fd59594ff7_45 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "设区的市、县（市）人民政府可以根据城市规划和大气环境质量功能区划等要求，确定禁止高排放机动车行驶的区域、时段，设置禁止行驶标志和高排放机动车自动识别系统" then "已作选择" else "未作选择")
  else none
theorem rule_30fd59594ff7_45 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_30fd59594ff7_45 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_30fd59594ff7_45 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_30fd59594ff7_45]
example : check_30fd59594ff7_45 "设区的市、县（市）人民政府" true true false (fun _ => true) = some "已作选择" := by decide
example : check_30fd59594ff7_45 "设区的市、县（市）人民政府" true true false (fun _ => false) = some "未作选择" := by decide
example : check_30fd59594ff7_45 "未列入" true true false (fun _ => true) = none := by decide
example : check_30fd59594ff7_45 "设区的市、县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_30fd59594ff7_45 "设区的市、县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第二十二条（节选）　批准入伍地县（市、区）人民政府应当
明示义务主体与共同条件
-/
def subjects_53d5586fa099_22 : List String := ["批准入伍地县（市、区）人民政府"]
def check_53d5586fa099_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_53d5586fa099_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "批准入伍地县（市、区）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_53d5586fa099_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_53d5586fa099_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_53d5586fa099_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_53d5586fa099_22]
example : check_53d5586fa099_22 "批准入伍地县（市、区）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_53d5586fa099_22 "批准入伍地县（市、区）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_53d5586fa099_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_53d5586fa099_22 "批准入伍地县（市、区）人民政府" true true true (fun _ => true) = none := by decide
example : check_53d5586fa099_22 "批准入伍地县（市、区）人民政府" false true false (fun _ => true) = none := by decide

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第九条（节选）　省人民政府以及有关部门应当
明示义务主体与共同条件
-/
def subjects_fbaa91550a49_9 : List String := ["省人民政府以及有关部门"]
def check_fbaa91550a49_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_fbaa91550a49_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省人民政府以及有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_fbaa91550a49_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_fbaa91550a49_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_fbaa91550a49_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_fbaa91550a49_9]
example : check_fbaa91550a49_9 "省人民政府以及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_fbaa91550a49_9 "省人民政府以及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_fbaa91550a49_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_fbaa91550a49_9 "省人民政府以及有关部门" true true true (fun _ => true) = none := by decide
example : check_fbaa91550a49_9 "省人民政府以及有关部门" false true false (fun _ => true) = none := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第四十二条（节选）　上一级人民政府及其林业主管部门应当
明示义务主体与共同条件
-/
def subjects_e69e766c658f_42 : List String := ["上一级人民政府及其林业主管部门"]
def check_e69e766c658f_42 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e69e766c658f_42 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "上一级人民政府及其林业主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e69e766c658f_42 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e69e766c658f_42 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e69e766c658f_42 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e69e766c658f_42]
example : check_e69e766c658f_42 "上一级人民政府及其林业主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e69e766c658f_42 "上一级人民政府及其林业主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e69e766c658f_42 "未列入" true true false (fun _ => true) = none := by decide
example : check_e69e766c658f_42 "上一级人民政府及其林业主管部门" true true true (fun _ => true) = none := by decide
example : check_e69e766c658f_42 "上一级人民政府及其林业主管部门" false true false (fun _ => true) = none := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第五十条（节选）　县级以上地方人民政府及其林业主管部门应当
明示义务主体与共同条件
-/
def subjects_e69e766c658f_50 : List String := ["县级以上地方人民政府及其林业主管部门"]
def check_e69e766c658f_50 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e69e766c658f_50 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上地方人民政府及其林业主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e69e766c658f_50 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e69e766c658f_50 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e69e766c658f_50 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e69e766c658f_50]
example : check_e69e766c658f_50 "县级以上地方人民政府及其林业主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e69e766c658f_50 "县级以上地方人民政府及其林业主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e69e766c658f_50 "未列入" true true false (fun _ => true) = none := by decide
example : check_e69e766c658f_50 "县级以上地方人民政府及其林业主管部门" true true true (fun _ => true) = none := by decide
example : check_e69e766c658f_50 "县级以上地方人民政府及其林业主管部门" false true false (fun _ => true) = none := by decide

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第四十九条（节选）　地方各级人民政府以及有关部门应当
明示义务主体与共同条件
-/
def subjects_4db926376db4_49 : List String := ["地方各级人民政府以及有关部门"]
def check_4db926376db4_49 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4db926376db4_49 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "地方各级人民政府以及有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4db926376db4_49 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4db926376db4_49 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4db926376db4_49 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4db926376db4_49]
example : check_4db926376db4_49 "地方各级人民政府以及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4db926376db4_49 "地方各级人民政府以及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4db926376db4_49 "未列入" true true false (fun _ => true) = none := by decide
example : check_4db926376db4_49 "地方各级人民政府以及有关部门" true true true (fun _ => true) = none := by decide
example : check_4db926376db4_49 "地方各级人民政府以及有关部门" false true false (fun _ => true) = none := by decide

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二十六条（节选）　企业事业单位、居民委员会、村民委员会应当
明示义务主体与共同条件
-/
def subjects_04dab6aed38c_26 : List String := ["企业事业单位", "居民委员会", "村民委员会"]
def check_04dab6aed38c_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_04dab6aed38c_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "企业事业单位、居民委员会、村民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_04dab6aed38c_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_04dab6aed38c_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_04dab6aed38c_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_04dab6aed38c_26]
example : check_04dab6aed38c_26 "企业事业单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_04dab6aed38c_26 "村民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_04dab6aed38c_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_04dab6aed38c_26 "企业事业单位" true true true (fun _ => true) = none := by decide
example : check_04dab6aed38c_26 "企业事业单位" false true false (fun _ => true) = none := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第十八条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_e3534dd3b7ce_18 : List String := ["未成年人的父母或者其他监护人"]
def check_e3534dd3b7ce_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e3534dd3b7ce_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e3534dd3b7ce_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e3534dd3b7ce_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e3534dd3b7ce_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e3534dd3b7ce_18]
example : check_e3534dd3b7ce_18 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e3534dd3b7ce_18 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e3534dd3b7ce_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_e3534dd3b7ce_18 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_e3534dd3b7ce_18 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第二十五条（节选）　娱乐、服务场所及其从业人员不得
行为限制对象与共同例外
-/
def subjects_e3534dd3b7ce_25 : List String := ["娱乐、服务场所及其从业人员"]
def check_e3534dd3b7ce_25 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e3534dd3b7ce_25 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "娱乐、服务场所及其从业人员不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_e3534dd3b7ce_25 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e3534dd3b7ce_25 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e3534dd3b7ce_25 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e3534dd3b7ce_25]
example : check_e3534dd3b7ce_25 "娱乐、服务场所及其从业人员" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_e3534dd3b7ce_25 "娱乐、服务场所及其从业人员" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_e3534dd3b7ce_25 "未列入" true true false (fun _ => true) = none := by decide
example : check_e3534dd3b7ce_25 "娱乐、服务场所及其从业人员" true true true (fun _ => true) = none := by decide
example : check_e3534dd3b7ce_25 "娱乐、服务场所及其从业人员" false true false (fun _ => true) = none := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第四十条（节选）　省和设区的市人民政府应当
明示义务主体与共同条件
-/
def subjects_29db3561825c_40 : List String := ["省和设区的市人民政府"]
def check_29db3561825c_40 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_29db3561825c_40 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省和设区的市人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_29db3561825c_40 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_29db3561825c_40 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_29db3561825c_40 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_29db3561825c_40]
example : check_29db3561825c_40 "省和设区的市人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_29db3561825c_40 "省和设区的市人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_29db3561825c_40 "未列入" true true false (fun _ => true) = none := by decide
example : check_29db3561825c_40 "省和设区的市人民政府" true true true (fun _ => true) = none := by decide
example : check_29db3561825c_40 "省和设区的市人民政府" false true false (fun _ => true) = none := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第二十八条（节选）　国家机关、企业事业单位和其他组织应当
明示义务主体与共同条件
-/
def subjects_4f7a9ca15ba2_28 : List String := ["国家机关、企业事业单位和其他组织"]
def check_4f7a9ca15ba2_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4f7a9ca15ba2_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家机关、企业事业单位和其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4f7a9ca15ba2_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4f7a9ca15ba2_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4f7a9ca15ba2_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4f7a9ca15ba2_28]
example : check_4f7a9ca15ba2_28 "国家机关、企业事业单位和其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4f7a9ca15ba2_28 "国家机关、企业事业单位和其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4f7a9ca15ba2_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_4f7a9ca15ba2_28 "国家机关、企业事业单位和其他组织" true true true (fun _ => true) = none := by decide
example : check_4f7a9ca15ba2_28 "国家机关、企业事业单位和其他组织" false true false (fun _ => true) = none := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十七条（节选）　县级以上地方人民政府水行政主管部门、自然资源主管部门应当依法在铁路桥梁跨越处河道上下游划定禁止采砂的范围
明示义务主体与共同条件
-/
def subjects_3dd2126df802_27 : List String := ["县级以上地方人民政府水行政主管部门、自然资源主管部门"]
def check_3dd2126df802_27 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3dd2126df802_27 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上地方人民政府水行政主管部门、自然资源主管部门应当依法在铁路桥梁跨越处河道上下游划定禁止采砂的范围" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3dd2126df802_27 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3dd2126df802_27 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3dd2126df802_27 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3dd2126df802_27]
example : check_3dd2126df802_27 "县级以上地方人民政府水行政主管部门、自然资源主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3dd2126df802_27 "县级以上地方人民政府水行政主管部门、自然资源主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3dd2126df802_27 "未列入" true true false (fun _ => true) = none := by decide
example : check_3dd2126df802_27 "县级以上地方人民政府水行政主管部门、自然资源主管部门" true true true (fun _ => true) = none := by decide
example : check_3dd2126df802_27 "县级以上地方人民政府水行政主管部门、自然资源主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
