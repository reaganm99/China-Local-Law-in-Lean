import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第二十四条（节选）　任何单位和个人有权
权利行使者与适用条件
-/
def subjects_53829ec33b70_24 : List String := ["单位", "个人"]
def check_53829ec33b70_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_53829ec33b70_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人有权" then "已行使" else "未行使")
  else none
theorem rule_53829ec33b70_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_53829ec33b70_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_53829ec33b70_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_53829ec33b70_24]
example : check_53829ec33b70_24 "单位" true true false (fun _ => true) = some "已行使" := by decide
example : check_53829ec33b70_24 "个人" true true false (fun _ => false) = some "未行使" := by decide
example : check_53829ec33b70_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_53829ec33b70_24 "单位" true true true (fun _ => true) = none := by decide
example : check_53829ec33b70_24 "单位" false true false (fun _ => true) = none := by decide

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第二条（节选）　常务委员会组成人员应当高举中国特色社会主义伟大旗帜
明示义务主体与共同条件
-/
def subjects_2301ab315eea_2 : List String := ["常务委员会组成人员"]
def check_2301ab315eea_2 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2301ab315eea_2 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "常务委员会组成人员应当高举中国特色社会主义伟大旗帜" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2301ab315eea_2 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2301ab315eea_2 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2301ab315eea_2 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2301ab315eea_2]
example : check_2301ab315eea_2 "常务委员会组成人员" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2301ab315eea_2 "常务委员会组成人员" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2301ab315eea_2 "未列入" true true false (fun _ => true) = none := by decide
example : check_2301ab315eea_2 "常务委员会组成人员" true true true (fun _ => true) = none := by decide
example : check_2301ab315eea_2 "常务委员会组成人员" false true false (fun _ => true) = none := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十九条（节选）　村民委员会、居民委员会应当
明示义务主体与共同条件
-/
def subjects_7f6d626aee9b_19 : List String := ["村民委员会", "居民委员会"]
def check_7f6d626aee9b_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7f6d626aee9b_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、居民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7f6d626aee9b_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7f6d626aee9b_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7f6d626aee9b_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7f6d626aee9b_19]
example : check_7f6d626aee9b_19 "村民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7f6d626aee9b_19 "居民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7f6d626aee9b_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_7f6d626aee9b_19 "村民委员会" true true true (fun _ => true) = none := by decide
example : check_7f6d626aee9b_19 "村民委员会" false true false (fun _ => true) = none := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十三条（节选）　（六）工作人员应当符合岗位执业资格的规定，并经岗位培训与考核合格方可上岗
明示义务主体与共同条件
-/
def subjects_f605177db084_23 : List String := ["（六）工作人员"]
def check_f605177db084_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f605177db084_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "（六）工作人员应当符合岗位执业资格的规定，并经岗位培训与考核合格方可上岗" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f605177db084_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f605177db084_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f605177db084_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f605177db084_23]
example : check_f605177db084_23 "（六）工作人员" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f605177db084_23 "（六）工作人员" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f605177db084_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_f605177db084_23 "（六）工作人员" true true true (fun _ => true) = none := by decide
example : check_f605177db084_23 "（六）工作人员" false true false (fun _ => true) = none := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十八条（节选）　县级以上人民政府及其科技、农业农村、林业草原、渔业等部门应当
明示义务主体与共同条件
-/
def subjects_072129e34398_18 : List String := ["县级以上人民政府及其科技、农业农村、林业草原、渔业等部门"]
def check_072129e34398_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_072129e34398_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其科技、农业农村、林业草原、渔业等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_072129e34398_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_072129e34398_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_072129e34398_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_072129e34398_18]
example : check_072129e34398_18 "县级以上人民政府及其科技、农业农村、林业草原、渔业等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_072129e34398_18 "县级以上人民政府及其科技、农业农村、林业草原、渔业等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_072129e34398_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_072129e34398_18 "县级以上人民政府及其科技、农业农村、林业草原、渔业等部门" true true true (fun _ => true) = none := by decide
example : check_072129e34398_18 "县级以上人民政府及其科技、农业农村、林业草原、渔业等部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
