import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十九条（节选）　分别履行
办事时间与组织方式的限定
-/
def qualifiedEvent_a0174035763a_29 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "分别" == some true
theorem rule_a0174035763a_29 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a0174035763a_29 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "分别" = some true := by
  simp [qualifiedEvent_a0174035763a_29, and_assoc]
example : qualifiedEvent_a0174035763a_29 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "分别")) = true := by decide
example : qualifiedEvent_a0174035763a_29 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a0174035763a_29 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二十条（节选）　集中开展
办事时间与组织方式的限定
-/
def qualifiedEvent_f85d4123949c_20 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "集中" == some true
theorem rule_f85d4123949c_20 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f85d4123949c_20 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_f85d4123949c_20, and_assoc]
example : qualifiedEvent_f85d4123949c_20 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_f85d4123949c_20 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f85d4123949c_20 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
