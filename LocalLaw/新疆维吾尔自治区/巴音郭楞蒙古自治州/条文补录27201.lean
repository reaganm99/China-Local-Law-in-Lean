import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第十三条（节选）　林业和草原部门应当
明示义务主体与共同条件
-/
def subjects_7174ab8b42b3_13 : List String := ["林业和草原部门"]
def check_7174ab8b42b3_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7174ab8b42b3_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "林业和草原部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7174ab8b42b3_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7174ab8b42b3_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7174ab8b42b3_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7174ab8b42b3_13]
example : check_7174ab8b42b3_13 "林业和草原部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7174ab8b42b3_13 "林业和草原部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7174ab8b42b3_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_7174ab8b42b3_13 "林业和草原部门" true true true (fun _ => true) = none := by decide
example : check_7174ab8b42b3_13 "林业和草原部门" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第五条（节选）　自治州、有关县（市）人民政府应当
明示义务主体与共同条件
-/
def subjects_07393a494025_5 : List String := ["自治州、有关县（市）人民政府"]
def check_07393a494025_5 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_5 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、有关县（市）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_5 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_5 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_5 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_5]
example : check_07393a494025_5 "自治州、有关县（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_5 "自治州、有关县（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_5 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_5 "自治州、有关县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_07393a494025_5 "自治州、有关县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十条（节选）　自治州、有关县（市）人民政府农业农村主管部门应当
明示义务主体与共同条件
-/
def subjects_07393a494025_10 : List String := ["自治州、有关县（市）人民政府农业农村主管部门"]
def check_07393a494025_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、有关县（市）人民政府农业农村主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_10]
example : check_07393a494025_10 "自治州、有关县（市）人民政府农业农村主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_10 "自治州、有关县（市）人民政府农业农村主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_10 "自治州、有关县（市）人民政府农业农村主管部门" true true true (fun _ => true) = none := by decide
example : check_07393a494025_10 "自治州、有关县（市）人民政府农业农村主管部门" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十一条（节选）　自治州、和静县人民政府应当
明示义务主体与共同条件
-/
def subjects_07393a494025_11 : List String := ["自治州、和静县人民政府"]
def check_07393a494025_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、和静县人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_11]
example : check_07393a494025_11 "自治州、和静县人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_11 "自治州、和静县人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_11 "自治州、和静县人民政府" true true true (fun _ => true) = none := by decide
example : check_07393a494025_11 "自治州、和静县人民政府" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十二条（节选）　自治州、和静县人民政府应当
明示义务主体与共同条件
-/
def subjects_07393a494025_12 : List String := ["自治州、和静县人民政府"]
def check_07393a494025_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、和静县人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_12]
example : check_07393a494025_12 "自治州、和静县人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_12 "自治州、和静县人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_12 "自治州、和静县人民政府" true true true (fun _ => true) = none := by decide
example : check_07393a494025_12 "自治州、和静县人民政府" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十六条（节选）　自治州、有关县（市）人民政府应当
明示义务主体与共同条件
-/
def subjects_07393a494025_26 : List String := ["自治州、有关县（市）人民政府"]
def check_07393a494025_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、有关县（市）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_26]
example : check_07393a494025_26 "自治州、有关县（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_26 "自治州、有关县（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_26 "自治州、有关县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_07393a494025_26 "自治州、有关县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第三十条（节选）　自治州、有关县（市）人民政府应当积极发展农牧业社会化服务
明示义务主体与共同条件
-/
def subjects_07393a494025_30 : List String := ["自治州、有关县（市）人民政府"]
def check_07393a494025_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、有关县（市）人民政府应当积极发展农牧业社会化服务" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_30]
example : check_07393a494025_30 "自治州、有关县（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_30 "自治州、有关县（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_30 "自治州、有关县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_07393a494025_30 "自治州、有关县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第三十一条（节选）　自治州、有关县（市）人民政府及相关部门应当
明示义务主体与共同条件
-/
def subjects_07393a494025_31 : List String := ["自治州、有关县（市）人民政府及相关部门"]
def check_07393a494025_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、有关县（市）人民政府及相关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_31]
example : check_07393a494025_31 "自治州、有关县（市）人民政府及相关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_31 "自治州、有关县（市）人民政府及相关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_31 "自治州、有关县（市）人民政府及相关部门" true true true (fun _ => true) = none := by decide
example : check_07393a494025_31 "自治州、有关县（市）人民政府及相关部门" false true false (fun _ => true) = none := by decide

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第三十二条（节选）　自治州、有关县（市）人民政府应当
明示义务主体与共同条件
-/
def subjects_07393a494025_32 : List String := ["自治州、有关县（市）人民政府"]
def check_07393a494025_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07393a494025_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治州、有关县（市）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07393a494025_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07393a494025_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07393a494025_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07393a494025_32]
example : check_07393a494025_32 "自治州、有关县（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07393a494025_32 "自治州、有关县（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07393a494025_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_07393a494025_32 "自治州、有关县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_07393a494025_32 "自治州、有关县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第九条（节选）　动物诊疗机构应当依法取得许可
明示义务主体与共同条件
-/
def subjects_abde26052107_9 : List String := ["动物诊疗机构"]
def check_abde26052107_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_abde26052107_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "动物诊疗机构应当依法取得许可" then "已记载履行" else "缺履行记录")
  else none
theorem rule_abde26052107_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_abde26052107_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_abde26052107_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_abde26052107_9]
example : check_abde26052107_9 "动物诊疗机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_abde26052107_9 "动物诊疗机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_abde26052107_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_abde26052107_9 "动物诊疗机构" true true true (fun _ => true) = none := by decide
example : check_abde26052107_9 "动物诊疗机构" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
