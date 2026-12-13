import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十条（节选）　讨论和决定
同一事项中的两类活动记录
-/
def activityPair_d82efa15a255_20 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "讨论", fact i "决定")
theorem rule_d82efa15a255_20 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_d82efa15a255_20 i r = (some true, some true) ↔
      r i "讨论" = some true ∧ r i "决定" = some true := by simp [activityPair_d82efa15a255_20]
example : activityPair_d82efa15a255_20 2 (fun n k => some (n == 2 && (k == "讨论" || k == "决定"))) =
    (some true, some true) := by decide
example : activityPair_d82efa15a255_20 2 (fun n k => some ((n == 2 && k == "讨论") || (n == 3 && k == "决定"))) =
    (some true, some false) := by decide
example : activityPair_d82efa15a255_20 2 (fun _ k => if k == "决定" then some true else none) =
    (none, some true) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第七条（节选）　生产、经营
同一事项中的两类活动记录
-/
def activityPair_12ea15f0c5c4_7 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "生产", fact i "经营")
theorem rule_12ea15f0c5c4_7 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_12ea15f0c5c4_7 i r = (some true, some true) ↔
      r i "生产" = some true ∧ r i "经营" = some true := by simp [activityPair_12ea15f0c5c4_7]
example : activityPair_12ea15f0c5c4_7 2 (fun n k => some (n == 2 && (k == "生产" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_12ea15f0c5c4_7 2 (fun n k => some ((n == 2 && k == "生产") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_12ea15f0c5c4_7 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十九条（节选）　生产、经营
同一事项中的两类活动记录
-/
def activityPair_12ea15f0c5c4_39 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "生产", fact i "经营")
theorem rule_12ea15f0c5c4_39 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_12ea15f0c5c4_39 i r = (some true, some true) ↔
      r i "生产" = some true ∧ r i "经营" = some true := by simp [activityPair_12ea15f0c5c4_39]
example : activityPair_12ea15f0c5c4_39 2 (fun n k => some (n == 2 && (k == "生产" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_12ea15f0c5c4_39 2 (fun n k => some ((n == 2 && k == "生产") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_12ea15f0c5c4_39 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
