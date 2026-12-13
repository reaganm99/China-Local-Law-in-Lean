import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十三条（节选）　经登记
许可、同意及未获批准的前提
-/
def decisionStatus_82a48a07c49f_13 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "登记" = some true)
theorem rule_82a48a07c49f_13 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "登记" = none) : decisionStatus_82a48a07c49f_13 i r = false := by simp [decisionStatus_82a48a07c49f_13, h]
example : decisionStatus_82a48a07c49f_13 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "登记" then some true else none) = true := by decide
example : decisionStatus_82a48a07c49f_13 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_82a48a07c49f_13 3 (fun _ _ _ => none) = false := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二条（节选）　经国务院批准
许可、同意及未获批准的前提
-/
def decisionStatus_06a9b1e47c9b_2 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "国务院" "批准" = some true)
theorem rule_06a9b1e47c9b_2 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "国务院" "批准" = none) : decisionStatus_06a9b1e47c9b_2 i r = false := by simp [decisionStatus_06a9b1e47c9b_2, h]
example : decisionStatus_06a9b1e47c9b_2 3 (fun i s k =>
    if i == 3 && s == "国务院" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_06a9b1e47c9b_2 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_06a9b1e47c9b_2 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
