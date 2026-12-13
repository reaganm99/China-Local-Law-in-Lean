import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第九条（节选）　经过单位领导批准
许可、同意及未获批准的前提
-/
def decisionStatus_fab5dfd5c1aa_9 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "单位领导" "批准" = some true)
theorem rule_fab5dfd5c1aa_9 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "单位领导" "批准" = none) : decisionStatus_fab5dfd5c1aa_9 i r = false := by simp [decisionStatus_fab5dfd5c1aa_9, h]
example : decisionStatus_fab5dfd5c1aa_9 3 (fun i s k =>
    if i == 3 && s == "单位领导" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_fab5dfd5c1aa_9 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_fab5dfd5c1aa_9 3 (fun _ _ _ => none) = false := by decide

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三条（节选）　经国家批准
许可、同意及未获批准的前提
-/
def decisionStatus_39e54b726faf_3 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "国家" "批准" = some true)
theorem rule_39e54b726faf_3 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "国家" "批准" = none) : decisionStatus_39e54b726faf_3 i r = false := by simp [decisionStatus_39e54b726faf_3, h]
example : decisionStatus_39e54b726faf_3 3 (fun i s k =>
    if i == 3 && s == "国家" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_39e54b726faf_3 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_39e54b726faf_3 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
