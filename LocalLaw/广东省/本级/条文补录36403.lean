import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第三十条（节选）　依法签订
办理行为及其法定或书面要求
-/
def qualifiedEvent_82befb60cb79_30 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "签订" && verified e "依法" == some true
theorem rule_82befb60cb79_30 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_82befb60cb79_30 i [e] b a v = true ↔
      b e i = true ∧ a e = "签订" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_82befb60cb79_30, and_assoc]
example : qualifiedEvent_82befb60cb79_30 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "签订")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_82befb60cb79_30 5 [1,2] (fun e _ => e == 1) (fun _ => "签订")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_82befb60cb79_30 5 [1] (fun _ _ => true) (fun _ => "签订") (fun _ _ => none) = false := by decide

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第三十五条（节选）　依法保障
办理行为及其法定或书面要求
-/
def qualifiedEvent_74e9b18dd9da_35 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "保障" && verified e "依法" == some true
theorem rule_74e9b18dd9da_35 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_74e9b18dd9da_35 i [e] b a v = true ↔
      b e i = true ∧ a e = "保障" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_74e9b18dd9da_35, and_assoc]
example : qualifiedEvent_74e9b18dd9da_35 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "保障")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_74e9b18dd9da_35 5 [1,2] (fun e _ => e == 1) (fun _ => "保障")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_74e9b18dd9da_35 5 [1] (fun _ _ => true) (fun _ => "保障") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
