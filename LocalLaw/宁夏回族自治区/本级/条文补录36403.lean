import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第八条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_3e211e1dfab8_8 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_3e211e1dfab8_8 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3e211e1dfab8_8 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3e211e1dfab8_8, and_assoc]
example : qualifiedEvent_3e211e1dfab8_8 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3e211e1dfab8_8 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3e211e1dfab8_8 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十五条（节选）　依法享有
办理行为及其法定或书面要求
-/
def qualifiedEvent_a37e4e8b3cfc_25 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "享有" && verified e "依法" == some true
theorem rule_a37e4e8b3cfc_25 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a37e4e8b3cfc_25 i [e] b a v = true ↔
      b e i = true ∧ a e = "享有" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_a37e4e8b3cfc_25, and_assoc]
example : qualifiedEvent_a37e4e8b3cfc_25 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "享有")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_a37e4e8b3cfc_25 5 [1,2] (fun e _ => e == 1) (fun _ => "享有")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a37e4e8b3cfc_25 5 [1] (fun _ _ => true) (fun _ => "享有") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
