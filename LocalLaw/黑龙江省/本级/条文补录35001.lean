import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第九条（节选）　开发和经营
同一事项中的两类活动记录
-/
def activityPair_cd1a5c8936f2_9 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "开发", fact i "经营")
theorem rule_cd1a5c8936f2_9 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_cd1a5c8936f2_9 i r = (some true, some true) ↔
      r i "开发" = some true ∧ r i "经营" = some true := by simp [activityPair_cd1a5c8936f2_9]
example : activityPair_cd1a5c8936f2_9 2 (fun n k => some (n == 2 && (k == "开发" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_cd1a5c8936f2_9 2 (fun n k => some ((n == 2 && k == "开发") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_cd1a5c8936f2_9 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十九条（节选）　变更、解除
同一事项中的两类活动记录
-/
def activityPair_13379cd1c1cf_39 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "变更", fact i "解除")
theorem rule_13379cd1c1cf_39 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_13379cd1c1cf_39 i r = (some true, some true) ↔
      r i "变更" = some true ∧ r i "解除" = some true := by simp [activityPair_13379cd1c1cf_39]
example : activityPair_13379cd1c1cf_39 2 (fun n k => some (n == 2 && (k == "变更" || k == "解除"))) =
    (some true, some true) := by decide
example : activityPair_13379cd1c1cf_39 2 (fun n k => some ((n == 2 && k == "变更") || (n == 3 && k == "解除"))) =
    (some true, some false) := by decide
example : activityPair_13379cd1c1cf_39 2 (fun _ k => if k == "解除" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
