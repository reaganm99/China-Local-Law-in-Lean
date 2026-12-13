import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十六条（节选）　经发言人审核
许可、同意及未获批准的前提
-/
def decisionStatus_6c4c3da238b9_26 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "发言人" "审核" = some true)
theorem rule_6c4c3da238b9_26 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "发言人" "审核" = none) : decisionStatus_6c4c3da238b9_26 i r = false := by simp [decisionStatus_6c4c3da238b9_26, h]
example : decisionStatus_6c4c3da238b9_26 3 (fun i s k =>
    if i == 3 && s == "发言人" && k == "审核" then some true else none) = true := by decide
example : decisionStatus_6c4c3da238b9_26 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_6c4c3da238b9_26 3 (fun _ _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十六条（节选）　经批准
许可、同意及未获批准的前提
-/
def decisionStatus_99c123dc9228_16 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "批准" = some true)
theorem rule_99c123dc9228_16 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "批准" = none) : decisionStatus_99c123dc9228_16 i r = false := by simp [decisionStatus_99c123dc9228_16, h]
example : decisionStatus_99c123dc9228_16 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_99c123dc9228_16 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_99c123dc9228_16 3 (fun _ _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十七条（节选）　经批准
许可、同意及未获批准的前提
-/
def decisionStatus_99c123dc9228_17 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "批准" = some true)
theorem rule_99c123dc9228_17 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "批准" = none) : decisionStatus_99c123dc9228_17 i r = false := by simp [decisionStatus_99c123dc9228_17, h]
example : decisionStatus_99c123dc9228_17 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_99c123dc9228_17 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_99c123dc9228_17 3 (fun _ _ _ => none) = false := by decide

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第十九条（节选）　未经批准
许可、同意及未获批准的前提
-/
def decisionStatus_120c656d809b_19 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "批准" = some false)
theorem rule_120c656d809b_19 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "批准" = none) : decisionStatus_120c656d809b_19 i r = false := by simp [decisionStatus_120c656d809b_19, h]
example : decisionStatus_120c656d809b_19 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "批准" then some false else none) = true := by decide
example : decisionStatus_120c656d809b_19 3 (fun _ _ _ => some true) = false := by decide
example : decisionStatus_120c656d809b_19 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
