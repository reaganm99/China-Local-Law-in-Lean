import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第二十七条（节选）　直接从事
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_801b24a25628_27 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "从事" && verified e "直接" == some true
theorem rule_801b24a25628_27 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_801b24a25628_27 i [e] b a v = true ↔
      b e i = true ∧ a e = "从事" ∧ v e "直接" = some true := by
  simp [qualifiedEvent_801b24a25628_27, and_assoc]
example : qualifiedEvent_801b24a25628_27 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "从事")
    (fun _ k => some (k == "直接")) = true := by decide
example : qualifiedEvent_801b24a25628_27 5 [1,2] (fun e _ => e == 1) (fun _ => "从事")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_801b24a25628_27 5 [1] (fun _ _ => true) (fun _ => "从事") (fun _ _ => none) = false := by decide

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十五条（节选）　直接参与
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_6256590e2fc5_15 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "参与" && verified e "直接" == some true
theorem rule_6256590e2fc5_15 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_6256590e2fc5_15 i [e] b a v = true ↔
      b e i = true ∧ a e = "参与" ∧ v e "直接" = some true := by
  simp [qualifiedEvent_6256590e2fc5_15, and_assoc]
example : qualifiedEvent_6256590e2fc5_15 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "参与")
    (fun _ k => some (k == "直接")) = true := by decide
example : qualifiedEvent_6256590e2fc5_15 5 [1,2] (fun e _ => e == 1) (fun _ => "参与")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_6256590e2fc5_15 5 [1] (fun _ _ => true) (fun _ => "参与") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
