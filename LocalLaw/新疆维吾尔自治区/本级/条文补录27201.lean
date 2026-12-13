import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十二条（节选）　县级以上人民政府农产品质量安全监管部门应当
明示义务主体与共同条件
-/
def subjects_45f2a7fda67e_12 : List String := ["县级以上人民政府农产品质量安全监管部门"]
def check_45f2a7fda67e_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_45f2a7fda67e_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府农产品质量安全监管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_45f2a7fda67e_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_45f2a7fda67e_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_45f2a7fda67e_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_45f2a7fda67e_12]
example : check_45f2a7fda67e_12 "县级以上人民政府农产品质量安全监管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_45f2a7fda67e_12 "县级以上人民政府农产品质量安全监管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_45f2a7fda67e_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_45f2a7fda67e_12 "县级以上人民政府农产品质量安全监管部门" true true true (fun _ => true) = none := by decide
example : check_45f2a7fda67e_12 "县级以上人民政府农产品质量安全监管部门" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_63e1be03f22c_4 : List String := ["乡镇人民政府", "街道办事处"]
def check_63e1be03f22c_4 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_63e1be03f22c_4 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_63e1be03f22c_4 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_63e1be03f22c_4 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_63e1be03f22c_4 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_63e1be03f22c_4]
example : check_63e1be03f22c_4 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_63e1be03f22c_4 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_63e1be03f22c_4 "未列入" true true false (fun _ => true) = none := by decide
example : check_63e1be03f22c_4 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_63e1be03f22c_4 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第八条（节选）　各级人民政府及有关部门、新闻媒体应当
明示义务主体与共同条件
-/
def subjects_63e1be03f22c_8 : List String := ["各级人民政府及有关部门、新闻媒体"]
def check_63e1be03f22c_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_63e1be03f22c_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及有关部门、新闻媒体应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_63e1be03f22c_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_63e1be03f22c_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_63e1be03f22c_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_63e1be03f22c_8]
example : check_63e1be03f22c_8 "各级人民政府及有关部门、新闻媒体" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_63e1be03f22c_8 "各级人民政府及有关部门、新闻媒体" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_63e1be03f22c_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_63e1be03f22c_8 "各级人民政府及有关部门、新闻媒体" true true true (fun _ => true) = none := by decide
example : check_63e1be03f22c_8 "各级人民政府及有关部门、新闻媒体" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十七条（节选）　县级以上人民政府应当
明示义务主体与共同条件
-/
def subjects_63e1be03f22c_17 : List String := ["县级以上人民政府"]
def check_63e1be03f22c_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_63e1be03f22c_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_63e1be03f22c_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_63e1be03f22c_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_63e1be03f22c_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_63e1be03f22c_17]
example : check_63e1be03f22c_17 "县级以上人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_63e1be03f22c_17 "县级以上人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_63e1be03f22c_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_63e1be03f22c_17 "县级以上人民政府" true true true (fun _ => true) = none := by decide
example : check_63e1be03f22c_17 "县级以上人民政府" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十九条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_63e1be03f22c_19 : List String := ["单位", "个人"]
def check_63e1be03f22c_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_63e1be03f22c_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_63e1be03f22c_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_63e1be03f22c_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_63e1be03f22c_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_63e1be03f22c_19]
example : check_63e1be03f22c_19 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_63e1be03f22c_19 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_63e1be03f22c_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_63e1be03f22c_19 "单位" true true true (fun _ => true) = none := by decide
example : check_63e1be03f22c_19 "单位" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十四条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_3eae60db6476_24 : List String := ["各级人民政府"]
def check_3eae60db6476_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3eae60db6476_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3eae60db6476_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3eae60db6476_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3eae60db6476_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3eae60db6476_24]
example : check_3eae60db6476_24 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3eae60db6476_24 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3eae60db6476_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_3eae60db6476_24 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_3eae60db6476_24 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十七条（节选）　各级人民政府负责
明示办理主体与职责范围
-/
def subjects_3eae60db6476_27 : List String := ["各级人民政府"]
def check_3eae60db6476_27 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3eae60db6476_27 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_3eae60db6476_27 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3eae60db6476_27 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3eae60db6476_27 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3eae60db6476_27]
example : check_3eae60db6476_27 "各级人民政府" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_3eae60db6476_27 "各级人民政府" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_3eae60db6476_27 "未列入" true true false (fun _ => true) = none := by decide
example : check_3eae60db6476_27 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_3eae60db6476_27 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十七条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_3daff42bd4b6_17 : List String := ["各级人民政府"]
def check_3daff42bd4b6_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3daff42bd4b6_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3daff42bd4b6_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3daff42bd4b6_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3daff42bd4b6_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3daff42bd4b6_17]
example : check_3daff42bd4b6_17 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3daff42bd4b6_17 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3daff42bd4b6_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_3daff42bd4b6_17 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_3daff42bd4b6_17 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十一条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当
明示义务主体与共同条件
-/
def subjects_ac328a986f09_31 : List String := ["国家机关、人民团体、企业事业单位和其他社会组织"]
def check_ac328a986f09_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ac328a986f09_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家机关、人民团体、企业事业单位和其他社会组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ac328a986f09_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ac328a986f09_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ac328a986f09_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ac328a986f09_31]
example : check_ac328a986f09_31 "国家机关、人民团体、企业事业单位和其他社会组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ac328a986f09_31 "国家机关、人民团体、企业事业单位和其他社会组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ac328a986f09_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_ac328a986f09_31 "国家机关、人民团体、企业事业单位和其他社会组织" true true true (fun _ => true) = none := by decide
example : check_ac328a986f09_31 "国家机关、人民团体、企业事业单位和其他社会组织" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十五条（节选）　国家和自治区重点排污单位应当
明示义务主体与共同条件
-/
def subjects_b58c4cce1097_45 : List String := ["国家和自治区重点排污单位"]
def check_b58c4cce1097_45 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b58c4cce1097_45 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家和自治区重点排污单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b58c4cce1097_45 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b58c4cce1097_45 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b58c4cce1097_45 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b58c4cce1097_45]
example : check_b58c4cce1097_45 "国家和自治区重点排污单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b58c4cce1097_45 "国家和自治区重点排污单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b58c4cce1097_45 "未列入" true true false (fun _ => true) = none := by decide
example : check_b58c4cce1097_45 "国家和自治区重点排污单位" true true true (fun _ => true) = none := by decide
example : check_b58c4cce1097_45 "国家和自治区重点排污单位" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_2931ddd6b3a4_15 : List String := ["未成年人的父母或者其他监护人"]
def check_2931ddd6b3a4_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2931ddd6b3a4_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2931ddd6b3a4_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2931ddd6b3a4_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2931ddd6b3a4_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2931ddd6b3a4_15]
example : check_2931ddd6b3a4_15 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2931ddd6b3a4_15 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2931ddd6b3a4_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_2931ddd6b3a4_15 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_2931ddd6b3a4_15 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十四条（节选）　邮政、快递、物流等经营单位应当
明示义务主体与共同条件
-/
def subjects_2931ddd6b3a4_24 : List String := ["邮政、快递、物流等经营单位"]
def check_2931ddd6b3a4_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2931ddd6b3a4_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "邮政、快递、物流等经营单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2931ddd6b3a4_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2931ddd6b3a4_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2931ddd6b3a4_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2931ddd6b3a4_24]
example : check_2931ddd6b3a4_24 "邮政、快递、物流等经营单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2931ddd6b3a4_24 "邮政、快递、物流等经营单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2931ddd6b3a4_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_2931ddd6b3a4_24 "邮政、快递、物流等经营单位" true true true (fun _ => true) = none := by decide
example : check_2931ddd6b3a4_24 "邮政、快递、物流等经营单位" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第十八条（节选）　县级以上人民政府及有关部门应当强化科技创新对乡村振兴和农业农村现代化的支撑作用
明示义务主体与共同条件
-/
def subjects_a983a44f3999_18 : List String := ["县级以上人民政府及有关部门"]
def check_a983a44f3999_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a983a44f3999_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及有关部门应当强化科技创新对乡村振兴和农业农村现代化的支撑作用" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a983a44f3999_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a983a44f3999_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a983a44f3999_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a983a44f3999_18]
example : check_a983a44f3999_18 "县级以上人民政府及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a983a44f3999_18 "县级以上人民政府及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a983a44f3999_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_a983a44f3999_18 "县级以上人民政府及有关部门" true true true (fun _ => true) = none := by decide
example : check_a983a44f3999_18 "县级以上人民政府及有关部门" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第八条（节选）　各级人民政府应当以铸牢中华民族共同体意识为主线
明示义务主体与共同条件
-/
def subjects_e1d3c94569c8_8 : List String := ["各级人民政府"]
def check_e1d3c94569c8_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e1d3c94569c8_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当以铸牢中华民族共同体意识为主线" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e1d3c94569c8_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e1d3c94569c8_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e1d3c94569c8_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e1d3c94569c8_8]
example : check_e1d3c94569c8_8 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e1d3c94569c8_8 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e1d3c94569c8_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_e1d3c94569c8_8 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_e1d3c94569c8_8 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十一条（节选）　各级人民政府和有关部门应当采取多种形式
明示义务主体与共同条件
-/
def subjects_ff72401dd178_11 : List String := ["各级人民政府和有关部门"]
def check_ff72401dd178_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ff72401dd178_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当采取多种形式" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ff72401dd178_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ff72401dd178_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ff72401dd178_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ff72401dd178_11]
example : check_ff72401dd178_11 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ff72401dd178_11 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ff72401dd178_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_ff72401dd178_11 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_ff72401dd178_11 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十五条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_a83d2f297a4a_15 : List String := ["单位", "个人"]
def check_a83d2f297a4a_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a83d2f297a4a_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_a83d2f297a4a_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a83d2f297a4a_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a83d2f297a4a_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a83d2f297a4a_15]
example : check_a83d2f297a4a_15 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_a83d2f297a4a_15 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_a83d2f297a4a_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_a83d2f297a4a_15 "单位" true true true (fun _ => true) = none := by decide
example : check_a83d2f297a4a_15 "单位" false true false (fun _ => true) = none := by decide

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十八条（节选）　任何单位或者部门不得
行为限制对象与共同例外
-/
def subjects_8dbf4e1cf7ea_18 : List String := ["任何单位或者部门"]
def check_8dbf4e1cf7ea_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8dbf4e1cf7ea_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位或者部门不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_8dbf4e1cf7ea_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8dbf4e1cf7ea_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8dbf4e1cf7ea_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8dbf4e1cf7ea_18]
example : check_8dbf4e1cf7ea_18 "任何单位或者部门" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_8dbf4e1cf7ea_18 "任何单位或者部门" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_8dbf4e1cf7ea_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_8dbf4e1cf7ea_18 "任何单位或者部门" true true true (fun _ => true) = none := by decide
example : check_8dbf4e1cf7ea_18 "任何单位或者部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
