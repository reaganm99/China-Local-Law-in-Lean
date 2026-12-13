import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十五条（节选）　直接选举
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_2661f2031802_35 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选举" && verified e "直接" == some true
theorem rule_2661f2031802_35 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_2661f2031802_35 i [e] b a v = true ↔
      b e i = true ∧ a e = "选举" ∧ v e "直接" = some true := by
  simp [qualifiedEvent_2661f2031802_35, and_assoc]
example : qualifiedEvent_2661f2031802_35 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选举")
    (fun _ k => some (k == "直接")) = true := by decide
example : qualifiedEvent_2661f2031802_35 5 [1,2] (fun e _ => e == 1) (fun _ => "选举")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_2661f2031802_35 5 [1] (fun _ _ => true) (fun _ => "选举") (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十六条（节选）　共同享有
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_9305dbd0e8f0_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "享有" && verified e "共同" == some true
theorem rule_9305dbd0e8f0_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9305dbd0e8f0_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "享有" ∧ v e "共同" = some true := by
  simp [qualifiedEvent_9305dbd0e8f0_16, and_assoc]
example : qualifiedEvent_9305dbd0e8f0_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "享有")
    (fun _ k => some (k == "共同")) = true := by decide
example : qualifiedEvent_9305dbd0e8f0_16 5 [1,2] (fun e _ => e == 1) (fun _ => "享有")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9305dbd0e8f0_16 5 [1] (fun _ _ => true) (fun _ => "享有") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
