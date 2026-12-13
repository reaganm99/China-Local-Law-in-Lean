import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十六条（节选）　依法履行
办理行为及其法定或书面要求
-/
def qualifiedEvent_45e0a4ea979f_26 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "依法" == some true
theorem rule_45e0a4ea979f_26 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_45e0a4ea979f_26 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_45e0a4ea979f_26, and_assoc]
example : qualifiedEvent_45e0a4ea979f_26 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_45e0a4ea979f_26 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_45e0a4ea979f_26 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第十一条（节选）　依法免征
办理行为及其法定或书面要求
-/
def qualifiedEvent_42b2993ab379_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "免征" && verified e "依法" == some true
theorem rule_42b2993ab379_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_42b2993ab379_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "免征" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_42b2993ab379_11, and_assoc]
example : qualifiedEvent_42b2993ab379_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "免征")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_42b2993ab379_11 5 [1,2] (fun e _ => e == 1) (fun _ => "免征")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_42b2993ab379_11 5 [1] (fun _ _ => true) (fun _ => "免征") (fun _ _ => none) = false := by decide

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第十四条（节选）　按规定免交
办理行为及其法定或书面要求
-/
def qualifiedEvent_f0cabe18ee21_14 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "免交" && verified e "按规定" == some true
theorem rule_f0cabe18ee21_14 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f0cabe18ee21_14 i [e] b a v = true ↔
      b e i = true ∧ a e = "免交" ∧ v e "按规定" = some true := by
  simp [qualifiedEvent_f0cabe18ee21_14, and_assoc]
example : qualifiedEvent_f0cabe18ee21_14 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "免交")
    (fun _ k => some (k == "按规定")) = true := by decide
example : qualifiedEvent_f0cabe18ee21_14 5 [1,2] (fun e _ => e == 1) (fun _ => "免交")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f0cabe18ee21_14 5 [1] (fun _ _ => true) (fun _ => "免交") (fun _ _ => none) = false := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第十条（节选）　依法实施
办理行为及其法定或书面要求
-/
def qualifiedEvent_3c86310b273e_10 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "实施" && verified e "依法" == some true
theorem rule_3c86310b273e_10 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3c86310b273e_10 i [e] b a v = true ↔
      b e i = true ∧ a e = "实施" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3c86310b273e_10, and_assoc]
example : qualifiedEvent_3c86310b273e_10 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "实施")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3c86310b273e_10 5 [1,2] (fun e _ => e == 1) (fun _ => "实施")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3c86310b273e_10 5 [1] (fun _ _ => true) (fun _ => "实施") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
