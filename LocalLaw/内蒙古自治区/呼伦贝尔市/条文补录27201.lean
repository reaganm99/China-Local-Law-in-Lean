import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第六十条（节选）　苏木乡镇人民政府、嘎查村（居）民委员会应当
明示义务主体与共同条件
-/
def subjects_23f7c63f326b_60 : List String := ["苏木乡镇人民政府、嘎查村（居）民委员会"]
def check_23f7c63f326b_60 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_23f7c63f326b_60 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "苏木乡镇人民政府、嘎查村（居）民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_23f7c63f326b_60 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_23f7c63f326b_60 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_23f7c63f326b_60 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_23f7c63f326b_60]
example : check_23f7c63f326b_60 "苏木乡镇人民政府、嘎查村（居）民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_23f7c63f326b_60 "苏木乡镇人民政府、嘎查村（居）民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_23f7c63f326b_60 "未列入" true true false (fun _ => true) = none := by decide
example : check_23f7c63f326b_60 "苏木乡镇人民政府、嘎查村（居）民委员会" true true true (fun _ => true) = none := by decide
example : check_23f7c63f326b_60 "苏木乡镇人民政府、嘎查村（居）民委员会" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
