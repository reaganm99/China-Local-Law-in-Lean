import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十七条（节选）　变更和解除
同一事项中的两类活动记录
-/
def activityPair_0cffaca70271_17 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "变更", fact i "解除")
theorem rule_0cffaca70271_17 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_0cffaca70271_17 i r = (some true, some true) ↔
      r i "变更" = some true ∧ r i "解除" = some true := by simp [activityPair_0cffaca70271_17]
example : activityPair_0cffaca70271_17 2 (fun n k => some (n == 2 && (k == "变更" || k == "解除"))) =
    (some true, some true) := by decide
example : activityPair_0cffaca70271_17 2 (fun n k => some ((n == 2 && k == "变更") || (n == 3 && k == "解除"))) =
    (some true, some false) := by decide
example : activityPair_0cffaca70271_17 2 (fun _ k => if k == "解除" then some true else none) =
    (none, some true) := by decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第二十六条（节选）　建设、保护
同一事项中的两类活动记录
-/
def activityPair_2a1f5f75a109_26 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "建设", fact i "保护")
theorem rule_2a1f5f75a109_26 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_2a1f5f75a109_26 i r = (some true, some true) ↔
      r i "建设" = some true ∧ r i "保护" = some true := by simp [activityPair_2a1f5f75a109_26]
example : activityPair_2a1f5f75a109_26 2 (fun n k => some (n == 2 && (k == "建设" || k == "保护"))) =
    (some true, some true) := by decide
example : activityPair_2a1f5f75a109_26 2 (fun n k => some ((n == 2 && k == "建设") || (n == 3 && k == "保护"))) =
    (some true, some false) := by decide
example : activityPair_2a1f5f75a109_26 2 (fun _ k => if k == "保护" then some true else none) =
    (none, some true) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十条（节选）　勘察、设计
同一事项中的两类活动记录
-/
def activityPair_9f542fa7761f_20 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "勘察", fact i "设计")
theorem rule_9f542fa7761f_20 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_9f542fa7761f_20 i r = (some true, some true) ↔
      r i "勘察" = some true ∧ r i "设计" = some true := by simp [activityPair_9f542fa7761f_20]
example : activityPair_9f542fa7761f_20 2 (fun n k => some (n == 2 && (k == "勘察" || k == "设计"))) =
    (some true, some true) := by decide
example : activityPair_9f542fa7761f_20 2 (fun n k => some ((n == 2 && k == "勘察") || (n == 3 && k == "设计"))) =
    (some true, some false) := by decide
example : activityPair_9f542fa7761f_20 2 (fun _ k => if k == "设计" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
