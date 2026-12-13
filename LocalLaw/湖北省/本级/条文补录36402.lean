import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十七条（节选）　依法转让
办理行为及其法定或书面要求
-/
def qualifiedEvent_fda55aeaff0f_17 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "转让" && verified e "依法" == some true
theorem rule_fda55aeaff0f_17 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_fda55aeaff0f_17 i [e] b a v = true ↔
      b e i = true ∧ a e = "转让" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_fda55aeaff0f_17, and_assoc]
example : qualifiedEvent_fda55aeaff0f_17 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "转让")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_fda55aeaff0f_17 5 [1,2] (fun e _ => e == 1) (fun _ => "转让")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_fda55aeaff0f_17 5 [1] (fun _ _ => true) (fun _ => "转让") (fun _ _ => none) = false := by decide

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第三十五条（节选）　按照有关规定划定
办理行为及其法定或书面要求
-/
def qualifiedEvent_e2a8a2e390c8_35 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划定" && verified e "按照有关规定" == some true
theorem rule_e2a8a2e390c8_35 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_e2a8a2e390c8_35 i [e] b a v = true ↔
      b e i = true ∧ a e = "划定" ∧ v e "按照有关规定" = some true := by
  simp [qualifiedEvent_e2a8a2e390c8_35, and_assoc]
example : qualifiedEvent_e2a8a2e390c8_35 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划定")
    (fun _ k => some (k == "按照有关规定")) = true := by decide
example : qualifiedEvent_e2a8a2e390c8_35 5 [1,2] (fun e _ => e == 1) (fun _ => "划定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_e2a8a2e390c8_35 5 [1] (fun _ _ => true) (fun _ => "划定") (fun _ _ => none) = false := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_176346ce7c47_10 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_176346ce7c47_10 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_176346ce7c47_10 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_176346ce7c47_10, and_assoc]
example : qualifiedEvent_176346ce7c47_10 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_176346ce7c47_10 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_176346ce7c47_10 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第六条（节选）　依法签订
办理行为及其法定或书面要求
-/
def qualifiedEvent_a22c73038ed0_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "签订" && verified e "依法" == some true
theorem rule_a22c73038ed0_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a22c73038ed0_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "签订" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_a22c73038ed0_6, and_assoc]
example : qualifiedEvent_a22c73038ed0_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "签订")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_a22c73038ed0_6 5 [1,2] (fun e _ => e == 1) (fun _ => "签订")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a22c73038ed0_6 5 [1] (fun _ _ => true) (fun _ => "签订") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
