import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十八条（节选）　直接选举
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_9b97a36c3f65_38 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选举" && verified e "直接" == some true
theorem rule_9b97a36c3f65_38 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9b97a36c3f65_38 i [e] b a v = true ↔
      b e i = true ∧ a e = "选举" ∧ v e "直接" = some true := by
  simp [qualifiedEvent_9b97a36c3f65_38, and_assoc]
example : qualifiedEvent_9b97a36c3f65_38 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选举")
    (fun _ k => some (k == "直接")) = true := by decide
example : qualifiedEvent_9b97a36c3f65_38 5 [1,2] (fun e _ => e == 1) (fun _ => "选举")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9b97a36c3f65_38 5 [1] (fun _ _ => true) (fun _ => "选举") (fun _ _ => none) = false := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第三十二条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_4a0c77326696_32 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_4a0c77326696_32 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4a0c77326696_32 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_4a0c77326696_32, and_assoc]
example : qualifiedEvent_4a0c77326696_32 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_4a0c77326696_32 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4a0c77326696_32 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第三十八条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_4a0c77326696_38 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_4a0c77326696_38 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4a0c77326696_38 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_4a0c77326696_38, and_assoc]
example : qualifiedEvent_4a0c77326696_38 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_4a0c77326696_38 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4a0c77326696_38 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十条（节选）　优先保障
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_cb302f924219_20 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "保障" && verified e "优先" == some true
theorem rule_cb302f924219_20 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_cb302f924219_20 i [e] b a v = true ↔
      b e i = true ∧ a e = "保障" ∧ v e "优先" = some true := by
  simp [qualifiedEvent_cb302f924219_20, and_assoc]
example : qualifiedEvent_cb302f924219_20 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "保障")
    (fun _ k => some (k == "优先")) = true := by decide
example : qualifiedEvent_cb302f924219_20 5 [1,2] (fun e _ => e == 1) (fun _ => "保障")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_cb302f924219_20 5 [1] (fun _ _ => true) (fun _ => "保障") (fun _ _ => none) = false := by decide

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十四条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_92ee84967417_14 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_92ee84967417_14 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_92ee84967417_14 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_92ee84967417_14, and_assoc]
example : qualifiedEvent_92ee84967417_14 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_92ee84967417_14 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_92ee84967417_14 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第三十五条（节选）　免费进入
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_73df013f4bfe_35 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "进入" && verified e "免费" == some true
theorem rule_73df013f4bfe_35 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_73df013f4bfe_35 i [e] b a v = true ↔
      b e i = true ∧ a e = "进入" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_73df013f4bfe_35, and_assoc]
example : qualifiedEvent_73df013f4bfe_35 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "进入")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_73df013f4bfe_35 5 [1,2] (fun e _ => e == 1) (fun _ => "进入")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_73df013f4bfe_35 5 [1] (fun _ _ => true) (fun _ => "进入") (fun _ _ => none) = false := by decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第四十一条（节选）　免费提供
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_88d50fc3e043_41 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "提供" && verified e "免费" == some true
theorem rule_88d50fc3e043_41 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_88d50fc3e043_41 i [e] b a v = true ↔
      b e i = true ∧ a e = "提供" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_88d50fc3e043_41, and_assoc]
example : qualifiedEvent_88d50fc3e043_41 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "提供")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_88d50fc3e043_41 5 [1,2] (fun e _ => e == 1) (fun _ => "提供")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_88d50fc3e043_41 5 [1] (fun _ _ => true) (fun _ => "提供") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
