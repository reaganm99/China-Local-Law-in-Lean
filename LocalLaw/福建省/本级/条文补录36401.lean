import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第三条（节选）　依法保护
办理行为及其法定或书面要求
-/
def qualifiedEvent_1a48c0d79d73_3 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "保护" && verified e "依法" == some true
theorem rule_1a48c0d79d73_3 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_1a48c0d79d73_3 i [e] b a v = true ↔
      b e i = true ∧ a e = "保护" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_1a48c0d79d73_3, and_assoc]
example : qualifiedEvent_1a48c0d79d73_3 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "保护")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_1a48c0d79d73_3 5 [1,2] (fun e _ => e == 1) (fun _ => "保护")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_1a48c0d79d73_3 5 [1] (fun _ _ => true) (fun _ => "保护") (fun _ _ => none) = false := by decide

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第十一条（节选）　依法转让
办理行为及其法定或书面要求
-/
def qualifiedEvent_00e72ec6a4c3_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "转让" && verified e "依法" == some true
theorem rule_00e72ec6a4c3_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_00e72ec6a4c3_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "转让" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_00e72ec6a4c3_11, and_assoc]
example : qualifiedEvent_00e72ec6a4c3_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "转让")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_00e72ec6a4c3_11 5 [1,2] (fun e _ => e == 1) (fun _ => "转让")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_00e72ec6a4c3_11 5 [1] (fun _ _ => true) (fun _ => "转让") (fun _ _ => none) = false := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十三条（节选）　依法办理
办理行为及其法定或书面要求
-/
def qualifiedEvent_e799d3fb3980_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "办理" && verified e "依法" == some true
theorem rule_e799d3fb3980_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_e799d3fb3980_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "办理" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_e799d3fb3980_13, and_assoc]
example : qualifiedEvent_e799d3fb3980_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "办理")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_e799d3fb3980_13 5 [1,2] (fun e _ => e == 1) (fun _ => "办理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_e799d3fb3980_13 5 [1] (fun _ _ => true) (fun _ => "办理") (fun _ _ => none) = false := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十七条（节选）　依法免征
办理行为及其法定或书面要求
-/
def qualifiedEvent_ba140424a521_37 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "免征" && verified e "依法" == some true
theorem rule_ba140424a521_37 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_ba140424a521_37 i [e] b a v = true ↔
      b e i = true ∧ a e = "免征" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_ba140424a521_37, and_assoc]
example : qualifiedEvent_ba140424a521_37 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "免征")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_ba140424a521_37 5 [1,2] (fun e _ => e == 1) (fun _ => "免征")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_ba140424a521_37 5 [1] (fun _ _ => true) (fun _ => "免征") (fun _ _ => none) = false := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第二十六条（节选）　依法实施
办理行为及其法定或书面要求
-/
def qualifiedEvent_3111ea86d4ef_26 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "实施" && verified e "依法" == some true
theorem rule_3111ea86d4ef_26 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3111ea86d4ef_26 i [e] b a v = true ↔
      b e i = true ∧ a e = "实施" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3111ea86d4ef_26, and_assoc]
example : qualifiedEvent_3111ea86d4ef_26 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "实施")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3111ea86d4ef_26 5 [1,2] (fun e _ => e == 1) (fun _ => "实施")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3111ea86d4ef_26 5 [1] (fun _ _ => true) (fun _ => "实施") (fun _ _ => none) = false := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第十九条（节选）　按照有关规定查验
办理行为及其法定或书面要求
-/
def qualifiedEvent_573f0acfc483_19 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "查验" && verified e "按照有关规定" == some true
theorem rule_573f0acfc483_19 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_573f0acfc483_19 i [e] b a v = true ↔
      b e i = true ∧ a e = "查验" ∧ v e "按照有关规定" = some true := by
  simp [qualifiedEvent_573f0acfc483_19, and_assoc]
example : qualifiedEvent_573f0acfc483_19 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "查验")
    (fun _ k => some (k == "按照有关规定")) = true := by decide
example : qualifiedEvent_573f0acfc483_19 5 [1,2] (fun e _ => e == 1) (fun _ => "查验")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_573f0acfc483_19 5 [1] (fun _ _ => true) (fun _ => "查验") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
