import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第二十三条（节选）　自主选择
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_eb2e8e50a99c_23 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选择" && verified e "自主" == some true
theorem rule_eb2e8e50a99c_23 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_eb2e8e50a99c_23 i [e] b a v = true ↔
      b e i = true ∧ a e = "选择" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_eb2e8e50a99c_23, and_assoc]
example : qualifiedEvent_eb2e8e50a99c_23 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选择")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_eb2e8e50a99c_23 5 [1,2] (fun e _ => e == 1) (fun _ => "选择")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_eb2e8e50a99c_23 5 [1] (fun _ _ => true) (fun _ => "选择") (fun _ _ => none) = false := by decide

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二十五条（节选）　自主处置
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_1787c6279cac_25 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "处置" && verified e "自主" == some true
theorem rule_1787c6279cac_25 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_1787c6279cac_25 i [e] b a v = true ↔
      b e i = true ∧ a e = "处置" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_1787c6279cac_25, and_assoc]
example : qualifiedEvent_1787c6279cac_25 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "处置")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_1787c6279cac_25 5 [1,2] (fun e _ => e == 1) (fun _ => "处置")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_1787c6279cac_25 5 [1] (fun _ _ => true) (fun _ => "处置") (fun _ _ => none) = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第三十条（节选）　严格管理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_3c2745aeaba3_30 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "严格" == some true
theorem rule_3c2745aeaba3_30 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3c2745aeaba3_30 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_3c2745aeaba3_30, and_assoc]
example : qualifiedEvent_3c2745aeaba3_30 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_3c2745aeaba3_30 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3c2745aeaba3_30 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
