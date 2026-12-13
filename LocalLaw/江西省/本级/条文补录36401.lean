import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十三条（节选）　依法办理
办理行为及其法定或书面要求
-/
def qualifiedEvent_12f2dd1ceadb_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "办理" && verified e "依法" == some true
theorem rule_12f2dd1ceadb_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_12f2dd1ceadb_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "办理" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_12f2dd1ceadb_13, and_assoc]
example : qualifiedEvent_12f2dd1ceadb_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "办理")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_12f2dd1ceadb_13 5 [1,2] (fun e _ => e == 1) (fun _ => "办理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_12f2dd1ceadb_13 5 [1] (fun _ _ => true) (fun _ => "办理") (fun _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十八条（节选）　依法处理
办理行为及其法定或书面要求
-/
def qualifiedEvent_269aa5382a83_48 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "处理" && verified e "依法" == some true
theorem rule_269aa5382a83_48 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_269aa5382a83_48 i [e] b a v = true ↔
      b e i = true ∧ a e = "处理" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_269aa5382a83_48, and_assoc]
example : qualifiedEvent_269aa5382a83_48 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "处理")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_269aa5382a83_48 5 [1,2] (fun e _ => e == 1) (fun _ => "处理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_269aa5382a83_48 5 [1] (fun _ _ => true) (fun _ => "处理") (fun _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第五条（节选）　依法参与
办理行为及其法定或书面要求
-/
def qualifiedEvent_4fac66943432_5 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "参与" && verified e "依法" == some true
theorem rule_4fac66943432_5 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4fac66943432_5 i [e] b a v = true ↔
      b e i = true ∧ a e = "参与" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_4fac66943432_5, and_assoc]
example : qualifiedEvent_4fac66943432_5 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "参与")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_4fac66943432_5 5 [1,2] (fun e _ => e == 1) (fun _ => "参与")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4fac66943432_5 5 [1] (fun _ _ => true) (fun _ => "参与") (fun _ _ => none) = false := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第十三条（节选）　依法划定
办理行为及其法定或书面要求
-/
def qualifiedEvent_7414f8ad09ff_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划定" && verified e "依法" == some true
theorem rule_7414f8ad09ff_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7414f8ad09ff_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "划定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_7414f8ad09ff_13, and_assoc]
example : qualifiedEvent_7414f8ad09ff_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_7414f8ad09ff_13 5 [1,2] (fun e _ => e == 1) (fun _ => "划定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7414f8ad09ff_13 5 [1] (fun _ _ => true) (fun _ => "划定") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
