import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第十八条（节选）　未经人民警察许可
许可、同意及未获批准的前提
-/
def decisionStatus_c081b77cdcfa_18 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "人民警察" "许可" = some false)
theorem rule_c081b77cdcfa_18 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "人民警察" "许可" = none) : decisionStatus_c081b77cdcfa_18 i r = false := by simp [decisionStatus_c081b77cdcfa_18, h]
example : decisionStatus_c081b77cdcfa_18 3 (fun i s k =>
    if i == 3 && s == "人民警察" && k == "许可" then some false else none) = true := by decide
example : decisionStatus_c081b77cdcfa_18 3 (fun _ _ _ => some true) = false := by decide
example : decisionStatus_c081b77cdcfa_18 3 (fun _ _ _ => none) = false := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十五条（节选）　未经许可
许可、同意及未获批准的前提
-/
def decisionStatus_0bb85db506d1_35 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "许可" = some false)
theorem rule_0bb85db506d1_35 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "许可" = none) : decisionStatus_0bb85db506d1_35 i r = false := by simp [decisionStatus_0bb85db506d1_35, h]
example : decisionStatus_0bb85db506d1_35 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "许可" then some false else none) = true := by decide
example : decisionStatus_0bb85db506d1_35 3 (fun _ _ _ => some true) = false := by decide
example : decisionStatus_0bb85db506d1_35 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
