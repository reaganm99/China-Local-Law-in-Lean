import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第二十一条（节选）　严格管理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_0534e4eb8b9b_21 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "严格" == some true
theorem rule_0534e4eb8b9b_21 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_0534e4eb8b9b_21 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_0534e4eb8b9b_21, and_assoc]
example : qualifiedEvent_0534e4eb8b9b_21 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_0534e4eb8b9b_21 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_0534e4eb8b9b_21 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十五条（节选）　自愿捐献
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_ac54bbdeaf28_25 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "捐献" && verified e "自愿" == some true
theorem rule_ac54bbdeaf28_25 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_ac54bbdeaf28_25 i [e] b a v = true ↔
      b e i = true ∧ a e = "捐献" ∧ v e "自愿" = some true := by
  simp [qualifiedEvent_ac54bbdeaf28_25, and_assoc]
example : qualifiedEvent_ac54bbdeaf28_25 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "捐献")
    (fun _ k => some (k == "自愿")) = true := by decide
example : qualifiedEvent_ac54bbdeaf28_25 5 [1,2] (fun e _ => e == 1) (fun _ => "捐献")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_ac54bbdeaf28_25 5 [1] (fun _ _ => true) (fun _ => "捐献") (fun _ _ => none) = false := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第四十九条（节选）　如实说明
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_a3d89c95c867_49 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "说明" && verified e "如实" == some true
theorem rule_a3d89c95c867_49 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a3d89c95c867_49 i [e] b a v = true ↔
      b e i = true ∧ a e = "说明" ∧ v e "如实" = some true := by
  simp [qualifiedEvent_a3d89c95c867_49, and_assoc]
example : qualifiedEvent_a3d89c95c867_49 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "说明")
    (fun _ k => some (k == "如实")) = true := by decide
example : qualifiedEvent_a3d89c95c867_49 5 [1,2] (fun e _ => e == 1) (fun _ => "说明")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a3d89c95c867_49 5 [1] (fun _ _ => true) (fun _ => "说明") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
