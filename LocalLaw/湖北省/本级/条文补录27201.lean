import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第十五条（节选）　公路管理机构、收费公路经营管理者应当
明示义务主体与共同条件
-/
def subjects_90ef4a6a5fc5_15 : List String := ["公路管理机构", "收费公路经营管理者"]
def check_90ef4a6a5fc5_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_90ef4a6a5fc5_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "公路管理机构、收费公路经营管理者应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_90ef4a6a5fc5_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_90ef4a6a5fc5_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_90ef4a6a5fc5_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_90ef4a6a5fc5_15]
example : check_90ef4a6a5fc5_15 "公路管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_90ef4a6a5fc5_15 "收费公路经营管理者" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_90ef4a6a5fc5_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_90ef4a6a5fc5_15 "公路管理机构" true true true (fun _ => true) = none := by decide
example : check_90ef4a6a5fc5_15 "公路管理机构" false true false (fun _ => true) = none := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第七条（节选）　各级人民政府及有关部门、新闻媒体应当
明示义务主体与共同条件
-/
def subjects_1b3e925060c1_7 : List String := ["各级人民政府及有关部门、新闻媒体"]
def check_1b3e925060c1_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1b3e925060c1_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及有关部门、新闻媒体应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1b3e925060c1_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1b3e925060c1_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1b3e925060c1_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1b3e925060c1_7]
example : check_1b3e925060c1_7 "各级人民政府及有关部门、新闻媒体" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1b3e925060c1_7 "各级人民政府及有关部门、新闻媒体" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1b3e925060c1_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_1b3e925060c1_7 "各级人民政府及有关部门、新闻媒体" true true true (fun _ => true) = none := by decide
example : check_1b3e925060c1_7 "各级人民政府及有关部门、新闻媒体" false true false (fun _ => true) = none := by decide

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十六条（节选）　各级林业主管部门负责
明示办理主体与职责范围
-/
def subjects_f689939c800a_16 : List String := ["各级林业主管部门"]
def check_f689939c800a_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f689939c800a_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级林业主管部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_f689939c800a_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f689939c800a_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f689939c800a_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f689939c800a_16]
example : check_f689939c800a_16 "各级林业主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_f689939c800a_16 "各级林业主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_f689939c800a_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_f689939c800a_16 "各级林业主管部门" true true true (fun _ => true) = none := by decide
example : check_f689939c800a_16 "各级林业主管部门" false true false (fun _ => true) = none := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三十二条（节选）　任何单位和个人应当经县级以上人民政府电力行政主管部门批准
明示义务主体与共同条件
-/
def subjects_1bdfdbe77caf_32 : List String := ["单位", "个人"]
def check_1bdfdbe77caf_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1bdfdbe77caf_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人应当经县级以上人民政府电力行政主管部门批准" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1bdfdbe77caf_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1bdfdbe77caf_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1bdfdbe77caf_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1bdfdbe77caf_32]
example : check_1bdfdbe77caf_32 "单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1bdfdbe77caf_32 "个人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1bdfdbe77caf_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_1bdfdbe77caf_32 "单位" true true true (fun _ => true) = none := by decide
example : check_1bdfdbe77caf_32 "单位" false true false (fun _ => true) = none := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第三十三条（节选）　药品生产、经营企业和使用单位应当
明示义务主体与共同条件
-/
def subjects_85d358200c7f_33 : List String := ["药品生产、经营企业和使用单位"]
def check_85d358200c7f_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_85d358200c7f_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "药品生产、经营企业和使用单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_85d358200c7f_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_85d358200c7f_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_85d358200c7f_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_85d358200c7f_33]
example : check_85d358200c7f_33 "药品生产、经营企业和使用单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_85d358200c7f_33 "药品生产、经营企业和使用单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_85d358200c7f_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_85d358200c7f_33 "药品生产、经营企业和使用单位" true true true (fun _ => true) = none := by decide
example : check_85d358200c7f_33 "药品生产、经营企业和使用单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
