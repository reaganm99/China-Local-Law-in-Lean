import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二条（节选）　统一规划
办事时间与组织方式的限定
-/
def qualifiedEvent_ba49bb382bdf_2 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "规划" && verified e "统一" == some true
theorem rule_ba49bb382bdf_2 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_ba49bb382bdf_2 i [e] b a v = true ↔
      b e i = true ∧ a e = "规划" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_ba49bb382bdf_2, and_assoc]
example : qualifiedEvent_ba49bb382bdf_2 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "规划")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_ba49bb382bdf_2 5 [1,2] (fun e _ => e == 1) (fun _ => "规划")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_ba49bb382bdf_2 5 [1] (fun _ _ => true) (fun _ => "规划") (fun _ _ => none) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十六条（节选）　分别管理
办事时间与组织方式的限定
-/
def qualifiedEvent_ba49bb382bdf_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "分别" == some true
theorem rule_ba49bb382bdf_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_ba49bb382bdf_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "分别" = some true := by
  simp [qualifiedEvent_ba49bb382bdf_16, and_assoc]
example : qualifiedEvent_ba49bb382bdf_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "分别")) = true := by decide
example : qualifiedEvent_ba49bb382bdf_16 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_ba49bb382bdf_16 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十八条（节选）　统一印制
办事时间与组织方式的限定
-/
def qualifiedEvent_2890d68474e8_38 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "印制" && verified e "统一" == some true
theorem rule_2890d68474e8_38 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_2890d68474e8_38 i [e] b a v = true ↔
      b e i = true ∧ a e = "印制" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_2890d68474e8_38, and_assoc]
example : qualifiedEvent_2890d68474e8_38 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "印制")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_2890d68474e8_38 5 [1,2] (fun e _ => e == 1) (fun _ => "印制")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_2890d68474e8_38 5 [1] (fun _ _ => true) (fun _ => "印制") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
