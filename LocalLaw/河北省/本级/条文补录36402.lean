import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三条（节选）　严格保护
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_2d3df403292f_3 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "保护" && verified e "严格" == some true
theorem rule_2d3df403292f_3 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_2d3df403292f_3 i [e] b a v = true ↔
      b e i = true ∧ a e = "保护" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_2d3df403292f_3, and_assoc]
example : qualifiedEvent_2d3df403292f_3 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "保护")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_2d3df403292f_3 5 [1,2] (fun e _ => e == 1) (fun _ => "保护")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_2d3df403292f_3 5 [1] (fun _ _ => true) (fun _ => "保护") (fun _ _ => none) = false := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十六条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_72943cdb3206_46 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_72943cdb3206_46 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_72943cdb3206_46 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_72943cdb3206_46, and_assoc]
example : qualifiedEvent_72943cdb3206_46 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_72943cdb3206_46 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_72943cdb3206_46 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十三条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_16c5d607e5bb_43 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_16c5d607e5bb_43 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_16c5d607e5bb_43 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_16c5d607e5bb_43, and_assoc]
example : qualifiedEvent_16c5d607e5bb_43 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_16c5d607e5bb_43 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_16c5d607e5bb_43 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
