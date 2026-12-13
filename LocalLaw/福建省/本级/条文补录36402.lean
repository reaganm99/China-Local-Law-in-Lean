import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十八条（节选）　及时报告
办事时间与组织方式的限定
-/
def qualifiedEvent_d3a595e3c30e_28 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "报告" && verified e "及时" == some true
theorem rule_d3a595e3c30e_28 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_d3a595e3c30e_28 i [e] b a v = true ↔
      b e i = true ∧ a e = "报告" ∧ v e "及时" = some true := by
  simp [qualifiedEvent_d3a595e3c30e_28, and_assoc]
example : qualifiedEvent_d3a595e3c30e_28 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "报告")
    (fun _ k => some (k == "及时")) = true := by decide
example : qualifiedEvent_d3a595e3c30e_28 5 [1,2] (fun e _ => e == 1) (fun _ => "报告")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_d3a595e3c30e_28 5 [1] (fun _ _ => true) (fun _ => "报告") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
