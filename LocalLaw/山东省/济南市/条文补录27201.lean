import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文节选
第七条（节选）　市、区县气象主管机构应当
明示义务主体与共同条件
-/
def subjects_db1af6d6b201_7 : List String := ["市、区县气象主管机构"]
def check_db1af6d6b201_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_db1af6d6b201_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区县气象主管机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_db1af6d6b201_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_db1af6d6b201_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_db1af6d6b201_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_db1af6d6b201_7]
example : check_db1af6d6b201_7 "市、区县气象主管机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_db1af6d6b201_7 "市、区县气象主管机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_db1af6d6b201_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_db1af6d6b201_7 "市、区县气象主管机构" true true true (fun _ => true) = none := by decide
example : check_db1af6d6b201_7 "市、区县气象主管机构" false true false (fun _ => true) = none := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十二条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_d8558067ceb3_32 : List String := ["单位", "个人"]
def check_d8558067ceb3_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d8558067ceb3_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_d8558067ceb3_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d8558067ceb3_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d8558067ceb3_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d8558067ceb3_32]
example : check_d8558067ceb3_32 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_d8558067ceb3_32 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_d8558067ceb3_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_d8558067ceb3_32 "单位" true true true (fun _ => true) = none := by decide
example : check_d8558067ceb3_32 "单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
