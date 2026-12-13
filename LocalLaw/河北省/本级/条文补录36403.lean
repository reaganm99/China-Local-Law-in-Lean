import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二十六条（节选）　集中组织
办事时间与组织方式的限定
-/
def qualifiedEvent_7b8bcce6671f_26 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组织" && verified e "集中" == some true
theorem rule_7b8bcce6671f_26 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7b8bcce6671f_26 i [e] b a v = true ↔
      b e i = true ∧ a e = "组织" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_7b8bcce6671f_26, and_assoc]
example : qualifiedEvent_7b8bcce6671f_26 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组织")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_7b8bcce6671f_26 5 [1,2] (fun e _ => e == 1) (fun _ => "组织")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7b8bcce6671f_26 5 [1] (fun _ _ => true) (fun _ => "组织") (fun _ _ => none) = false := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第七十条（节选）　联合建立
办事时间与组织方式的限定
-/
def qualifiedEvent_072129e34398_70 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "建立" && verified e "联合" == some true
theorem rule_072129e34398_70 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_072129e34398_70 i [e] b a v = true ↔
      b e i = true ∧ a e = "建立" ∧ v e "联合" = some true := by
  simp [qualifiedEvent_072129e34398_70, and_assoc]
example : qualifiedEvent_072129e34398_70 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "建立")
    (fun _ k => some (k == "联合")) = true := by decide
example : qualifiedEvent_072129e34398_70 5 [1,2] (fun e _ => e == 1) (fun _ => "建立")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_072129e34398_70 5 [1] (fun _ _ => true) (fun _ => "建立") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
