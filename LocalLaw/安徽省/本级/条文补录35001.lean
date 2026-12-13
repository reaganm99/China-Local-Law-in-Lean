import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第四条（节选）　听取和审议
同一事项中的两类活动记录
-/
def activityPair_00c214b84e8b_4 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "听取", fact i "审议")
theorem rule_00c214b84e8b_4 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_00c214b84e8b_4 i r = (some true, some true) ↔
      r i "听取" = some true ∧ r i "审议" = some true := by simp [activityPair_00c214b84e8b_4]
example : activityPair_00c214b84e8b_4 2 (fun n k => some (n == 2 && (k == "听取" || k == "审议"))) =
    (some true, some true) := by decide
example : activityPair_00c214b84e8b_4 2 (fun n k => some ((n == 2 && k == "听取") || (n == 3 && k == "审议"))) =
    (some true, some false) := by decide
example : activityPair_00c214b84e8b_4 2 (fun _ k => if k == "审议" then some true else none) =
    (none, some true) := by decide

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十一条（节选）　规划和建设
同一事项中的两类活动记录
-/
def activityPair_7e7f5cd456b2_41 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "规划", fact i "建设")
theorem rule_7e7f5cd456b2_41 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_7e7f5cd456b2_41 i r = (some true, some true) ↔
      r i "规划" = some true ∧ r i "建设" = some true := by simp [activityPair_7e7f5cd456b2_41]
example : activityPair_7e7f5cd456b2_41 2 (fun n k => some (n == 2 && (k == "规划" || k == "建设"))) =
    (some true, some true) := by decide
example : activityPair_7e7f5cd456b2_41 2 (fun n k => some ((n == 2 && k == "规划") || (n == 3 && k == "建设"))) =
    (some true, some false) := by decide
example : activityPair_7e7f5cd456b2_41 2 (fun _ k => if k == "建设" then some true else none) =
    (none, some true) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十条（节选）　变更、解除
同一事项中的两类活动记录
-/
def activityPair_24e6fb19d3e7_10 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "变更", fact i "解除")
theorem rule_24e6fb19d3e7_10 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_24e6fb19d3e7_10 i r = (some true, some true) ↔
      r i "变更" = some true ∧ r i "解除" = some true := by simp [activityPair_24e6fb19d3e7_10]
example : activityPair_24e6fb19d3e7_10 2 (fun n k => some (n == 2 && (k == "变更" || k == "解除"))) =
    (some true, some true) := by decide
example : activityPair_24e6fb19d3e7_10 2 (fun n k => some ((n == 2 && k == "变更") || (n == 3 && k == "解除"))) =
    (some true, some false) := by decide
example : activityPair_24e6fb19d3e7_10 2 (fun _ k => if k == "解除" then some true else none) =
    (none, some true) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十八条（节选）　开发、利用
同一事项中的两类活动记录
-/
def activityPair_a5e857bb1b65_48 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "开发", fact i "利用")
theorem rule_a5e857bb1b65_48 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_a5e857bb1b65_48 i r = (some true, some true) ↔
      r i "开发" = some true ∧ r i "利用" = some true := by simp [activityPair_a5e857bb1b65_48]
example : activityPair_a5e857bb1b65_48 2 (fun n k => some (n == 2 && (k == "开发" || k == "利用"))) =
    (some true, some true) := by decide
example : activityPair_a5e857bb1b65_48 2 (fun n k => some ((n == 2 && k == "开发") || (n == 3 && k == "利用"))) =
    (some true, some false) := by decide
example : activityPair_a5e857bb1b65_48 2 (fun _ k => if k == "利用" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
