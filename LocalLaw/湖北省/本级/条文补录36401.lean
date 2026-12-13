import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十三条（节选）　严格划定
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_bed2130fce79_23 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划定" && verified e "严格" == some true
theorem rule_bed2130fce79_23 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_bed2130fce79_23 i [e] b a v = true ↔
      b e i = true ∧ a e = "划定" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_bed2130fce79_23, and_assoc]
example : qualifiedEvent_bed2130fce79_23 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划定")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_bed2130fce79_23 5 [1,2] (fun e _ => e == 1) (fun _ => "划定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_bed2130fce79_23 5 [1] (fun _ _ => true) (fun _ => "划定") (fun _ _ => none) = false := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三十八条（节选）　共同保护
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_c51764d30e3d_38 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "保护" && verified e "共同" == some true
theorem rule_c51764d30e3d_38 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_c51764d30e3d_38 i [e] b a v = true ↔
      b e i = true ∧ a e = "保护" ∧ v e "共同" = some true := by
  simp [qualifiedEvent_c51764d30e3d_38, and_assoc]
example : qualifiedEvent_c51764d30e3d_38 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "保护")
    (fun _ k => some (k == "共同")) = true := by decide
example : qualifiedEvent_c51764d30e3d_38 5 [1,2] (fun e _ => e == 1) (fun _ => "保护")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_c51764d30e3d_38 5 [1] (fun _ _ => true) (fun _ => "保护") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
