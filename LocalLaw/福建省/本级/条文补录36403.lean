import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第六条（节选）　自愿申请加入工会
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_397580c0f0a6_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "申请加入工会" && verified e "自愿" == some true
theorem rule_397580c0f0a6_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_397580c0f0a6_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "申请加入工会" ∧ v e "自愿" = some true := by
  simp [qualifiedEvent_397580c0f0a6_6, and_assoc]
example : qualifiedEvent_397580c0f0a6_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "申请加入工会")
    (fun _ k => some (k == "自愿")) = true := by decide
example : qualifiedEvent_397580c0f0a6_6 5 [1,2] (fun e _ => e == 1) (fun _ => "申请加入工会")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_397580c0f0a6_6 5 [1] (fun _ _ => true) (fun _ => "申请加入工会") (fun _ _ => none) = false := by decide

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三十九条（节选）　免费乘坐
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_1b7ae0a399a8_39 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "乘坐" && verified e "免费" == some true
theorem rule_1b7ae0a399a8_39 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_1b7ae0a399a8_39 i [e] b a v = true ↔
      b e i = true ∧ a e = "乘坐" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_1b7ae0a399a8_39, and_assoc]
example : qualifiedEvent_1b7ae0a399a8_39 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "乘坐")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_1b7ae0a399a8_39 5 [1,2] (fun e _ => e == 1) (fun _ => "乘坐")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_1b7ae0a399a8_39 5 [1] (fun _ _ => true) (fun _ => "乘坐") (fun _ _ => none) = false := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十七条（节选）　严格管理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_536d3066d874_17 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "严格" == some true
theorem rule_536d3066d874_17 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_536d3066d874_17 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_536d3066d874_17, and_assoc]
example : qualifiedEvent_536d3066d874_17 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_536d3066d874_17 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_536d3066d874_17 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十六条（节选）　严格管理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_25d68d00f837_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "严格" == some true
theorem rule_25d68d00f837_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_25d68d00f837_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_25d68d00f837_16, and_assoc]
example : qualifiedEvent_25d68d00f837_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_25d68d00f837_16 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_25d68d00f837_16 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
