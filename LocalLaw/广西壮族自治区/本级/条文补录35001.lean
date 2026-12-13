import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十八条（节选）　变更、解除
同一事项中的两类活动记录
-/
def activityPair_666f3d3ea3ae_18 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "变更", fact i "解除")
theorem rule_666f3d3ea3ae_18 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_666f3d3ea3ae_18 i r = (some true, some true) ↔
      r i "变更" = some true ∧ r i "解除" = some true := by simp [activityPair_666f3d3ea3ae_18]
example : activityPair_666f3d3ea3ae_18 2 (fun n k => some (n == 2 && (k == "变更" || k == "解除"))) =
    (some true, some true) := by decide
example : activityPair_666f3d3ea3ae_18 2 (fun n k => some ((n == 2 && k == "变更") || (n == 3 && k == "解除"))) =
    (some true, some false) := by decide
example : activityPair_666f3d3ea3ae_18 2 (fun _ k => if k == "解除" then some true else none) =
    (none, some true) := by decide

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十一条（节选）　侮辱、诽谤
同一事项中的两类活动记录
-/
def activityPair_ee0877faad2f_61 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "侮辱", fact i "诽谤")
theorem rule_ee0877faad2f_61 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_ee0877faad2f_61 i r = (some true, some true) ↔
      r i "侮辱" = some true ∧ r i "诽谤" = some true := by simp [activityPair_ee0877faad2f_61]
example : activityPair_ee0877faad2f_61 2 (fun n k => some (n == 2 && (k == "侮辱" || k == "诽谤"))) =
    (some true, some true) := by decide
example : activityPair_ee0877faad2f_61 2 (fun n k => some ((n == 2 && k == "侮辱") || (n == 3 && k == "诽谤"))) =
    (some true, some false) := by decide
example : activityPair_ee0877faad2f_61 2 (fun _ k => if k == "诽谤" then some true else none) =
    (none, some true) := by decide

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第八条（节选）　开发和经营
同一事项中的两类活动记录
-/
def activityPair_9dd09d1d19e5_8 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "开发", fact i "经营")
theorem rule_9dd09d1d19e5_8 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_9dd09d1d19e5_8 i r = (some true, some true) ↔
      r i "开发" = some true ∧ r i "经营" = some true := by simp [activityPair_9dd09d1d19e5_8]
example : activityPair_9dd09d1d19e5_8 2 (fun n k => some (n == 2 && (k == "开发" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_9dd09d1d19e5_8 2 (fun n k => some ((n == 2 && k == "开发") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_9dd09d1d19e5_8 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
