import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十二条（节选）　统一收取服务费用
办事时间与组织方式的限定
-/
def qualifiedEvent_fa60f12b1b44_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "收取服务费用" && verified e "统一" == some true
theorem rule_fa60f12b1b44_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_fa60f12b1b44_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "收取服务费用" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_fa60f12b1b44_12, and_assoc]
example : qualifiedEvent_fa60f12b1b44_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "收取服务费用")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_fa60f12b1b44_12 5 [1,2] (fun e _ => e == 1) (fun _ => "收取服务费用")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_fa60f12b1b44_12 5 [1] (fun _ _ => true) (fun _ => "收取服务费用") (fun _ _ => none) = false := by decide

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第十三条（节选）　集中受理
办事时间与组织方式的限定
-/
def qualifiedEvent_30b9508c6962_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "受理" && verified e "集中" == some true
theorem rule_30b9508c6962_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_30b9508c6962_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "受理" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_30b9508c6962_13, and_assoc]
example : qualifiedEvent_30b9508c6962_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "受理")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_30b9508c6962_13 5 [1,2] (fun e _ => e == 1) (fun _ => "受理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_30b9508c6962_13 5 [1] (fun _ _ => true) (fun _ => "受理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
