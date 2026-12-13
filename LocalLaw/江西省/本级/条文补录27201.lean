import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第二十五条（节选）　印刷或者复制企业应当
明示义务主体与共同条件
-/
def subjects_246ea1019564_25 : List String := ["印刷或者复制企业"]
def check_246ea1019564_25 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_246ea1019564_25 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "印刷或者复制企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_246ea1019564_25 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_246ea1019564_25 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_246ea1019564_25 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_246ea1019564_25]
example : check_246ea1019564_25 "印刷或者复制企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_246ea1019564_25 "印刷或者复制企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_246ea1019564_25 "未列入" true true false (fun _ => true) = none := by decide
example : check_246ea1019564_25 "印刷或者复制企业" true true true (fun _ => true) = none := by decide
example : check_246ea1019564_25 "印刷或者复制企业" false true false (fun _ => true) = none := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第八条（节选）　各级人民政府和有关部门、新闻媒体应当
明示义务主体与共同条件
-/
def subjects_e318118f0e45_8 : List String := ["各级人民政府和有关部门、新闻媒体"]
def check_e318118f0e45_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e318118f0e45_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门、新闻媒体应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e318118f0e45_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e318118f0e45_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e318118f0e45_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e318118f0e45_8]
example : check_e318118f0e45_8 "各级人民政府和有关部门、新闻媒体" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e318118f0e45_8 "各级人民政府和有关部门、新闻媒体" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e318118f0e45_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_e318118f0e45_8 "各级人民政府和有关部门、新闻媒体" true true true (fun _ => true) = none := by decide
example : check_e318118f0e45_8 "各级人民政府和有关部门、新闻媒体" false true false (fun _ => true) = none := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十三条（节选）　地质灾害发生地的县级以上人民政府及其应急管理、卫生健康等部门应当
明示义务主体与共同条件
-/
def subjects_7ae6630cecfb_33 : List String := ["地质灾害发生地的县级以上人民政府及其应急管理、卫生健康等部门"]
def check_7ae6630cecfb_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7ae6630cecfb_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "地质灾害发生地的县级以上人民政府及其应急管理、卫生健康等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7ae6630cecfb_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7ae6630cecfb_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7ae6630cecfb_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7ae6630cecfb_33]
example : check_7ae6630cecfb_33 "地质灾害发生地的县级以上人民政府及其应急管理、卫生健康等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7ae6630cecfb_33 "地质灾害发生地的县级以上人民政府及其应急管理、卫生健康等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7ae6630cecfb_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_7ae6630cecfb_33 "地质灾害发生地的县级以上人民政府及其应急管理、卫生健康等部门" true true true (fun _ => true) = none := by decide
example : check_7ae6630cecfb_33 "地质灾害发生地的县级以上人民政府及其应急管理、卫生健康等部门" false true false (fun _ => true) = none := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二十九条（节选）　上一级人民政府及其林业主管部门应当
明示义务主体与共同条件
-/
def subjects_bbfd0346473f_29 : List String := ["上一级人民政府及其林业主管部门"]
def check_bbfd0346473f_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_bbfd0346473f_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "上一级人民政府及其林业主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_bbfd0346473f_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_bbfd0346473f_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_bbfd0346473f_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_bbfd0346473f_29]
example : check_bbfd0346473f_29 "上一级人民政府及其林业主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_bbfd0346473f_29 "上一级人民政府及其林业主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_bbfd0346473f_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_bbfd0346473f_29 "上一级人民政府及其林业主管部门" true true true (fun _ => true) = none := by decide
example : check_bbfd0346473f_29 "上一级人民政府及其林业主管部门" false true false (fun _ => true) = none := by decide

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_21da0d8f9015_33 : List String := ["县级以上人民政府及其有关部门"]
def check_21da0d8f9015_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_21da0d8f9015_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_21da0d8f9015_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_21da0d8f9015_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_21da0d8f9015_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_21da0d8f9015_33]
example : check_21da0d8f9015_33 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_21da0d8f9015_33 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_21da0d8f9015_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_21da0d8f9015_33 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_21da0d8f9015_33 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_d885dd701812_12 : List String := ["县级以上人民政府及其有关部门"]
def check_d885dd701812_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d885dd701812_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d885dd701812_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d885dd701812_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d885dd701812_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d885dd701812_12]
example : check_d885dd701812_12 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d885dd701812_12 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d885dd701812_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_d885dd701812_12 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_d885dd701812_12 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第十八条（节选）　父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_e7b1b9dea823_18 : List String := ["父母或者其他监护人"]
def check_e7b1b9dea823_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e7b1b9dea823_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e7b1b9dea823_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e7b1b9dea823_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e7b1b9dea823_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e7b1b9dea823_18]
example : check_e7b1b9dea823_18 "父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e7b1b9dea823_18 "父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e7b1b9dea823_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_e7b1b9dea823_18 "父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_e7b1b9dea823_18 "父母或者其他监护人" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
