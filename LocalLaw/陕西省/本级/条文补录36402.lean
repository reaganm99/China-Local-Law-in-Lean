import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三十五条（节选）　免费开放
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_bed25dc007e5_35 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开放" && verified e "免费" == some true
theorem rule_bed25dc007e5_35 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_bed25dc007e5_35 i [e] b a v = true ↔
      b e i = true ∧ a e = "开放" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_bed25dc007e5_35, and_assoc]
example : qualifiedEvent_bed25dc007e5_35 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开放")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_bed25dc007e5_35 5 [1,2] (fun e _ => e == 1) (fun _ => "开放")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_bed25dc007e5_35 5 [1] (fun _ _ => true) (fun _ => "开放") (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十四条（节选）　免费携带
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_bed25dc007e5_44 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "携带" && verified e "免费" == some true
theorem rule_bed25dc007e5_44 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_bed25dc007e5_44 i [e] b a v = true ↔
      b e i = true ∧ a e = "携带" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_bed25dc007e5_44, and_assoc]
example : qualifiedEvent_bed25dc007e5_44 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "携带")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_bed25dc007e5_44 5 [1,2] (fun e _ => e == 1) (fun _ => "携带")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_bed25dc007e5_44 5 [1] (fun _ _ => true) (fun _ => "携带") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
