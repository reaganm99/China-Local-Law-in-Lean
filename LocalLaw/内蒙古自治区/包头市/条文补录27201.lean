import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_dd076b7da067_23 : List String := ["单位", "个人"]
def check_dd076b7da067_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dd076b7da067_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_dd076b7da067_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dd076b7da067_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dd076b7da067_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dd076b7da067_23]
example : check_dd076b7da067_23 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_dd076b7da067_23 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_dd076b7da067_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_dd076b7da067_23 "单位" true true true (fun _ => true) = none := by decide
example : check_dd076b7da067_23 "单位" false true false (fun _ => true) = none := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第八条（节选）　动物卫生监督机构、动物诊疗机构不得
行为限制对象与共同例外
-/
def subjects_b1f6bf4449de_8 : List String := ["动物卫生监督机构", "动物诊疗机构"]
def check_b1f6bf4449de_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b1f6bf4449de_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "动物卫生监督机构、动物诊疗机构不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_b1f6bf4449de_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b1f6bf4449de_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b1f6bf4449de_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b1f6bf4449de_8]
example : check_b1f6bf4449de_8 "动物卫生监督机构" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_b1f6bf4449de_8 "动物诊疗机构" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_b1f6bf4449de_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_b1f6bf4449de_8 "动物卫生监督机构" true true true (fun _ => true) = none := by decide
example : check_b1f6bf4449de_8 "动物卫生监督机构" false true false (fun _ => true) = none := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第二十七条（节选）　任何组织或者个人不得
行为限制对象与共同例外
-/
def subjects_9192bddd54e8_27 : List String := ["任何组织或者个人"]
def check_9192bddd54e8_27 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9192bddd54e8_27 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何组织或者个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_9192bddd54e8_27 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9192bddd54e8_27 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9192bddd54e8_27 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9192bddd54e8_27]
example : check_9192bddd54e8_27 "任何组织或者个人" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_9192bddd54e8_27 "任何组织或者个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_9192bddd54e8_27 "未列入" true true false (fun _ => true) = none := by decide
example : check_9192bddd54e8_27 "任何组织或者个人" true true true (fun _ => true) = none := by decide
example : check_9192bddd54e8_27 "任何组织或者个人" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
