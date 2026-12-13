import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第二十四条（节选）　居民委员会、物业服务企业等相关单位应当
明示义务主体与共同条件
-/
def subjects_5f04f24adbbb_24 : List String := ["居民委员会", "物业服务企业等相关单位"]
def check_5f04f24adbbb_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5f04f24adbbb_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "居民委员会、物业服务企业等相关单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5f04f24adbbb_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5f04f24adbbb_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5f04f24adbbb_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5f04f24adbbb_24]
example : check_5f04f24adbbb_24 "居民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5f04f24adbbb_24 "物业服务企业等相关单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5f04f24adbbb_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_5f04f24adbbb_24 "居民委员会" true true true (fun _ => true) = none := by decide
example : check_5f04f24adbbb_24 "居民委员会" false true false (fun _ => true) = none := by decide

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十条（节选）　市及区（市）县人民政府及有关部门应当
明示义务主体与共同条件
-/
def subjects_32261f92ae51_30 : List String := ["市及区（市）县人民政府及有关部门"]
def check_32261f92ae51_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_32261f92ae51_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市及区（市）县人民政府及有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_32261f92ae51_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_32261f92ae51_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_32261f92ae51_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_32261f92ae51_30]
example : check_32261f92ae51_30 "市及区（市）县人民政府及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_32261f92ae51_30 "市及区（市）县人民政府及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_32261f92ae51_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_32261f92ae51_30 "市及区（市）县人民政府及有关部门" true true true (fun _ => true) = none := by decide
example : check_32261f92ae51_30 "市及区（市）县人民政府及有关部门" false true false (fun _ => true) = none := by decide

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第三十三条（节选）　殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬服务单位应当积极推广文明丧俗礼仪
明示义务主体与共同条件
-/
def subjects_e2dbbb55ca39_33 : List String := ["殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬服务单位"]
def check_e2dbbb55ca39_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e2dbbb55ca39_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬服务单位应当积极推广文明丧俗礼仪" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e2dbbb55ca39_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e2dbbb55ca39_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e2dbbb55ca39_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e2dbbb55ca39_33]
example : check_e2dbbb55ca39_33 "殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬服务单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e2dbbb55ca39_33 "殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬服务单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e2dbbb55ca39_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_e2dbbb55ca39_33 "殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬服务单位" true true true (fun _ => true) = none := by decide
example : check_e2dbbb55ca39_33 "殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬服务单位" false true false (fun _ => true) = none := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十六条（节选）　机关、团体、企业、事业等单位应当
明示义务主体与共同条件
-/
def subjects_f8dcfaf8042b_26 : List String := ["机关、团体、企业、事业等单位"]
def check_f8dcfaf8042b_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f8dcfaf8042b_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "机关、团体、企业、事业等单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f8dcfaf8042b_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f8dcfaf8042b_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f8dcfaf8042b_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f8dcfaf8042b_26]
example : check_f8dcfaf8042b_26 "机关、团体、企业、事业等单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f8dcfaf8042b_26 "机关、团体、企业、事业等单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f8dcfaf8042b_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_f8dcfaf8042b_26 "机关、团体、企业、事业等单位" true true true (fun _ => true) = none := by decide
example : check_f8dcfaf8042b_26 "机关、团体、企业、事业等单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
