import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十八条（节选）　举报、投诉
同一事项中的两类活动记录
-/
def activityPair_869b89dc5a13_18 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "举报", fact i "投诉")
theorem rule_869b89dc5a13_18 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_869b89dc5a13_18 i r = (some true, some true) ↔
      r i "举报" = some true ∧ r i "投诉" = some true := by simp [activityPair_869b89dc5a13_18]
example : activityPair_869b89dc5a13_18 2 (fun n k => some (n == 2 && (k == "举报" || k == "投诉"))) =
    (some true, some true) := by decide
example : activityPair_869b89dc5a13_18 2 (fun n k => some ((n == 2 && k == "举报") || (n == 3 && k == "投诉"))) =
    (some true, some false) := by decide
example : activityPair_869b89dc5a13_18 2 (fun _ k => if k == "投诉" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
