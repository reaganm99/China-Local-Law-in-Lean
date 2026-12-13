import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第十四条（节选）　教育、卫生、文化、体育、民政、交通、民族宗教等部门应当
明示义务主体与共同条件
-/
def subjects_5c720787244a_14 : List String := ["教育、卫生、文化、体育、民政、交通、民族宗教等部门"]
def check_5c720787244a_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5c720787244a_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "教育、卫生、文化、体育、民政、交通、民族宗教等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5c720787244a_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5c720787244a_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5c720787244a_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5c720787244a_14]
example : check_5c720787244a_14 "教育、卫生、文化、体育、民政、交通、民族宗教等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5c720787244a_14 "教育、卫生、文化、体育、民政、交通、民族宗教等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5c720787244a_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_5c720787244a_14 "教育、卫生、文化、体育、民政、交通、民族宗教等部门" true true true (fun _ => true) = none := by decide
example : check_5c720787244a_14 "教育、卫生、文化、体育、民政、交通、民族宗教等部门" false true false (fun _ => true) = none := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第三十三条（节选）　市、区县（市）人民政府应当
明示义务主体与共同条件
-/
def subjects_1f3345a79058_33 : List String := ["市、区县（市）人民政府"]
def check_1f3345a79058_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1f3345a79058_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区县（市）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1f3345a79058_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1f3345a79058_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1f3345a79058_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1f3345a79058_33]
example : check_1f3345a79058_33 "市、区县（市）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1f3345a79058_33 "市、区县（市）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1f3345a79058_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_1f3345a79058_33 "市、区县（市）人民政府" true true true (fun _ => true) = none := by decide
example : check_1f3345a79058_33 "市、区县（市）人民政府" false true false (fun _ => true) = none := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第三十七条（节选）　机关、企事业单位、社会团体和其他组织应当
明示义务主体与共同条件
-/
def subjects_1f3345a79058_37 : List String := ["机关、企事业单位、社会团体和其他组织"]
def check_1f3345a79058_37 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1f3345a79058_37 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "机关、企事业单位、社会团体和其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1f3345a79058_37 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1f3345a79058_37 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1f3345a79058_37 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1f3345a79058_37]
example : check_1f3345a79058_37 "机关、企事业单位、社会团体和其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1f3345a79058_37 "机关、企事业单位、社会团体和其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1f3345a79058_37 "未列入" true true false (fun _ => true) = none := by decide
example : check_1f3345a79058_37 "机关、企事业单位、社会团体和其他组织" true true true (fun _ => true) = none := by decide
example : check_1f3345a79058_37 "机关、企事业单位、社会团体和其他组织" false true false (fun _ => true) = none := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第三十九条（节选）　航空、铁路、轨道交通、长途客运、水路运输、城市公共交通等公共服务单位应当采取必要措施
明示义务主体与共同条件
-/
def subjects_1f3345a79058_39 : List String := ["航空、铁路、轨道交通、长途客运、水路运输、城市公共交通等公共服务单位"]
def check_1f3345a79058_39 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1f3345a79058_39 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "航空、铁路、轨道交通、长途客运、水路运输、城市公共交通等公共服务单位应当采取必要措施" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1f3345a79058_39 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1f3345a79058_39 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1f3345a79058_39 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1f3345a79058_39]
example : check_1f3345a79058_39 "航空、铁路、轨道交通、长途客运、水路运输、城市公共交通等公共服务单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1f3345a79058_39 "航空、铁路、轨道交通、长途客运、水路运输、城市公共交通等公共服务单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1f3345a79058_39 "未列入" true true false (fun _ => true) = none := by decide
example : check_1f3345a79058_39 "航空、铁路、轨道交通、长途客运、水路运输、城市公共交通等公共服务单位" true true true (fun _ => true) = none := by decide
example : check_1f3345a79058_39 "航空、铁路、轨道交通、长途客运、水路运输、城市公共交通等公共服务单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
