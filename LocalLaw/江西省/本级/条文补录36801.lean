import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十四条（节选）　经省农业农村部门认定后
先行手续与后续事项的时间顺序
-/
def orderedStep_57b3eac4a48f_24 (i now : Nat) (stamp : Nat → String → String → Option Nat) : Bool :=
  match stamp i "省农业农村部门" "认定" with
  | some atStep => decide (atStep < now)
  | none => false
theorem rule_57b3eac4a48f_24 (i t : Nat) (s : Nat → String → String → Option Nat) (h : s i "省农业农村部门" "认定" = some t) :
    orderedStep_57b3eac4a48f_24 i t s = false := by simp [orderedStep_57b3eac4a48f_24, h]
example : orderedStep_57b3eac4a48f_24 2 6 (fun _ _ _ => some 5) = true := by decide
example : orderedStep_57b3eac4a48f_24 2 5 (fun _ _ _ => some 5) = false := by decide
example : orderedStep_57b3eac4a48f_24 2 6 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
