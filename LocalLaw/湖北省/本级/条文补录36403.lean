import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十条（节选）　定期检查
办事时间与组织方式的限定
-/
def qualifiedEvent_55aa4e3a1c75_10 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "检查" && verified e "定期" == some true
theorem rule_55aa4e3a1c75_10 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_55aa4e3a1c75_10 i [e] b a v = true ↔
      b e i = true ∧ a e = "检查" ∧ v e "定期" = some true := by
  simp [qualifiedEvent_55aa4e3a1c75_10, and_assoc]
example : qualifiedEvent_55aa4e3a1c75_10 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "检查")
    (fun _ k => some (k == "定期")) = true := by decide
example : qualifiedEvent_55aa4e3a1c75_10 5 [1,2] (fun e _ => e == 1) (fun _ => "检查")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_55aa4e3a1c75_10 5 [1] (fun _ _ => true) (fun _ => "检查") (fun _ _ => none) = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第九条（节选）　统一培训
办事时间与组织方式的限定
-/
def qualifiedEvent_0a42eeb04ecb_9 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "培训" && verified e "统一" == some true
theorem rule_0a42eeb04ecb_9 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_0a42eeb04ecb_9 i [e] b a v = true ↔
      b e i = true ∧ a e = "培训" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_0a42eeb04ecb_9, and_assoc]
example : qualifiedEvent_0a42eeb04ecb_9 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "培训")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_0a42eeb04ecb_9 5 [1,2] (fun e _ => e == 1) (fun _ => "培训")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_0a42eeb04ecb_9 5 [1] (fun _ _ => true) (fun _ => "培训") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
