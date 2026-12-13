import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第八条（节选）　立即上报
办事时间与组织方式的限定
-/
def qualifiedEvent_e68acf1bd3be_8 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "上报" && verified e "立即" == some true
theorem rule_e68acf1bd3be_8 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_e68acf1bd3be_8 i [e] b a v = true ↔
      b e i = true ∧ a e = "上报" ∧ v e "立即" = some true := by
  simp [qualifiedEvent_e68acf1bd3be_8, and_assoc]
example : qualifiedEvent_e68acf1bd3be_8 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "上报")
    (fun _ k => some (k == "立即")) = true := by decide
example : qualifiedEvent_e68acf1bd3be_8 5 [1,2] (fun e _ => e == 1) (fun _ => "上报")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_e68acf1bd3be_8 5 [1] (fun _ _ => true) (fun _ => "上报") (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十二条（节选）　及时提出
办事时间与组织方式的限定
-/
def qualifiedEvent_e68acf1bd3be_42 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "提出" && verified e "及时" == some true
theorem rule_e68acf1bd3be_42 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_e68acf1bd3be_42 i [e] b a v = true ↔
      b e i = true ∧ a e = "提出" ∧ v e "及时" = some true := by
  simp [qualifiedEvent_e68acf1bd3be_42, and_assoc]
example : qualifiedEvent_e68acf1bd3be_42 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "提出")
    (fun _ k => some (k == "及时")) = true := by decide
example : qualifiedEvent_e68acf1bd3be_42 5 [1,2] (fun e _ => e == 1) (fun _ => "提出")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_e68acf1bd3be_42 5 [1] (fun _ _ => true) (fun _ => "提出") (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第三条（节选）　统一规划
办事时间与组织方式的限定
-/
def qualifiedEvent_eca7fd3c7a87_3 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "规划" && verified e "统一" == some true
theorem rule_eca7fd3c7a87_3 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_eca7fd3c7a87_3 i [e] b a v = true ↔
      b e i = true ∧ a e = "规划" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_eca7fd3c7a87_3, and_assoc]
example : qualifiedEvent_eca7fd3c7a87_3 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "规划")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_eca7fd3c7a87_3 5 [1,2] (fun e _ => e == 1) (fun _ => "规划")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_eca7fd3c7a87_3 5 [1] (fun _ _ => true) (fun _ => "规划") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
