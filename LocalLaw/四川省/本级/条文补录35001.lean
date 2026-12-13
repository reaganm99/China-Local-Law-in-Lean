import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第五十二条（节选）　建设、保护
同一事项中的两类活动记录
-/
def activityPair_a918762fe453_52 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "建设", fact i "保护")
theorem rule_a918762fe453_52 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_a918762fe453_52 i r = (some true, some true) ↔
      r i "建设" = some true ∧ r i "保护" = some true := by simp [activityPair_a918762fe453_52]
example : activityPair_a918762fe453_52 2 (fun n k => some (n == 2 && (k == "建设" || k == "保护"))) =
    (some true, some true) := by decide
example : activityPair_a918762fe453_52 2 (fun n k => some ((n == 2 && k == "建设") || (n == 3 && k == "保护"))) =
    (some true, some false) := by decide
example : activityPair_a918762fe453_52 2 (fun _ k => if k == "保护" then some true else none) =
    (none, some true) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十八条（节选）　经营和使用
同一事项中的两类活动记录
-/
def activityPair_d25c6b33b03c_28 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "经营", fact i "使用")
theorem rule_d25c6b33b03c_28 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_d25c6b33b03c_28 i r = (some true, some true) ↔
      r i "经营" = some true ∧ r i "使用" = some true := by simp [activityPair_d25c6b33b03c_28]
example : activityPair_d25c6b33b03c_28 2 (fun n k => some (n == 2 && (k == "经营" || k == "使用"))) =
    (some true, some true) := by decide
example : activityPair_d25c6b33b03c_28 2 (fun n k => some ((n == 2 && k == "经营") || (n == 3 && k == "使用"))) =
    (some true, some false) := by decide
example : activityPair_d25c6b33b03c_28 2 (fun _ k => if k == "使用" then some true else none) =
    (none, some true) := by decide

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二十八条（节选）　管理和服务
同一事项中的两类活动记录
-/
def activityPair_1cce285f864f_28 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "管理", fact i "服务")
theorem rule_1cce285f864f_28 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_1cce285f864f_28 i r = (some true, some true) ↔
      r i "管理" = some true ∧ r i "服务" = some true := by simp [activityPair_1cce285f864f_28]
example : activityPair_1cce285f864f_28 2 (fun n k => some (n == 2 && (k == "管理" || k == "服务"))) =
    (some true, some true) := by decide
example : activityPair_1cce285f864f_28 2 (fun n k => some ((n == 2 && k == "管理") || (n == 3 && k == "服务"))) =
    (some true, some false) := by decide
example : activityPair_1cce285f864f_28 2 (fun _ k => if k == "服务" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
