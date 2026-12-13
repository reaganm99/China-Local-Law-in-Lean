import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四十一条（节选）　城乡规划、文物、住房和城乡建设、城市管理执法主管部门可以
行使选择权的主体范围
-/
def subjects_9134ee6f3886_41 : List String := ["城乡规划、文物、住房和城乡建设、城市管理执法主管部门"]
def check_9134ee6f3886_41 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9134ee6f3886_41 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "城乡规划、文物、住房和城乡建设、城市管理执法主管部门可以" then "已作选择" else "未作选择")
  else none
theorem rule_9134ee6f3886_41 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9134ee6f3886_41 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9134ee6f3886_41 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9134ee6f3886_41]
example : check_9134ee6f3886_41 "城乡规划、文物、住房和城乡建设、城市管理执法主管部门" true true false (fun _ => true) = some "已作选择" := by decide
example : check_9134ee6f3886_41 "城乡规划、文物、住房和城乡建设、城市管理执法主管部门" true true false (fun _ => false) = some "未作选择" := by decide
example : check_9134ee6f3886_41 "未列入" true true false (fun _ => true) = none := by decide
example : check_9134ee6f3886_41 "城乡规划、文物、住房和城乡建设、城市管理执法主管部门" true true true (fun _ => true) = none := by decide
example : check_9134ee6f3886_41 "城乡规划、文物、住房和城乡建设、城市管理执法主管部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
