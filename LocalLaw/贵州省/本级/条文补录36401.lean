import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第十八条（节选）　联合开展
办事时间与组织方式的限定
-/
def qualifiedEvent_7fc973665ef2_18 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "联合" == some true
theorem rule_7fc973665ef2_18 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7fc973665ef2_18 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "联合" = some true := by
  simp [qualifiedEvent_7fc973665ef2_18, and_assoc]
example : qualifiedEvent_7fc973665ef2_18 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "联合")) = true := by decide
example : qualifiedEvent_7fc973665ef2_18 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7fc973665ef2_18 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十三条（节选）　集中受理
办事时间与组织方式的限定
-/
def qualifiedEvent_8c04426c8c57_23 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "受理" && verified e "集中" == some true
theorem rule_8c04426c8c57_23 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_8c04426c8c57_23 i [e] b a v = true ↔
      b e i = true ∧ a e = "受理" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_8c04426c8c57_23, and_assoc]
example : qualifiedEvent_8c04426c8c57_23 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "受理")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_8c04426c8c57_23 5 [1,2] (fun e _ => e == 1) (fun _ => "受理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_8c04426c8c57_23 5 [1] (fun _ _ => true) (fun _ => "受理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
