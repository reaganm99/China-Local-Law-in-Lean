import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第九条（节选）　经批准
许可、同意及未获批准的前提
-/
def decisionStatus_5f28983519d0_9 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "批准" = some true)
theorem rule_5f28983519d0_9 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "批准" = none) : decisionStatus_5f28983519d0_9 i r = false := by simp [decisionStatus_5f28983519d0_9, h]
example : decisionStatus_5f28983519d0_9 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_5f28983519d0_9 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_5f28983519d0_9 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
