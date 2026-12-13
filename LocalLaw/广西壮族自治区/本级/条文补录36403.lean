import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第八条（节选）　依法确定
办理行为及其法定或书面要求
-/
def qualifiedEvent_3b4bc875ad85_8 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "确定" && verified e "依法" == some true
theorem rule_3b4bc875ad85_8 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3b4bc875ad85_8 i [e] b a v = true ↔
      b e i = true ∧ a e = "确定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3b4bc875ad85_8, and_assoc]
example : qualifiedEvent_3b4bc875ad85_8 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "确定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3b4bc875ad85_8 5 [1,2] (fun e _ => e == 1) (fun _ => "确定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3b4bc875ad85_8 5 [1] (fun _ _ => true) (fun _ => "确定") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十条（节选）　依法设立
办理行为及其法定或书面要求
-/
def qualifiedEvent_3e6731c08208_20 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "设立" && verified e "依法" == some true
theorem rule_3e6731c08208_20 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3e6731c08208_20 i [e] b a v = true ↔
      b e i = true ∧ a e = "设立" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3e6731c08208_20, and_assoc]
example : qualifiedEvent_3e6731c08208_20 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "设立")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3e6731c08208_20 5 [1,2] (fun e _ => e == 1) (fun _ => "设立")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3e6731c08208_20 5 [1] (fun _ _ => true) (fun _ => "设立") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第一条（节选）　依法行使
办理行为及其法定或书面要求
-/
def qualifiedEvent_3bc7113b5e5a_1 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "行使" && verified e "依法" == some true
theorem rule_3bc7113b5e5a_1 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3bc7113b5e5a_1 i [e] b a v = true ↔
      b e i = true ∧ a e = "行使" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3bc7113b5e5a_1, and_assoc]
example : qualifiedEvent_3bc7113b5e5a_1 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "行使")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3bc7113b5e5a_1 5 [1,2] (fun e _ => e == 1) (fun _ => "行使")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3bc7113b5e5a_1 5 [1] (fun _ _ => true) (fun _ => "行使") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十六条（节选）　依法举行
办理行为及其法定或书面要求
-/
def qualifiedEvent_3bc7113b5e5a_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "举行" && verified e "依法" == some true
theorem rule_3bc7113b5e5a_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3bc7113b5e5a_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "举行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3bc7113b5e5a_16, and_assoc]
example : qualifiedEvent_3bc7113b5e5a_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "举行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3bc7113b5e5a_16 5 [1,2] (fun e _ => e == 1) (fun _ => "举行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3bc7113b5e5a_16 5 [1] (fun _ _ => true) (fun _ => "举行") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十七条（节选）　依法举行
办理行为及其法定或书面要求
-/
def qualifiedEvent_3bc7113b5e5a_17 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "举行" && verified e "依法" == some true
theorem rule_3bc7113b5e5a_17 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3bc7113b5e5a_17 i [e] b a v = true ↔
      b e i = true ∧ a e = "举行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3bc7113b5e5a_17, and_assoc]
example : qualifiedEvent_3bc7113b5e5a_17 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "举行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3bc7113b5e5a_17 5 [1,2] (fun e _ => e == 1) (fun _ => "举行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3bc7113b5e5a_17 5 [1] (fun _ _ => true) (fun _ => "举行") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十六条（节选）　依法举行
办理行为及其法定或书面要求
-/
def qualifiedEvent_3bc7113b5e5a_26 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "举行" && verified e "依法" == some true
theorem rule_3bc7113b5e5a_26 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3bc7113b5e5a_26 i [e] b a v = true ↔
      b e i = true ∧ a e = "举行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3bc7113b5e5a_26, and_assoc]
example : qualifiedEvent_3bc7113b5e5a_26 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "举行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3bc7113b5e5a_26 5 [1,2] (fun e _ => e == 1) (fun _ => "举行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3bc7113b5e5a_26 5 [1] (fun _ _ => true) (fun _ => "举行") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
