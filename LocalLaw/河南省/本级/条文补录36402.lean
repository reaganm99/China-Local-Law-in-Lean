import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第十六条（节选）　依法确定
办理行为及其法定或书面要求
-/
def qualifiedEvent_84b20201eed3_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "确定" && verified e "依法" == some true
theorem rule_84b20201eed3_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_84b20201eed3_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "确定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_84b20201eed3_16, and_assoc]
example : qualifiedEvent_84b20201eed3_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "确定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_84b20201eed3_16 5 [1,2] (fun e _ => e == 1) (fun _ => "确定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_84b20201eed3_16 5 [1] (fun _ _ => true) (fun _ => "确定") (fun _ _ => none) = false := by decide

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第九条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_8ea8d7d183af_9 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_8ea8d7d183af_9 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_8ea8d7d183af_9 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_8ea8d7d183af_9, and_assoc]
example : qualifiedEvent_8ea8d7d183af_9 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_8ea8d7d183af_9 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_8ea8d7d183af_9 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第四十二条（节选）　依法履行
办理行为及其法定或书面要求
-/
def qualifiedEvent_01a0511e2fc0_42 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "依法" == some true
theorem rule_01a0511e2fc0_42 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_01a0511e2fc0_42 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_01a0511e2fc0_42, and_assoc]
example : qualifiedEvent_01a0511e2fc0_42 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_01a0511e2fc0_42 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_01a0511e2fc0_42 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
