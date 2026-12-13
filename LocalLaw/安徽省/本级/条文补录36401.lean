import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十四条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_bf5cddcf6d71_34 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_bf5cddcf6d71_34 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_bf5cddcf6d71_34 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_bf5cddcf6d71_34, and_assoc]
example : qualifiedEvent_bf5cddcf6d71_34 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_bf5cddcf6d71_34 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_bf5cddcf6d71_34 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第十一条（节选）　依法批准
办理行为及其法定或书面要求
-/
def qualifiedEvent_9f8569187095_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "批准" && verified e "依法" == some true
theorem rule_9f8569187095_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9f8569187095_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "批准" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_9f8569187095_11, and_assoc]
example : qualifiedEvent_9f8569187095_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "批准")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_9f8569187095_11 5 [1,2] (fun e _ => e == 1) (fun _ => "批准")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9f8569187095_11 5 [1] (fun _ _ => true) (fun _ => "批准") (fun _ _ => none) = false := by decide

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第三十条（节选）　依法认定
办理行为及其法定或书面要求
-/
def qualifiedEvent_69948308459d_30 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "认定" && verified e "依法" == some true
theorem rule_69948308459d_30 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_69948308459d_30 i [e] b a v = true ↔
      b e i = true ∧ a e = "认定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_69948308459d_30, and_assoc]
example : qualifiedEvent_69948308459d_30 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "认定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_69948308459d_30 5 [1,2] (fun e _ => e == 1) (fun _ => "认定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_69948308459d_30 5 [1] (fun _ _ => true) (fun _ => "认定") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
