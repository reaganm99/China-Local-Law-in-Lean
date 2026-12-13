import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第七十三条（节选）　依法处理
办理行为及其法定或书面要求
-/
def qualifiedEvent_72b689561d53_73 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "处理" && verified e "依法" == some true
theorem rule_72b689561d53_73 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_72b689561d53_73 i [e] b a v = true ↔
      b e i = true ∧ a e = "处理" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_72b689561d53_73, and_assoc]
example : qualifiedEvent_72b689561d53_73 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "处理")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_72b689561d53_73 5 [1,2] (fun e _ => e == 1) (fun _ => "处理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_72b689561d53_73 5 [1] (fun _ _ => true) (fun _ => "处理") (fun _ _ => none) = false := by decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第九条（节选）　依法参与
办理行为及其法定或书面要求
-/
def qualifiedEvent_c64de994d8bc_9 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "参与" && verified e "依法" == some true
theorem rule_c64de994d8bc_9 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_c64de994d8bc_9 i [e] b a v = true ↔
      b e i = true ∧ a e = "参与" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_c64de994d8bc_9, and_assoc]
example : qualifiedEvent_c64de994d8bc_9 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "参与")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_c64de994d8bc_9 5 [1,2] (fun e _ => e == 1) (fun _ => "参与")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_c64de994d8bc_9 5 [1] (fun _ _ => true) (fun _ => "参与") (fun _ _ => none) = false := by decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第十一条（节选）　依法设置
办理行为及其法定或书面要求
-/
def qualifiedEvent_942944ab0fa6_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "设置" && verified e "依法" == some true
theorem rule_942944ab0fa6_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_942944ab0fa6_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "设置" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_942944ab0fa6_11, and_assoc]
example : qualifiedEvent_942944ab0fa6_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "设置")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_942944ab0fa6_11 5 [1,2] (fun e _ => e == 1) (fun _ => "设置")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_942944ab0fa6_11 5 [1] (fun _ _ => true) (fun _ => "设置") (fun _ _ => none) = false := by decide

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第三条（节选）　依法享有
办理行为及其法定或书面要求
-/
def qualifiedEvent_d526e8aaf9ea_3 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "享有" && verified e "依法" == some true
theorem rule_d526e8aaf9ea_3 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_d526e8aaf9ea_3 i [e] b a v = true ↔
      b e i = true ∧ a e = "享有" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_d526e8aaf9ea_3, and_assoc]
example : qualifiedEvent_d526e8aaf9ea_3 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "享有")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_d526e8aaf9ea_3 5 [1,2] (fun e _ => e == 1) (fun _ => "享有")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_d526e8aaf9ea_3 5 [1] (fun _ _ => true) (fun _ => "享有") (fun _ _ => none) = false := by decide

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第十七条（节选）　依法举行
办理行为及其法定或书面要求
-/
def qualifiedEvent_c081b77cdcfa_17 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "举行" && verified e "依法" == some true
theorem rule_c081b77cdcfa_17 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_c081b77cdcfa_17 i [e] b a v = true ↔
      b e i = true ∧ a e = "举行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_c081b77cdcfa_17, and_assoc]
example : qualifiedEvent_c081b77cdcfa_17 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "举行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_c081b77cdcfa_17 5 [1,2] (fun e _ => e == 1) (fun _ => "举行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_c081b77cdcfa_17 5 [1] (fun _ _ => true) (fun _ => "举行") (fun _ _ => none) = false := by decide

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第八条（节选）　依法监督
办理行为及其法定或书面要求
-/
def qualifiedEvent_a8e2555458c8_8 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "监督" && verified e "依法" == some true
theorem rule_a8e2555458c8_8 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a8e2555458c8_8 i [e] b a v = true ↔
      b e i = true ∧ a e = "监督" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_a8e2555458c8_8, and_assoc]
example : qualifiedEvent_a8e2555458c8_8 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "监督")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_a8e2555458c8_8 5 [1,2] (fun e _ => e == 1) (fun _ => "监督")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a8e2555458c8_8 5 [1] (fun _ _ => true) (fun _ => "监督") (fun _ _ => none) = false := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第二十九条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_bcd8c72adc58_29 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_bcd8c72adc58_29 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_bcd8c72adc58_29 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_bcd8c72adc58_29, and_assoc]
example : qualifiedEvent_bcd8c72adc58_29 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_bcd8c72adc58_29 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_bcd8c72adc58_29 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
