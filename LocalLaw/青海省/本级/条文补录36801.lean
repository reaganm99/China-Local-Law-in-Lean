import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第十二条（节选）　经登记
许可、同意及未获批准的前提
-/
def decisionStatus_4379b9a28128_12 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "登记" = some true)
theorem rule_4379b9a28128_12 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "登记" = none) : decisionStatus_4379b9a28128_12 i r = false := by simp [decisionStatus_4379b9a28128_12, h]
example : decisionStatus_4379b9a28128_12 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "登记" then some true else none) = true := by decide
example : decisionStatus_4379b9a28128_12 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_4379b9a28128_12 3 (fun _ _ _ => none) = false := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第三条（节选）　经批准
许可、同意及未获批准的前提
-/
def decisionStatus_af9bf155eacf_3 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "批准" = some true)
theorem rule_af9bf155eacf_3 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "批准" = none) : decisionStatus_af9bf155eacf_3 i r = false := by simp [decisionStatus_af9bf155eacf_3, h]
example : decisionStatus_af9bf155eacf_3 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_af9bf155eacf_3 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_af9bf155eacf_3 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
