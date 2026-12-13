import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第四十二条（节选）　代表资格审查委员会负责对补选的本届人民代表大会代表和当选的下届人民代表大会代表的资格进行审查
明示办理主体与职责范围
-/
def subjects_2cc02d9c2927_42 : List String := ["代表资格审查委员会"]
def check_2cc02d9c2927_42 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2cc02d9c2927_42 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "代表资格审查委员会负责对补选的本届人民代表大会代表和当选的下届人民代表大会代表的资格进行审查" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_2cc02d9c2927_42 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2cc02d9c2927_42 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2cc02d9c2927_42 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2cc02d9c2927_42]
example : check_2cc02d9c2927_42 "代表资格审查委员会" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_2cc02d9c2927_42 "代表资格审查委员会" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_2cc02d9c2927_42 "未列入" true true false (fun _ => true) = none := by decide
example : check_2cc02d9c2927_42 "代表资格审查委员会" true true true (fun _ => true) = none := by decide
example : check_2cc02d9c2927_42 "代表资格审查委员会" false true false (fun _ => true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十九条（节选）　地名主管部门负责对所有地名标志的设置管护情况进行监督检查
明示办理主体与职责范围
-/
def subjects_0397479e945d_29 : List String := ["地名主管部门"]
def check_0397479e945d_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0397479e945d_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "地名主管部门负责对所有地名标志的设置管护情况进行监督检查" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_0397479e945d_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0397479e945d_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0397479e945d_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0397479e945d_29]
example : check_0397479e945d_29 "地名主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_0397479e945d_29 "地名主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_0397479e945d_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_0397479e945d_29 "地名主管部门" true true true (fun _ => true) = none := by decide
example : check_0397479e945d_29 "地名主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
