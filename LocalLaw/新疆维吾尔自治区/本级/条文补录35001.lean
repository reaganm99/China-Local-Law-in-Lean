import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十一条（节选）　听取和审议
同一事项中的两类活动记录
-/
def activityPair_f9fdba8a2601_31 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "听取", fact i "审议")
theorem rule_f9fdba8a2601_31 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_f9fdba8a2601_31 i r = (some true, some true) ↔
      r i "听取" = some true ∧ r i "审议" = some true := by simp [activityPair_f9fdba8a2601_31]
example : activityPair_f9fdba8a2601_31 2 (fun n k => some (n == 2 && (k == "听取" || k == "审议"))) =
    (some true, some true) := by decide
example : activityPair_f9fdba8a2601_31 2 (fun n k => some ((n == 2 && k == "听取") || (n == 3 && k == "审议"))) =
    (some true, some false) := by decide
example : activityPair_f9fdba8a2601_31 2 (fun _ k => if k == "审议" then some true else none) =
    (none, some true) := by decide

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第十一条（节选）　提出、审查
同一事项中的两类活动记录
-/
def activityPair_fcf4b47e77f3_11 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "提出", fact i "审查")
theorem rule_fcf4b47e77f3_11 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_fcf4b47e77f3_11 i r = (some true, some true) ↔
      r i "提出" = some true ∧ r i "审查" = some true := by simp [activityPair_fcf4b47e77f3_11]
example : activityPair_fcf4b47e77f3_11 2 (fun n k => some (n == 2 && (k == "提出" || k == "审查"))) =
    (some true, some true) := by decide
example : activityPair_fcf4b47e77f3_11 2 (fun n k => some ((n == 2 && k == "提出") || (n == 3 && k == "审查"))) =
    (some true, some false) := by decide
example : activityPair_fcf4b47e77f3_11 2 (fun _ k => if k == "审查" then some true else none) =
    (none, some true) := by decide

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第六条（节选）　协调、督促
同一事项中的两类活动记录
-/
def activityPair_5d58f533b518_6 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "协调", fact i "督促")
theorem rule_5d58f533b518_6 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_5d58f533b518_6 i r = (some true, some true) ↔
      r i "协调" = some true ∧ r i "督促" = some true := by simp [activityPair_5d58f533b518_6]
example : activityPair_5d58f533b518_6 2 (fun n k => some (n == 2 && (k == "协调" || k == "督促"))) =
    (some true, some true) := by decide
example : activityPair_5d58f533b518_6 2 (fun n k => some ((n == 2 && k == "协调") || (n == 3 && k == "督促"))) =
    (some true, some false) := by decide
example : activityPair_5d58f533b518_6 2 (fun _ k => if k == "督促" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
