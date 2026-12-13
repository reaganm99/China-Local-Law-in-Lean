import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第十九条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_445e192f3103_19 : List String := ["各级人民政府"]
def check_445e192f3103_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_445e192f3103_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_445e192f3103_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_445e192f3103_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_445e192f3103_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_445e192f3103_19]
example : check_445e192f3103_19 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_445e192f3103_19 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_445e192f3103_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_445e192f3103_19 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_445e192f3103_19 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第七十八条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_f3f86511181f_78 : List String := ["各级人民政府和有关部门"]
def check_f3f86511181f_78 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f3f86511181f_78 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f3f86511181f_78 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f3f86511181f_78 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f3f86511181f_78 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f3f86511181f_78]
example : check_f3f86511181f_78 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f3f86511181f_78 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f3f86511181f_78 "未列入" true true false (fun _ => true) = none := by decide
example : check_f3f86511181f_78 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_f3f86511181f_78 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十八条（节选）　公路管理机构、公路经营企业应当
明示义务主体与共同条件
-/
def subjects_7a7bb120f123_28 : List String := ["公路管理机构", "公路经营企业"]
def check_7a7bb120f123_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7a7bb120f123_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "公路管理机构、公路经营企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7a7bb120f123_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7a7bb120f123_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7a7bb120f123_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7a7bb120f123_28]
example : check_7a7bb120f123_28 "公路管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7a7bb120f123_28 "公路经营企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7a7bb120f123_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_7a7bb120f123_28 "公路管理机构" true true true (fun _ => true) = none := by decide
example : check_7a7bb120f123_28 "公路管理机构" false true false (fun _ => true) = none := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第十七条（节选）　省人民政府人力资源和社会保障部门及有关部门应当
明示义务主体与共同条件
-/
def subjects_77ac511e913e_17 : List String := ["省人民政府人力资源和社会保障部门及有关部门"]
def check_77ac511e913e_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_77ac511e913e_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省人民政府人力资源和社会保障部门及有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_77ac511e913e_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_77ac511e913e_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_77ac511e913e_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_77ac511e913e_17]
example : check_77ac511e913e_17 "省人民政府人力资源和社会保障部门及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_77ac511e913e_17 "省人民政府人力资源和社会保障部门及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_77ac511e913e_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_77ac511e913e_17 "省人民政府人力资源和社会保障部门及有关部门" true true true (fun _ => true) = none := by decide
example : check_77ac511e913e_17 "省人民政府人力资源和社会保障部门及有关部门" false true false (fun _ => true) = none := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第二十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_0ca52f429a69_23 : List String := ["单位", "个人"]
def check_0ca52f429a69_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0ca52f429a69_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_0ca52f429a69_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0ca52f429a69_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0ca52f429a69_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0ca52f429a69_23]
example : check_0ca52f429a69_23 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_0ca52f429a69_23 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_0ca52f429a69_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_0ca52f429a69_23 "单位" true true true (fun _ => true) = none := by decide
example : check_0ca52f429a69_23 "单位" false true false (fun _ => true) = none := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十三条（节选）　森林、林木、林地的经营管理单位应当
明示义务主体与共同条件
-/
def subjects_016e878c4211_23 : List String := ["森林、林木、林地的经营管理单位"]
def check_016e878c4211_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_016e878c4211_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "森林、林木、林地的经营管理单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_016e878c4211_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_016e878c4211_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_016e878c4211_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_016e878c4211_23]
example : check_016e878c4211_23 "森林、林木、林地的经营管理单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_016e878c4211_23 "森林、林木、林地的经营管理单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_016e878c4211_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_016e878c4211_23 "森林、林木、林地的经营管理单位" true true true (fun _ => true) = none := by decide
example : check_016e878c4211_23 "森林、林木、林地的经营管理单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
