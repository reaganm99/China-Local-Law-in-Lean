import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第七条（节选）　统一规划
办事时间与组织方式的限定
-/
def qualifiedEvent_eb04e487786f_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "规划" && verified e "统一" == some true
theorem rule_eb04e487786f_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_eb04e487786f_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "规划" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_eb04e487786f_7, and_assoc]
example : qualifiedEvent_eb04e487786f_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "规划")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_eb04e487786f_7 5 [1,2] (fun e _ => e == 1) (fun _ => "规划")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_eb04e487786f_7 5 [1] (fun _ _ => true) (fun _ => "规划") (fun _ _ => none) = false := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十四条（节选）　同时持有
办事时间与组织方式的限定
-/
def qualifiedEvent_b4a055744cc3_24 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "持有" && verified e "同时" == some true
theorem rule_b4a055744cc3_24 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_b4a055744cc3_24 i [e] b a v = true ↔
      b e i = true ∧ a e = "持有" ∧ v e "同时" = some true := by
  simp [qualifiedEvent_b4a055744cc3_24, and_assoc]
example : qualifiedEvent_b4a055744cc3_24 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "持有")
    (fun _ k => some (k == "同时")) = true := by decide
example : qualifiedEvent_b4a055744cc3_24 5 [1,2] (fun e _ => e == 1) (fun _ => "持有")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_b4a055744cc3_24 5 [1] (fun _ _ => true) (fun _ => "持有") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
