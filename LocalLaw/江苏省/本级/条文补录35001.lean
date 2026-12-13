import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第二十七条（节选）　侮辱、诽谤
同一事项中的两类活动记录
-/
def activityPair_140d761491b5_27 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "侮辱", fact i "诽谤")
theorem rule_140d761491b5_27 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_140d761491b5_27 i r = (some true, some true) ↔
      r i "侮辱" = some true ∧ r i "诽谤" = some true := by simp [activityPair_140d761491b5_27]
example : activityPair_140d761491b5_27 2 (fun n k => some (n == 2 && (k == "侮辱" || k == "诽谤"))) =
    (some true, some true) := by decide
example : activityPair_140d761491b5_27 2 (fun n k => some ((n == 2 && k == "侮辱") || (n == 3 && k == "诽谤"))) =
    (some true, some false) := by decide
example : activityPair_140d761491b5_27 2 (fun _ k => if k == "诽谤" then some true else none) =
    (none, some true) := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三条（节选）　侮辱、诽谤
同一事项中的两类活动记录
-/
def activityPair_dd8c7fba045f_3 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "侮辱", fact i "诽谤")
theorem rule_dd8c7fba045f_3 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_dd8c7fba045f_3 i r = (some true, some true) ↔
      r i "侮辱" = some true ∧ r i "诽谤" = some true := by simp [activityPair_dd8c7fba045f_3]
example : activityPair_dd8c7fba045f_3 2 (fun n k => some (n == 2 && (k == "侮辱" || k == "诽谤"))) =
    (some true, some true) := by decide
example : activityPair_dd8c7fba045f_3 2 (fun n k => some ((n == 2 && k == "侮辱") || (n == 3 && k == "诽谤"))) =
    (some true, some false) := by decide
example : activityPair_dd8c7fba045f_3 2 (fun _ k => if k == "诽谤" then some true else none) =
    (none, some true) := by decide

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十九条（节选）　听取和审议
同一事项中的两类活动记录
-/
def activityPair_b945cfbd49e3_39 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "听取", fact i "审议")
theorem rule_b945cfbd49e3_39 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_b945cfbd49e3_39 i r = (some true, some true) ↔
      r i "听取" = some true ∧ r i "审议" = some true := by simp [activityPair_b945cfbd49e3_39]
example : activityPair_b945cfbd49e3_39 2 (fun n k => some (n == 2 && (k == "听取" || k == "审议"))) =
    (some true, some true) := by decide
example : activityPair_b945cfbd49e3_39 2 (fun n k => some ((n == 2 && k == "听取") || (n == 3 && k == "审议"))) =
    (some true, some false) := by decide
example : activityPair_b945cfbd49e3_39 2 (fun _ k => if k == "审议" then some true else none) =
    (none, some true) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第九条（节选）　保护、开发
同一事项中的两类活动记录
-/
def activityPair_9ab3ca9b6267_9 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "保护", fact i "开发")
theorem rule_9ab3ca9b6267_9 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_9ab3ca9b6267_9 i r = (some true, some true) ↔
      r i "保护" = some true ∧ r i "开发" = some true := by simp [activityPair_9ab3ca9b6267_9]
example : activityPair_9ab3ca9b6267_9 2 (fun n k => some (n == 2 && (k == "保护" || k == "开发"))) =
    (some true, some true) := by decide
example : activityPair_9ab3ca9b6267_9 2 (fun n k => some ((n == 2 && k == "保护") || (n == 3 && k == "开发"))) =
    (some true, some false) := by decide
example : activityPair_9ab3ca9b6267_9 2 (fun _ k => if k == "开发" then some true else none) =
    (none, some true) := by decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十五条（节选）　鼓励和支持
同一事项中的两类活动记录
-/
def activityPair_62f02681b3e1_15 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "鼓励", fact i "支持")
theorem rule_62f02681b3e1_15 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_62f02681b3e1_15 i r = (some true, some true) ↔
      r i "鼓励" = some true ∧ r i "支持" = some true := by simp [activityPair_62f02681b3e1_15]
example : activityPair_62f02681b3e1_15 2 (fun n k => some (n == 2 && (k == "鼓励" || k == "支持"))) =
    (some true, some true) := by decide
example : activityPair_62f02681b3e1_15 2 (fun n k => some ((n == 2 && k == "鼓励") || (n == 3 && k == "支持"))) =
    (some true, some false) := by decide
example : activityPair_62f02681b3e1_15 2 (fun _ k => if k == "支持" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
