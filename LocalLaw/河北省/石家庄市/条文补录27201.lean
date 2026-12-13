import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第十条（节选）　市、县级人才工作综合主管部门以及相关部门负责
明示办理主体与职责范围
-/
def subjects_39923fbda589_10 : List String := ["市、县级人才工作综合主管部门以及相关部门"]
def check_39923fbda589_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_39923fbda589_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县级人才工作综合主管部门以及相关部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_39923fbda589_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_39923fbda589_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_39923fbda589_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_39923fbda589_10]
example : check_39923fbda589_10 "市、县级人才工作综合主管部门以及相关部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_39923fbda589_10 "市、县级人才工作综合主管部门以及相关部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_39923fbda589_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_39923fbda589_10 "市、县级人才工作综合主管部门以及相关部门" true true true (fun _ => true) = none := by decide
example : check_39923fbda589_10 "市、县级人才工作综合主管部门以及相关部门" false true false (fun _ => true) = none := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第十三条（节选）　市场监督管理部门负责对犬只经营活动进行监督管理
明示办理主体与职责范围
-/
def subjects_f99258281e6d_13 : List String := ["市场监督管理部门"]
def check_f99258281e6d_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f99258281e6d_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市场监督管理部门负责对犬只经营活动进行监督管理" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_f99258281e6d_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f99258281e6d_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f99258281e6d_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f99258281e6d_13]
example : check_f99258281e6d_13 "市场监督管理部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_f99258281e6d_13 "市场监督管理部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_f99258281e6d_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_f99258281e6d_13 "市场监督管理部门" true true true (fun _ => true) = none := by decide
example : check_f99258281e6d_13 "市场监督管理部门" false true false (fun _ => true) = none := by decide

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十条（节选）　市、县(市、区)人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_b79d3df4ead1_30 : List String := ["市、县(市、区)人民政府及其有关部门"]
def check_b79d3df4ead1_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b79d3df4ead1_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县(市、区)人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b79d3df4ead1_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b79d3df4ead1_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b79d3df4ead1_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b79d3df4ead1_30]
example : check_b79d3df4ead1_30 "市、县(市、区)人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b79d3df4ead1_30 "市、县(市、区)人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b79d3df4ead1_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_b79d3df4ead1_30 "市、县(市、区)人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_b79d3df4ead1_30 "市、县(市、区)人民政府及其有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
