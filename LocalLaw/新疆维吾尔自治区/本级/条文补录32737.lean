import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第十九条（节选）　平原天然林管护单位应当按照平原天然林保护规划，因地制宜地采取引洪灌溉、林中空地补植或者人工撒播、飞机播种等辅助育林措施，促进平原天然林的生长和恢复
明示义务主体与共同条件
-/
def subjects_4bcab60e3e1d_19 : List String := ["平原天然林管护单位"]
def check_4bcab60e3e1d_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4bcab60e3e1d_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "平原天然林管护单位应当按照平原天然林保护规划，因地制宜地采取引洪灌溉、林中空地补植或者人工撒播、飞机播种等辅助育林措施，促进平原天然林的生长和恢复" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4bcab60e3e1d_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4bcab60e3e1d_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4bcab60e3e1d_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4bcab60e3e1d_19]
example : check_4bcab60e3e1d_19 "平原天然林管护单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4bcab60e3e1d_19 "平原天然林管护单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4bcab60e3e1d_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_4bcab60e3e1d_19 "平原天然林管护单位" true true true (fun _ => true) = none := by decide
example : check_4bcab60e3e1d_19 "平原天然林管护单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
