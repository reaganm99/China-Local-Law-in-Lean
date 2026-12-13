import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四十六条（节选）　鼓励、引导
同一事项中的两类活动记录
-/
def activityPair_662daf1c56b6_46 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "鼓励", fact i "引导")
theorem rule_662daf1c56b6_46 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_662daf1c56b6_46 i r = (some true, some true) ↔
      r i "鼓励" = some true ∧ r i "引导" = some true := by simp [activityPair_662daf1c56b6_46]
example : activityPair_662daf1c56b6_46 2 (fun n k => some (n == 2 && (k == "鼓励" || k == "引导"))) =
    (some true, some true) := by decide
example : activityPair_662daf1c56b6_46 2 (fun n k => some ((n == 2 && k == "鼓励") || (n == 3 && k == "引导"))) =
    (some true, some false) := by decide
example : activityPair_662daf1c56b6_46 2 (fun _ k => if k == "引导" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
