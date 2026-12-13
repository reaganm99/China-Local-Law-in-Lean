import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第五十二条（节选）　优先组织
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_5ece0de69ede_52 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组织" && verified e "优先" == some true
theorem rule_5ece0de69ede_52 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_5ece0de69ede_52 i [e] b a v = true ↔
      b e i = true ∧ a e = "组织" ∧ v e "优先" = some true := by
  simp [qualifiedEvent_5ece0de69ede_52, and_assoc]
example : qualifiedEvent_5ece0de69ede_52 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组织")
    (fun _ k => some (k == "优先")) = true := by decide
example : qualifiedEvent_5ece0de69ede_52 5 [1,2] (fun e _ => e == 1) (fun _ => "组织")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_5ece0de69ede_52 5 [1] (fun _ _ => true) (fun _ => "组织") (fun _ _ => none) = false := by decide

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第二十六条（节选）　自愿实施紧急救援
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_6d56e5c5938b_26 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "实施紧急救援" && verified e "自愿" == some true
theorem rule_6d56e5c5938b_26 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_6d56e5c5938b_26 i [e] b a v = true ↔
      b e i = true ∧ a e = "实施紧急救援" ∧ v e "自愿" = some true := by
  simp [qualifiedEvent_6d56e5c5938b_26, and_assoc]
example : qualifiedEvent_6d56e5c5938b_26 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "实施紧急救援")
    (fun _ k => some (k == "自愿")) = true := by decide
example : qualifiedEvent_6d56e5c5938b_26 5 [1,2] (fun e _ => e == 1) (fun _ => "实施紧急救援")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_6d56e5c5938b_26 5 [1] (fun _ _ => true) (fun _ => "实施紧急救援") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
