import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第十三条（节选）　经学校或者其他教育机构同意
许可、同意及未获批准的前提
-/
def decisionStatus_ffca3d5b83f3_13 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "学校或者其他教育机构" "同意" = some true)
theorem rule_ffca3d5b83f3_13 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "学校或者其他教育机构" "同意" = none) : decisionStatus_ffca3d5b83f3_13 i r = false := by simp [decisionStatus_ffca3d5b83f3_13, h]
example : decisionStatus_ffca3d5b83f3_13 3 (fun i s k =>
    if i == 3 && s == "学校或者其他教育机构" && k == "同意" then some true else none) = true := by decide
example : decisionStatus_ffca3d5b83f3_13 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_ffca3d5b83f3_13 3 (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第八条（节选）　经资格认定
许可、同意及未获批准的前提
-/
def decisionStatus_a3bd5ca8520a_8 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "资格认定" = some true)
theorem rule_a3bd5ca8520a_8 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "资格认定" = none) : decisionStatus_a3bd5ca8520a_8 i r = false := by simp [decisionStatus_a3bd5ca8520a_8, h]
example : decisionStatus_a3bd5ca8520a_8 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "资格认定" then some true else none) = true := by decide
example : decisionStatus_a3bd5ca8520a_8 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_a3bd5ca8520a_8 3 (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第九条（节选）　经过资格认定
许可、同意及未获批准的前提
-/
def decisionStatus_a3bd5ca8520a_9 (i : Nat) (record : Nat → String → String → Option Bool) : Bool :=
  decide (record i "原条所指办理主体" "资格认定" = some true)
theorem rule_a3bd5ca8520a_9 (i : Nat) (r : Nat → String → String → Option Bool)
    (h : r i "原条所指办理主体" "资格认定" = none) : decisionStatus_a3bd5ca8520a_9 i r = false := by simp [decisionStatus_a3bd5ca8520a_9, h]
example : decisionStatus_a3bd5ca8520a_9 3 (fun i s k =>
    if i == 3 && s == "原条所指办理主体" && k == "资格认定" then some true else none) = true := by decide
example : decisionStatus_a3bd5ca8520a_9 3 (fun _ _ _ => some false) = false := by decide
example : decisionStatus_a3bd5ca8520a_9 3 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
