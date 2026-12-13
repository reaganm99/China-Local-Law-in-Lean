import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第十九条（节选）　办理房屋所有权初始登记
报批和提交手续的对象
-/
def requestedStep_ce545c71258e_19 (i : Nat) (log : Nat → String → String → List String) : Bool :=
  (log i "原条所指办理主体" "办理").contains "房屋所有权初始登记"
theorem rule_ce545c71258e_19 (i : Nat) (r : Nat → String → String → List String) :
    requestedStep_ce545c71258e_19 i r = true ↔ "房屋所有权初始登记" ∈ r i "原条所指办理主体" "办理" := by simp [requestedStep_ce545c71258e_19]
example : requestedStep_ce545c71258e_19 1 (fun i n t => if i == 1 && n == "原条所指办理主体" && t == "办理" then ["房屋所有权初始登记"] else []) = true := by decide
example : requestedStep_ce545c71258e_19 2 (fun i _ _ => if i == 1 then ["房屋所有权初始登记"] else []) = false := by decide
example : requestedStep_ce545c71258e_19 1 (fun _ _ _ => []) = false := by decide

end LocalLaw.Supplement
