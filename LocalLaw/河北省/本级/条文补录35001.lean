import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四十条（节选）　批准或者核准
选择表述中的任一活动记录
-/
def oneActivity_0713ee63705a_40 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool :=
  match fact i "批准", fact i "核准" with
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none
theorem rule_0713ee63705a_40 (i : Nat) (f : Nat → String → Option Bool) (h : f i "批准" = some true) :
    oneActivity_0713ee63705a_40 i f = some true := by simp [oneActivity_0713ee63705a_40, h]
example : oneActivity_0713ee63705a_40 3 (fun _ k => if k == "核准" then some true else none) = some true := by decide
example : oneActivity_0713ee63705a_40 3 (fun _ _ => some false) = some false := by decide
example : oneActivity_0713ee63705a_40 3 (fun _ k => if k == "批准" then some false else none) = none := by decide

end LocalLaw.Supplement
