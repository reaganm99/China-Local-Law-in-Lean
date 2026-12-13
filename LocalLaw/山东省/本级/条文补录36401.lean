import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十三条（节选）　同时划定
办事时间与组织方式的限定
-/
def qualifiedEvent_09fa367ed826_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划定" && verified e "同时" == some true
theorem rule_09fa367ed826_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_09fa367ed826_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "划定" ∧ v e "同时" = some true := by
  simp [qualifiedEvent_09fa367ed826_13, and_assoc]
example : qualifiedEvent_09fa367ed826_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划定")
    (fun _ k => some (k == "同时")) = true := by decide
example : qualifiedEvent_09fa367ed826_13 5 [1,2] (fun e _ => e == 1) (fun _ => "划定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_09fa367ed826_13 5 [1] (fun _ _ => true) (fun _ => "划定") (fun _ _ => none) = false := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第二十一条（节选）　统一印制
办事时间与组织方式的限定
-/
def qualifiedEvent_f5adfa62d31a_21 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "印制" && verified e "统一" == some true
theorem rule_f5adfa62d31a_21 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f5adfa62d31a_21 i [e] b a v = true ↔
      b e i = true ∧ a e = "印制" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_f5adfa62d31a_21, and_assoc]
example : qualifiedEvent_f5adfa62d31a_21 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "印制")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_f5adfa62d31a_21 5 [1,2] (fun e _ => e == 1) (fun _ => "印制")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f5adfa62d31a_21 5 [1] (fun _ _ => true) (fun _ => "印制") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
