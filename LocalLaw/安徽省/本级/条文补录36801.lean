import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第十八条（节选）　必须经国务院批准
许可、同意及未获批准的前提
-/
def decisionStatus_65c0a827f5db_18 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "国务院" "批准" = some true)
theorem rule_65c0a827f5db_18 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "国务院" "批准" = none) : decisionStatus_65c0a827f5db_18 i r = false := by simp [decisionStatus_65c0a827f5db_18, h]
example : decisionStatus_65c0a827f5db_18 3 (fun i s k =>
    if i == 3 && s == "国务院" && k == "批准" then some true else none) = true := by decide
example : decisionStatus_65c0a827f5db_18 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_65c0a827f5db_18 3 (fun _ _ _ => none) = false := by decide

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第二十七条（节选）　经国家或者省认定
许可、同意及未获批准的前提
-/
def decisionStatus_0eb8de38e23c_27 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "国家或者省" "认定" = some true)
theorem rule_0eb8de38e23c_27 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "国家或者省" "认定" = none) : decisionStatus_0eb8de38e23c_27 i r = false := by simp [decisionStatus_0eb8de38e23c_27, h]
example : decisionStatus_0eb8de38e23c_27 3 (fun i s k =>
    if i == 3 && s == "国家或者省" && k == "认定" then some true else none) = true := by decide
example : decisionStatus_0eb8de38e23c_27 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_0eb8de38e23c_27 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
