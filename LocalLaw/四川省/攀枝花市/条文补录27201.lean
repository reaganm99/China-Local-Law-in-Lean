import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第十一条（节选）　市、县（区）、乡（镇）人民政府应当
明示义务主体与共同条件
-/
def subjects_c23d817f35af_11 : List String := ["市、县（区）、乡（镇）人民政府"]
def check_c23d817f35af_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c23d817f35af_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（区）、乡（镇）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c23d817f35af_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c23d817f35af_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c23d817f35af_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c23d817f35af_11]
example : check_c23d817f35af_11 "市、县（区）、乡（镇）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c23d817f35af_11 "市、县（区）、乡（镇）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c23d817f35af_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_c23d817f35af_11 "市、县（区）、乡（镇）人民政府" true true true (fun _ => true) = none := by decide
example : check_c23d817f35af_11 "市、县（区）、乡（镇）人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
