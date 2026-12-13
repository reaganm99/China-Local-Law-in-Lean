import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第六条（节选）　严格监督
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_0725ff15442c_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "监督" && verified e "严格" == some true
theorem rule_0725ff15442c_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_0725ff15442c_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "监督" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_0725ff15442c_6, and_assoc]
example : qualifiedEvent_0725ff15442c_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "监督")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_0725ff15442c_6 5 [1,2] (fun e _ => e == 1) (fun _ => "监督")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_0725ff15442c_6 5 [1] (fun _ _ => true) (fun _ => "监督") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第九条（节选）　自愿申请加入工会
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_56290dbb403d_9 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "申请加入工会" && verified e "自愿" == some true
theorem rule_56290dbb403d_9 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_56290dbb403d_9 i [e] b a v = true ↔
      b e i = true ∧ a e = "申请加入工会" ∧ v e "自愿" = some true := by
  simp [qualifiedEvent_56290dbb403d_9, and_assoc]
example : qualifiedEvent_56290dbb403d_9 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "申请加入工会")
    (fun _ k => some (k == "自愿")) = true := by decide
example : qualifiedEvent_56290dbb403d_9 5 [1,2] (fun e _ => e == 1) (fun _ => "申请加入工会")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_56290dbb403d_9 5 [1] (fun _ _ => true) (fun _ => "申请加入工会") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四条（节选）　共同参与
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_641e3d33b94c_4 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "参与" && verified e "共同" == some true
theorem rule_641e3d33b94c_4 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_641e3d33b94c_4 i [e] b a v = true ↔
      b e i = true ∧ a e = "参与" ∧ v e "共同" = some true := by
  simp [qualifiedEvent_641e3d33b94c_4, and_assoc]
example : qualifiedEvent_641e3d33b94c_4 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "参与")
    (fun _ k => some (k == "共同")) = true := by decide
example : qualifiedEvent_641e3d33b94c_4 5 [1,2] (fun e _ => e == 1) (fun _ => "参与")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_641e3d33b94c_4 5 [1] (fun _ _ => true) (fun _ => "参与") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十一条（节选）　自愿捐献
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_641e3d33b94c_41 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "捐献" && verified e "自愿" == some true
theorem rule_641e3d33b94c_41 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_641e3d33b94c_41 i [e] b a v = true ↔
      b e i = true ∧ a e = "捐献" ∧ v e "自愿" = some true := by
  simp [qualifiedEvent_641e3d33b94c_41, and_assoc]
example : qualifiedEvent_641e3d33b94c_41 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "捐献")
    (fun _ k => some (k == "自愿")) = true := by decide
example : qualifiedEvent_641e3d33b94c_41 5 [1,2] (fun e _ => e == 1) (fun _ => "捐献")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_641e3d33b94c_41 5 [1] (fun _ _ => true) (fun _ => "捐献") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
