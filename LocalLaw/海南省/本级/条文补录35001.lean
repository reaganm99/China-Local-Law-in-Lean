import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第十七条（节选）　涂改、伪造
同一事项中的两类活动记录
-/
def activityPair_6ac0902661c9_17 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "涂改", fact i "伪造")
theorem rule_6ac0902661c9_17 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_6ac0902661c9_17 i r = (some true, some true) ↔
      r i "涂改" = some true ∧ r i "伪造" = some true := by simp [activityPair_6ac0902661c9_17]
example : activityPair_6ac0902661c9_17 2 (fun n k => some (n == 2 && (k == "涂改" || k == "伪造"))) =
    (some true, some true) := by decide
example : activityPair_6ac0902661c9_17 2 (fun n k => some ((n == 2 && k == "涂改") || (n == 3 && k == "伪造"))) =
    (some true, some false) := by decide
example : activityPair_6ac0902661c9_17 2 (fun _ k => if k == "伪造" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
