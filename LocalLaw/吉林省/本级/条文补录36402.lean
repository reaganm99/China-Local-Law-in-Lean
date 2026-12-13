import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十三条（节选）　统一制定
办事时间与组织方式的限定
-/
def qualifiedEvent_4837add5bd72_33 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "制定" && verified e "统一" == some true
theorem rule_4837add5bd72_33 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4837add5bd72_33 i [e] b a v = true ↔
      b e i = true ∧ a e = "制定" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_4837add5bd72_33, and_assoc]
example : qualifiedEvent_4837add5bd72_33 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "制定")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_4837add5bd72_33 5 [1,2] (fun e _ => e == 1) (fun _ => "制定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4837add5bd72_33 5 [1] (fun _ _ => true) (fun _ => "制定") (fun _ _ => none) = false := by decide

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十五条（节选）　统一管理
办事时间与组织方式的限定
-/
def qualifiedEvent_28637dc7c46c_15 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "统一" == some true
theorem rule_28637dc7c46c_15 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_28637dc7c46c_15 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_28637dc7c46c_15, and_assoc]
example : qualifiedEvent_28637dc7c46c_15 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_28637dc7c46c_15 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_28637dc7c46c_15 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
