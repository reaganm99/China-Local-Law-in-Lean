import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二十七条（节选）　严格管理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_8b7aaf407bf8_27 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "严格" == some true
theorem rule_8b7aaf407bf8_27 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_8b7aaf407bf8_27 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_8b7aaf407bf8_27, and_assoc]
example : qualifiedEvent_8b7aaf407bf8_27 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_8b7aaf407bf8_27 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_8b7aaf407bf8_27 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
