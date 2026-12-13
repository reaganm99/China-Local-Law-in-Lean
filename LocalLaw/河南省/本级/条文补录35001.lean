import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三十四条（节选）　变更、终止
同一事项中的两类活动记录
-/
def activityPair_c61d383ebe2d_34 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "变更", fact i "终止")
theorem rule_c61d383ebe2d_34 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_c61d383ebe2d_34 i r = (some true, some true) ↔
      r i "变更" = some true ∧ r i "终止" = some true := by simp [activityPair_c61d383ebe2d_34]
example : activityPair_c61d383ebe2d_34 2 (fun n k => some (n == 2 && (k == "变更" || k == "终止"))) =
    (some true, some true) := by decide
example : activityPair_c61d383ebe2d_34 2 (fun n k => some ((n == 2 && k == "变更") || (n == 3 && k == "终止"))) =
    (some true, some false) := by decide
example : activityPair_c61d383ebe2d_34 2 (fun _ k => if k == "终止" then some true else none) =
    (none, some true) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第十条（节选）　指导和督促
同一事项中的两类活动记录
-/
def activityPair_0534e4eb8b9b_10 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "指导", fact i "督促")
theorem rule_0534e4eb8b9b_10 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_0534e4eb8b9b_10 i r = (some true, some true) ↔
      r i "指导" = some true ∧ r i "督促" = some true := by simp [activityPair_0534e4eb8b9b_10]
example : activityPair_0534e4eb8b9b_10 2 (fun n k => some (n == 2 && (k == "指导" || k == "督促"))) =
    (some true, some true) := by decide
example : activityPair_0534e4eb8b9b_10 2 (fun n k => some ((n == 2 && k == "指导") || (n == 3 && k == "督促"))) =
    (some true, some false) := by decide
example : activityPair_0534e4eb8b9b_10 2 (fun _ k => if k == "督促" then some true else none) =
    (none, some true) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第四十四条（节选）　设计、建设
同一事项中的两类活动记录
-/
def activityPair_c2668f00ea28_44 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "设计", fact i "建设")
theorem rule_c2668f00ea28_44 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_c2668f00ea28_44 i r = (some true, some true) ↔
      r i "设计" = some true ∧ r i "建设" = some true := by simp [activityPair_c2668f00ea28_44]
example : activityPair_c2668f00ea28_44 2 (fun n k => some (n == 2 && (k == "设计" || k == "建设"))) =
    (some true, some true) := by decide
example : activityPair_c2668f00ea28_44 2 (fun n k => some ((n == 2 && k == "设计") || (n == 3 && k == "建设"))) =
    (some true, some false) := by decide
example : activityPair_c2668f00ea28_44 2 (fun _ k => if k == "建设" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
