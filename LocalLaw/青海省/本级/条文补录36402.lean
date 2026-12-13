import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第二十七条（节选）　依法参加
办理行为及其法定或书面要求
-/
def qualifiedEvent_36f94840e319_27 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "参加" && verified e "依法" == some true
theorem rule_36f94840e319_27 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_36f94840e319_27 i [e] b a v = true ↔
      b e i = true ∧ a e = "参加" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_36f94840e319_27, and_assoc]
example : qualifiedEvent_36f94840e319_27 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "参加")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_36f94840e319_27 5 [1,2] (fun e _ => e == 1) (fun _ => "参加")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_36f94840e319_27 5 [1] (fun _ _ => true) (fun _ => "参加") (fun _ _ => none) = false := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五十三条（节选）　依法享受
办理行为及其法定或书面要求
-/
def qualifiedEvent_355d2b53d59e_53 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "享受" && verified e "依法" == some true
theorem rule_355d2b53d59e_53 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_355d2b53d59e_53 i [e] b a v = true ↔
      b e i = true ∧ a e = "享受" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_355d2b53d59e_53, and_assoc]
example : qualifiedEvent_355d2b53d59e_53 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "享受")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_355d2b53d59e_53 5 [1,2] (fun e _ => e == 1) (fun _ => "享受")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_355d2b53d59e_53 5 [1] (fun _ _ => true) (fun _ => "享受") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
