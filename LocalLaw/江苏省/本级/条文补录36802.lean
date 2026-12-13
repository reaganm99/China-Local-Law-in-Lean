import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第五十条（节选）　经相关部门核实后
先行手续与后续事项的时间顺序
-/
def orderedStep_1baaeea07f40_50 (i now : Nat) (stamp : Nat → String → String → Option Nat) : Bool :=
  match stamp i "相关部门" "核实" with
  | some atStep => decide (atStep < now)
  | none => false
theorem rule_1baaeea07f40_50 (i t : Nat) (s : Nat → String → String → Option Nat) (h : s i "相关部门" "核实" = some t) :
    orderedStep_1baaeea07f40_50 i t s = false := by simp [orderedStep_1baaeea07f40_50, h]
example : orderedStep_1baaeea07f40_50 2 6 (fun _ _ _ => some 5) = true := by decide
example : orderedStep_1baaeea07f40_50 2 5 (fun _ _ _ => some 5) = false := by decide
example : orderedStep_1baaeea07f40_50 2 6 (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
