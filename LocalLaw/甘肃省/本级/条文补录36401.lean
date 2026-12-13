import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十三条（节选）　如实出具
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_f553e5b81196_33 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "出具" && verified e "如实" == some true
theorem rule_f553e5b81196_33 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f553e5b81196_33 i [e] b a v = true ↔
      b e i = true ∧ a e = "出具" ∧ v e "如实" = some true := by
  simp [qualifiedEvent_f553e5b81196_33, and_assoc]
example : qualifiedEvent_f553e5b81196_33 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "出具")
    (fun _ k => some (k == "如实")) = true := by decide
example : qualifiedEvent_f553e5b81196_33 5 [1,2] (fun e _ => e == 1) (fun _ => "出具")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f553e5b81196_33 5 [1] (fun _ _ => true) (fun _ => "出具") (fun _ _ => none) = false := by decide

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_3f8c023d0159_20 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_3f8c023d0159_20 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3f8c023d0159_20 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_3f8c023d0159_20, and_assoc]
example : qualifiedEvent_3f8c023d0159_20 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_3f8c023d0159_20 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3f8c023d0159_20 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第十八条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_40eb5e28222a_18 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_40eb5e28222a_18 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_40eb5e28222a_18 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_40eb5e28222a_18, and_assoc]
example : qualifiedEvent_40eb5e28222a_18 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_40eb5e28222a_18 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_40eb5e28222a_18 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十八条（节选）　自愿捐献
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_7b990d1ddba2_28 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "捐献" && verified e "自愿" == some true
theorem rule_7b990d1ddba2_28 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7b990d1ddba2_28 i [e] b a v = true ↔
      b e i = true ∧ a e = "捐献" ∧ v e "自愿" = some true := by
  simp [qualifiedEvent_7b990d1ddba2_28, and_assoc]
example : qualifiedEvent_7b990d1ddba2_28 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "捐献")
    (fun _ k => some (k == "自愿")) = true := by decide
example : qualifiedEvent_7b990d1ddba2_28 5 [1,2] (fun e _ => e == 1) (fun _ => "捐献")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7b990d1ddba2_28 5 [1] (fun _ _ => true) (fun _ => "捐献") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
