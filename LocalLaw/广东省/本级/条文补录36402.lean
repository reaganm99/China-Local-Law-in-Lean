import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第二十三条（节选）　自主决定
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_4726bd58a5b3_23 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "决定" && verified e "自主" == some true
theorem rule_4726bd58a5b3_23 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4726bd58a5b3_23 i [e] b a v = true ↔
      b e i = true ∧ a e = "决定" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_4726bd58a5b3_23, and_assoc]
example : qualifiedEvent_4726bd58a5b3_23 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "决定")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_4726bd58a5b3_23 5 [1,2] (fun e _ => e == 1) (fun _ => "决定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4726bd58a5b3_23 5 [1] (fun _ _ => true) (fun _ => "决定") (fun _ _ => none) = false := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第五条（节选）　自主经营
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_b412aa7e86aa_5 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "经营" && verified e "自主" == some true
theorem rule_b412aa7e86aa_5 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_b412aa7e86aa_5 i [e] b a v = true ↔
      b e i = true ∧ a e = "经营" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_b412aa7e86aa_5, and_assoc]
example : qualifiedEvent_b412aa7e86aa_5 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "经营")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_b412aa7e86aa_5 5 [1,2] (fun e _ => e == 1) (fun _ => "经营")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_b412aa7e86aa_5 5 [1] (fun _ _ => true) (fun _ => "经营") (fun _ _ => none) = false := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十九条（节选）　优先办理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_f33edbcd2fa9_29 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "办理" && verified e "优先" == some true
theorem rule_f33edbcd2fa9_29 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f33edbcd2fa9_29 i [e] b a v = true ↔
      b e i = true ∧ a e = "办理" ∧ v e "优先" = some true := by
  simp [qualifiedEvent_f33edbcd2fa9_29, and_assoc]
example : qualifiedEvent_f33edbcd2fa9_29 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "办理")
    (fun _ k => some (k == "优先")) = true := by decide
example : qualifiedEvent_f33edbcd2fa9_29 5 [1,2] (fun e _ => e == 1) (fun _ => "办理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f33edbcd2fa9_29 5 [1] (fun _ _ => true) (fun _ => "办理") (fun _ _ => none) = false := by decide

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三十四条（节选）　优先认定
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_f0bfc5e30677_34 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "认定" && verified e "优先" == some true
theorem rule_f0bfc5e30677_34 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f0bfc5e30677_34 i [e] b a v = true ↔
      b e i = true ∧ a e = "认定" ∧ v e "优先" = some true := by
  simp [qualifiedEvent_f0bfc5e30677_34, and_assoc]
example : qualifiedEvent_f0bfc5e30677_34 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "认定")
    (fun _ k => some (k == "优先")) = true := by decide
example : qualifiedEvent_f0bfc5e30677_34 5 [1,2] (fun e _ => e == 1) (fun _ => "认定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f0bfc5e30677_34 5 [1] (fun _ _ => true) (fun _ => "认定") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
