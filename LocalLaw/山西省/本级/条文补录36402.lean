import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十七条（节选）　统一组织
办事时间与组织方式的限定
-/
def qualifiedEvent_eee1ab8ac9ee_17 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组织" && verified e "统一" == some true
theorem rule_eee1ab8ac9ee_17 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_eee1ab8ac9ee_17 i [e] b a v = true ↔
      b e i = true ∧ a e = "组织" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_eee1ab8ac9ee_17, and_assoc]
example : qualifiedEvent_eee1ab8ac9ee_17 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组织")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_eee1ab8ac9ee_17 5 [1,2] (fun e _ => e == 1) (fun _ => "组织")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_eee1ab8ac9ee_17 5 [1] (fun _ _ => true) (fun _ => "组织") (fun _ _ => none) = false := by decide

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第七条（节选）　集中开展
办事时间与组织方式的限定
-/
def qualifiedEvent_f9f04e62cf01_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "集中" == some true
theorem rule_f9f04e62cf01_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f9f04e62cf01_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_f9f04e62cf01_7, and_assoc]
example : qualifiedEvent_f9f04e62cf01_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_f9f04e62cf01_7 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f9f04e62cf01_7 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
