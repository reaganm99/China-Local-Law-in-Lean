import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第七条（节选）　变更与终止
同一事项中的两类活动记录
-/
def activityPair_da28f18c756f_7 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "变更", fact i "终止")
theorem rule_da28f18c756f_7 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_da28f18c756f_7 i r = (some true, some true) ↔
      r i "变更" = some true ∧ r i "终止" = some true := by simp [activityPair_da28f18c756f_7]
example : activityPair_da28f18c756f_7 2 (fun n k => some (n == 2 && (k == "变更" || k == "终止"))) =
    (some true, some true) := by decide
example : activityPair_da28f18c756f_7 2 (fun n k => some ((n == 2 && k == "变更") || (n == 3 && k == "终止"))) =
    (some true, some false) := by decide
example : activityPair_da28f18c756f_7 2 (fun _ k => if k == "终止" then some true else none) =
    (none, some true) := by decide

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十七条（节选）　指导、协调
同一事项中的两类活动记录
-/
def activityPair_259f87002f4f_17 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "指导", fact i "协调")
theorem rule_259f87002f4f_17 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_259f87002f4f_17 i r = (some true, some true) ↔
      r i "指导" = some true ∧ r i "协调" = some true := by simp [activityPair_259f87002f4f_17]
example : activityPair_259f87002f4f_17 2 (fun n k => some (n == 2 && (k == "指导" || k == "协调"))) =
    (some true, some true) := by decide
example : activityPair_259f87002f4f_17 2 (fun n k => some ((n == 2 && k == "指导") || (n == 3 && k == "协调"))) =
    (some true, some false) := by decide
example : activityPair_259f87002f4f_17 2 (fun _ k => if k == "协调" then some true else none) =
    (none, some true) := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第十三条（节选）　侮辱、诽谤
同一事项中的两类活动记录
-/
def activityPair_97c81e100efc_13 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "侮辱", fact i "诽谤")
theorem rule_97c81e100efc_13 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_97c81e100efc_13 i r = (some true, some true) ↔
      r i "侮辱" = some true ∧ r i "诽谤" = some true := by simp [activityPair_97c81e100efc_13]
example : activityPair_97c81e100efc_13 2 (fun n k => some (n == 2 && (k == "侮辱" || k == "诽谤"))) =
    (some true, some true) := by decide
example : activityPair_97c81e100efc_13 2 (fun n k => some ((n == 2 && k == "侮辱") || (n == 3 && k == "诽谤"))) =
    (some true, some false) := by decide
example : activityPair_97c81e100efc_13 2 (fun _ k => if k == "诽谤" then some true else none) =
    (none, some true) := by decide

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三十八条（节选）　使用、经营
同一事项中的两类活动记录
-/
def activityPair_81e5af9cff7a_38 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "使用", fact i "经营")
theorem rule_81e5af9cff7a_38 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_81e5af9cff7a_38 i r = (some true, some true) ↔
      r i "使用" = some true ∧ r i "经营" = some true := by simp [activityPair_81e5af9cff7a_38]
example : activityPair_81e5af9cff7a_38 2 (fun n k => some (n == 2 && (k == "使用" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_81e5af9cff7a_38 2 (fun n k => some ((n == 2 && k == "使用") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_81e5af9cff7a_38 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第十四条（节选）　涂改、伪造
同一事项中的两类活动记录
-/
def activityPair_a3551adf0959_14 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "涂改", fact i "伪造")
theorem rule_a3551adf0959_14 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_a3551adf0959_14 i r = (some true, some true) ↔
      r i "涂改" = some true ∧ r i "伪造" = some true := by simp [activityPair_a3551adf0959_14]
example : activityPair_a3551adf0959_14 2 (fun n k => some (n == 2 && (k == "涂改" || k == "伪造"))) =
    (some true, some true) := by decide
example : activityPair_a3551adf0959_14 2 (fun n k => some ((n == 2 && k == "涂改") || (n == 3 && k == "伪造"))) =
    (some true, some false) := by decide
example : activityPair_a3551adf0959_14 2 (fun _ k => if k == "伪造" then some true else none) =
    (none, some true) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十七条（节选）　设计、施工
同一事项中的两类活动记录
-/
def activityPair_f7c97ebb36e0_17 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "设计", fact i "施工")
theorem rule_f7c97ebb36e0_17 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_f7c97ebb36e0_17 i r = (some true, some true) ↔
      r i "设计" = some true ∧ r i "施工" = some true := by simp [activityPair_f7c97ebb36e0_17]
example : activityPair_f7c97ebb36e0_17 2 (fun n k => some (n == 2 && (k == "设计" || k == "施工"))) =
    (some true, some true) := by decide
example : activityPair_f7c97ebb36e0_17 2 (fun n k => some ((n == 2 && k == "设计") || (n == 3 && k == "施工"))) =
    (some true, some false) := by decide
example : activityPair_f7c97ebb36e0_17 2 (fun _ k => if k == "施工" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
