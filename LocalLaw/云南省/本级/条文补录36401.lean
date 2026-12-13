import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十三条（节选）　免费开放
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_d16edf810fe1_23 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开放" && verified e "免费" == some true
theorem rule_d16edf810fe1_23 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_d16edf810fe1_23 i [e] b a v = true ↔
      b e i = true ∧ a e = "开放" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_d16edf810fe1_23, and_assoc]
example : qualifiedEvent_d16edf810fe1_23 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开放")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_d16edf810fe1_23 5 [1,2] (fun e _ => e == 1) (fun _ => "开放")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_d16edf810fe1_23 5 [1] (fun _ _ => true) (fun _ => "开放") (fun _ _ => none) = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二十二条（节选）　共同制定
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_18edefbcb7cf_22 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "制定" && verified e "共同" == some true
theorem rule_18edefbcb7cf_22 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_18edefbcb7cf_22 i [e] b a v = true ↔
      b e i = true ∧ a e = "制定" ∧ v e "共同" = some true := by
  simp [qualifiedEvent_18edefbcb7cf_22, and_assoc]
example : qualifiedEvent_18edefbcb7cf_22 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "制定")
    (fun _ k => some (k == "共同")) = true := by decide
example : qualifiedEvent_18edefbcb7cf_22 5 [1,2] (fun e _ => e == 1) (fun _ => "制定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_18edefbcb7cf_22 5 [1] (fun _ _ => true) (fun _ => "制定") (fun _ _ => none) = false := by decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第六条（节选）　独立行使
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_db7f0d5d78cf_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "行使" && verified e "独立" == some true
theorem rule_db7f0d5d78cf_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_db7f0d5d78cf_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "行使" ∧ v e "独立" = some true := by
  simp [qualifiedEvent_db7f0d5d78cf_6, and_assoc]
example : qualifiedEvent_db7f0d5d78cf_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "行使")
    (fun _ k => some (k == "独立")) = true := by decide
example : qualifiedEvent_db7f0d5d78cf_6 5 [1,2] (fun e _ => e == 1) (fun _ => "行使")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_db7f0d5d78cf_6 5 [1] (fun _ _ => true) (fun _ => "行使") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
