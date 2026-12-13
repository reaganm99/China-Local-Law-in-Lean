import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第十三条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_aa359b6e4a3e_13 : List String := ["各级人民政府"]
def check_aa359b6e4a3e_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_aa359b6e4a3e_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_aa359b6e4a3e_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_aa359b6e4a3e_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_aa359b6e4a3e_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_aa359b6e4a3e_13]
example : check_aa359b6e4a3e_13 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_aa359b6e4a3e_13 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_aa359b6e4a3e_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_aa359b6e4a3e_13 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_aa359b6e4a3e_13 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第十五条（节选）　各级人民政府及发展改革、科技等有关部门应当
明示义务主体与共同条件
-/
def subjects_aa359b6e4a3e_15 : List String := ["各级人民政府及发展改革、科技等有关部门"]
def check_aa359b6e4a3e_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_aa359b6e4a3e_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及发展改革、科技等有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_aa359b6e4a3e_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_aa359b6e4a3e_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_aa359b6e4a3e_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_aa359b6e4a3e_15]
example : check_aa359b6e4a3e_15 "各级人民政府及发展改革、科技等有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_aa359b6e4a3e_15 "各级人民政府及发展改革、科技等有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_aa359b6e4a3e_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_aa359b6e4a3e_15 "各级人民政府及发展改革、科技等有关部门" true true true (fun _ => true) = none := by decide
example : check_aa359b6e4a3e_15 "各级人民政府及发展改革、科技等有关部门" false true false (fun _ => true) = none := by decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第八条（节选）　市和区、县人民政府可以依照本条例的规定，根据实际需要，临时划定或者增设禁止吸烟的范围
行使选择权的主体范围
-/
def subjects_50f9571e3ab5_8 : List String := ["市和区、县人民政府"]
def check_50f9571e3ab5_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_50f9571e3ab5_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区、县人民政府可以依照本条例的规定，根据实际需要，临时划定或者增设禁止吸烟的范围" then "已作选择" else "未作选择")
  else none
theorem rule_50f9571e3ab5_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_50f9571e3ab5_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_50f9571e3ab5_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_50f9571e3ab5_8]
example : check_50f9571e3ab5_8 "市和区、县人民政府" true true false (fun _ => true) = some "已作选择" := by decide
example : check_50f9571e3ab5_8 "市和区、县人民政府" true true false (fun _ => false) = some "未作选择" := by decide
example : check_50f9571e3ab5_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_50f9571e3ab5_8 "市和区、县人民政府" true true true (fun _ => true) = none := by decide
example : check_50f9571e3ab5_8 "市和区、县人民政府" false true false (fun _ => true) = none := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第十四条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_42d4e63e4bc2_14 : List String := ["单位", "个人"]
def check_42d4e63e4bc2_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_42d4e63e4bc2_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_42d4e63e4bc2_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_42d4e63e4bc2_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_42d4e63e4bc2_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_42d4e63e4bc2_14]
example : check_42d4e63e4bc2_14 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_42d4e63e4bc2_14 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_42d4e63e4bc2_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_42d4e63e4bc2_14 "单位" true true true (fun _ => true) = none := by decide
example : check_42d4e63e4bc2_14 "单位" false true false (fun _ => true) = none := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第五十一条（节选）　市和区城市管理主管部门、林业行政主管部门应当
明示义务主体与共同条件
-/
def subjects_99faa2112e8c_51 : List String := ["市和区城市管理主管部门、林业行政主管部门"]
def check_99faa2112e8c_51 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_99faa2112e8c_51 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市和区城市管理主管部门、林业行政主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_99faa2112e8c_51 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_99faa2112e8c_51 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_99faa2112e8c_51 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_99faa2112e8c_51]
example : check_99faa2112e8c_51 "市和区城市管理主管部门、林业行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_99faa2112e8c_51 "市和区城市管理主管部门、林业行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_99faa2112e8c_51 "未列入" true true false (fun _ => true) = none := by decide
example : check_99faa2112e8c_51 "市和区城市管理主管部门、林业行政主管部门" true true true (fun _ => true) = none := by decide
example : check_99faa2112e8c_51 "市和区城市管理主管部门、林业行政主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
