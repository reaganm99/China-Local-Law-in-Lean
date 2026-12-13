import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第四十三条（节选）　讨论、决定
同一事项中的两类活动记录
-/
def activityPair_896b435b3e96_43 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "讨论", fact i "决定")
theorem rule_896b435b3e96_43 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_896b435b3e96_43 i r = (some true, some true) ↔
      r i "讨论" = some true ∧ r i "决定" = some true := by simp [activityPair_896b435b3e96_43]
example : activityPair_896b435b3e96_43 2 (fun n k => some (n == 2 && (k == "讨论" || k == "决定"))) =
    (some true, some true) := by decide
example : activityPair_896b435b3e96_43 2 (fun n k => some ((n == 2 && k == "讨论") || (n == 3 && k == "决定"))) =
    (some true, some false) := by decide
example : activityPair_896b435b3e96_43 2 (fun _ k => if k == "决定" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
