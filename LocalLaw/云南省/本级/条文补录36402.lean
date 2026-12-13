import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第七条（节选）　依法组建
办理行为及其法定或书面要求
-/
def qualifiedEvent_bbc689f75d0d_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组建" && verified e "依法" == some true
theorem rule_bbc689f75d0d_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_bbc689f75d0d_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "组建" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_bbc689f75d0d_7, and_assoc]
example : qualifiedEvent_bbc689f75d0d_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组建")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_bbc689f75d0d_7 5 [1,2] (fun e _ => e == 1) (fun _ => "组建")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_bbc689f75d0d_7 5 [1] (fun _ _ => true) (fun _ => "组建") (fun _ _ => none) = false := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十一条（节选）　依法领取
办理行为及其法定或书面要求
-/
def qualifiedEvent_7c834a18e29e_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "领取" && verified e "依法" == some true
theorem rule_7c834a18e29e_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7c834a18e29e_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "领取" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_7c834a18e29e_11, and_assoc]
example : qualifiedEvent_7c834a18e29e_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "领取")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_7c834a18e29e_11 5 [1,2] (fun e _ => e == 1) (fun _ => "领取")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7c834a18e29e_11 5 [1] (fun _ _ => true) (fun _ => "领取") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
