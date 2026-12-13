import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十七条（节选）　报经有权部门批准
报批和提交手续的对象
-/
def requestedStep_09d692cefa33_17 (i : Nat) (log : Nat → String → String → List String) : Bool :=
  (log i "有权部门" "报请").contains "批准"
theorem rule_09d692cefa33_17 (i : Nat) (r : Nat → String → String → List String) :
    requestedStep_09d692cefa33_17 i r = true ↔ "批准" ∈ r i "有权部门" "报请" := by simp [requestedStep_09d692cefa33_17]
example : requestedStep_09d692cefa33_17 1 (fun i n t => if i == 1 && n == "有权部门" && t == "报请" then ["批准"] else []) = true := by decide
example : requestedStep_09d692cefa33_17 2 (fun i _ _ => if i == 1 then ["批准"] else []) = false := by decide
example : requestedStep_09d692cefa33_17 1 (fun _ _ _ => []) = false := by decide

end LocalLaw.Supplement
