import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二十条（节选）　变更、解除
同一事项中的两类活动记录
-/
def activityPair_872e9c994410_20 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "变更", fact i "解除")
theorem rule_872e9c994410_20 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_872e9c994410_20 i r = (some true, some true) ↔
      r i "变更" = some true ∧ r i "解除" = some true := by simp [activityPair_872e9c994410_20]
example : activityPair_872e9c994410_20 2 (fun n k => some (n == 2 && (k == "变更" || k == "解除"))) =
    (some true, some true) := by decide
example : activityPair_872e9c994410_20 2 (fun n k => some ((n == 2 && k == "变更") || (n == 3 && k == "解除"))) =
    (some true, some false) := by decide
example : activityPair_872e9c994410_20 2 (fun _ k => if k == "解除" then some true else none) =
    (none, some true) := by decide

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十三条（节选）　建立、完善
同一事项中的两类活动记录
-/
def activityPair_fab2807a45f4_13 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "建立", fact i "完善")
theorem rule_fab2807a45f4_13 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_fab2807a45f4_13 i r = (some true, some true) ↔
      r i "建立" = some true ∧ r i "完善" = some true := by simp [activityPair_fab2807a45f4_13]
example : activityPair_fab2807a45f4_13 2 (fun n k => some (n == 2 && (k == "建立" || k == "完善"))) =
    (some true, some true) := by decide
example : activityPair_fab2807a45f4_13 2 (fun n k => some ((n == 2 && k == "建立") || (n == 3 && k == "完善"))) =
    (some true, some false) := by decide
example : activityPair_fab2807a45f4_13 2 (fun _ k => if k == "完善" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
