import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第二十一条（节选）　未经批准
许可、同意及未获批准的前提
-/
def decisionStatus_aa4864d0c08a_21 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "批准" = some false)
theorem rule_aa4864d0c08a_21 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "批准" = none) : decisionStatus_aa4864d0c08a_21 i r = false := by simp [decisionStatus_aa4864d0c08a_21, h]
example : decisionStatus_aa4864d0c08a_21 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "批准" then some false else none) = true := by decide
example : decisionStatus_aa4864d0c08a_21 3 (fun _ _ _ => some true) = false := by decide
example : decisionStatus_aa4864d0c08a_21 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
