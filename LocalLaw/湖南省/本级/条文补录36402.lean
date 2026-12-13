import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十五条（节选）　书面申请
办理行为及其法定或书面要求
-/
def qualifiedEvent_e41c11b29d9b_15 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "申请" && verified e "书面" == some true
theorem rule_e41c11b29d9b_15 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_e41c11b29d9b_15 i [e] b a v = true ↔
      b e i = true ∧ a e = "申请" ∧ v e "书面" = some true := by
  simp [qualifiedEvent_e41c11b29d9b_15, and_assoc]
example : qualifiedEvent_e41c11b29d9b_15 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "申请")
    (fun _ k => some (k == "书面")) = true := by decide
example : qualifiedEvent_e41c11b29d9b_15 5 [1,2] (fun e _ => e == 1) (fun _ => "申请")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_e41c11b29d9b_15 5 [1] (fun _ _ => true) (fun _ => "申请") (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十六条（节选）　依法享受
办理行为及其法定或书面要求
-/
def qualifiedEvent_72f84cd5052d_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "享受" && verified e "依法" == some true
theorem rule_72f84cd5052d_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_72f84cd5052d_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "享受" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_72f84cd5052d_16, and_assoc]
example : qualifiedEvent_72f84cd5052d_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "享受")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_72f84cd5052d_16 5 [1,2] (fun e _ => e == 1) (fun _ => "享受")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_72f84cd5052d_16 5 [1] (fun _ _ => true) (fun _ => "享受") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
