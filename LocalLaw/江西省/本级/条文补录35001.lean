import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第五条（节选）　生产和使用
同一事项中的两类活动记录
-/
def activityPair_5d2f0703a737_5 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "生产", fact i "使用")
theorem rule_5d2f0703a737_5 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_5d2f0703a737_5 i r = (some true, some true) ↔
      r i "生产" = some true ∧ r i "使用" = some true := by simp [activityPair_5d2f0703a737_5]
example : activityPair_5d2f0703a737_5 2 (fun n k => some (n == 2 && (k == "生产" || k == "使用"))) =
    (some true, some true) := by decide
example : activityPair_5d2f0703a737_5 2 (fun n k => some ((n == 2 && k == "生产") || (n == 3 && k == "使用"))) =
    (some true, some false) := by decide
example : activityPair_5d2f0703a737_5 2 (fun _ k => if k == "使用" then some true else none) =
    (none, some true) := by decide

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第十一条（节选）　提出、审查
同一事项中的两类活动记录
-/
def activityPair_414b86f3c3b1_11 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "提出", fact i "审查")
theorem rule_414b86f3c3b1_11 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_414b86f3c3b1_11 i r = (some true, some true) ↔
      r i "提出" = some true ∧ r i "审查" = some true := by simp [activityPair_414b86f3c3b1_11]
example : activityPair_414b86f3c3b1_11 2 (fun n k => some (n == 2 && (k == "提出" || k == "审查"))) =
    (some true, some true) := by decide
example : activityPair_414b86f3c3b1_11 2 (fun n k => some ((n == 2 && k == "提出") || (n == 3 && k == "审查"))) =
    (some true, some false) := by decide
example : activityPair_414b86f3c3b1_11 2 (fun _ k => if k == "审查" then some true else none) =
    (none, some true) := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十六条（节选）　侮辱、诽谤
同一事项中的两类活动记录
-/
def activityPair_406dceff1c4c_16 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "侮辱", fact i "诽谤")
theorem rule_406dceff1c4c_16 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_406dceff1c4c_16 i r = (some true, some true) ↔
      r i "侮辱" = some true ∧ r i "诽谤" = some true := by simp [activityPair_406dceff1c4c_16]
example : activityPair_406dceff1c4c_16 2 (fun n k => some (n == 2 && (k == "侮辱" || k == "诽谤"))) =
    (some true, some true) := by decide
example : activityPair_406dceff1c4c_16 2 (fun n k => some ((n == 2 && k == "侮辱") || (n == 3 && k == "诽谤"))) =
    (some true, some false) := by decide
example : activityPair_406dceff1c4c_16 2 (fun _ k => if k == "诽谤" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
