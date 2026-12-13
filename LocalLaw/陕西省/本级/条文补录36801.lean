import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第二十二条（节选）　经批准
许可、同意及未获批准的前提
-/
def decisionStatus_828322b7f24b_22 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "批准" = some true)
theorem rule_828322b7f24b_22 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "批准" = none) : decisionStatus_828322b7f24b_22 i r = false := by simp [decisionStatus_828322b7f24b_22, h]
example : decisionStatus_828322b7f24b_22 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_828322b7f24b_22 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_828322b7f24b_22 3 (fun _ _ _ => none) = false := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二十四条（节选）　未经许可
许可、同意及未获批准的前提
-/
def decisionStatus_7b73e7fdc556_24 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "许可" = some false)
theorem rule_7b73e7fdc556_24 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "许可" = none) : decisionStatus_7b73e7fdc556_24 i r = false := by simp [decisionStatus_7b73e7fdc556_24, h]
example : decisionStatus_7b73e7fdc556_24 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "许可" then some false else none) = true := by decide
example : decisionStatus_7b73e7fdc556_24 3 (fun _ _ _ => some true) = false := by decide
example : decisionStatus_7b73e7fdc556_24 3 (fun _ _ _ => none) = false := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十六条（节选）　经登记
许可、同意及未获批准的前提
-/
def decisionStatus_9aa1d2537adf_16 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "登记" = some true)
theorem rule_9aa1d2537adf_16 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "登记" = none) : decisionStatus_9aa1d2537adf_16 i r = false := by simp [decisionStatus_9aa1d2537adf_16, h]
example : decisionStatus_9aa1d2537adf_16 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "登记" then some true else none) = true := by decide
example : decisionStatus_9aa1d2537adf_16 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_9aa1d2537adf_16 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
