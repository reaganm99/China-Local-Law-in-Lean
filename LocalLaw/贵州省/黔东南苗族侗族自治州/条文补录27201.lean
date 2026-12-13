import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十八条（节选）　各级人民政府及有关单位、村（居）民委员会应当
明示义务主体与共同条件
-/
def subjects_1b92b0c33d88_28 : List String := ["各级人民政府及有关单位、村（居）民委员会"]
def check_1b92b0c33d88_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1b92b0c33d88_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及有关单位、村（居）民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1b92b0c33d88_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1b92b0c33d88_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1b92b0c33d88_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1b92b0c33d88_28]
example : check_1b92b0c33d88_28 "各级人民政府及有关单位、村（居）民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1b92b0c33d88_28 "各级人民政府及有关单位、村（居）民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1b92b0c33d88_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_1b92b0c33d88_28 "各级人民政府及有关单位、村（居）民委员会" true true true (fun _ => true) = none := by decide
example : check_1b92b0c33d88_28 "各级人民政府及有关单位、村（居）民委员会" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
