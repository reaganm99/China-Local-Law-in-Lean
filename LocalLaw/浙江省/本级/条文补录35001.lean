import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十八条（节选）　生产、销售
同一事项中的两类活动记录
-/
def activityPair_1b573c856149_18 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "生产", fact i "销售")
theorem rule_1b573c856149_18 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_1b573c856149_18 i r = (some true, some true) ↔
      r i "生产" = some true ∧ r i "销售" = some true := by simp [activityPair_1b573c856149_18]
example : activityPair_1b573c856149_18 2 (fun n k => some (n == 2 && (k == "生产" || k == "销售"))) =
    (some true, some true) := by decide
example : activityPair_1b573c856149_18 2 (fun n k => some ((n == 2 && k == "生产") || (n == 3 && k == "销售"))) =
    (some true, some false) := by decide
example : activityPair_1b573c856149_18 2 (fun _ k => if k == "销售" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
