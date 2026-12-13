import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二十九条（节选）　生产、经营
同一事项中的两类活动记录
-/
def activityPair_8eac5d407c67_29 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "生产", fact i "经营")
theorem rule_8eac5d407c67_29 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_8eac5d407c67_29 i r = (some true, some true) ↔
      r i "生产" = some true ∧ r i "经营" = some true := by simp [activityPair_8eac5d407c67_29]
example : activityPair_8eac5d407c67_29 2 (fun n k => some (n == 2 && (k == "生产" || k == "经营"))) =
    (some true, some true) := by decide
example : activityPair_8eac5d407c67_29 2 (fun n k => some ((n == 2 && k == "生产") || (n == 3 && k == "经营"))) =
    (some true, some false) := by decide
example : activityPair_8eac5d407c67_29 2 (fun _ k => if k == "经营" then some true else none) =
    (none, some true) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十三条（节选）　伪造、冒用
同一事项中的两类活动记录
-/
def activityPair_60ca16bfb4cf_33 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "伪造", fact i "冒用")
theorem rule_60ca16bfb4cf_33 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_60ca16bfb4cf_33 i r = (some true, some true) ↔
      r i "伪造" = some true ∧ r i "冒用" = some true := by simp [activityPair_60ca16bfb4cf_33]
example : activityPair_60ca16bfb4cf_33 2 (fun n k => some (n == 2 && (k == "伪造" || k == "冒用"))) =
    (some true, some true) := by decide
example : activityPair_60ca16bfb4cf_33 2 (fun n k => some ((n == 2 && k == "伪造") || (n == 3 && k == "冒用"))) =
    (some true, some false) := by decide
example : activityPair_60ca16bfb4cf_33 2 (fun _ k => if k == "冒用" then some true else none) =
    (none, some true) := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第三十八条（节选）　指导、监督
同一事项中的两类活动记录
-/
def activityPair_ff0f08617738_38 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "指导", fact i "监督")
theorem rule_ff0f08617738_38 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_ff0f08617738_38 i r = (some true, some true) ↔
      r i "指导" = some true ∧ r i "监督" = some true := by simp [activityPair_ff0f08617738_38]
example : activityPair_ff0f08617738_38 2 (fun n k => some (n == 2 && (k == "指导" || k == "监督"))) =
    (some true, some true) := by decide
example : activityPair_ff0f08617738_38 2 (fun n k => some ((n == 2 && k == "指导") || (n == 3 && k == "监督"))) =
    (some true, some false) := by decide
example : activityPair_ff0f08617738_38 2 (fun _ k => if k == "监督" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
