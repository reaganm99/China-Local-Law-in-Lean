import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十五条（节选）　自主选择
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_d5e54530b5b8_35 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选择" && verified e "自主" == some true
theorem rule_d5e54530b5b8_35 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_d5e54530b5b8_35 i [e] b a v = true ↔
      b e i = true ∧ a e = "选择" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_d5e54530b5b8_35, and_assoc]
example : qualifiedEvent_d5e54530b5b8_35 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选择")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_d5e54530b5b8_35 5 [1,2] (fun e _ => e == 1) (fun _ => "选择")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_d5e54530b5b8_35 5 [1] (fun _ _ => true) (fun _ => "选择") (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第七条（节选）　共同管理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_256171ac2db3_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "共同" == some true
theorem rule_256171ac2db3_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_256171ac2db3_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "共同" = some true := by
  simp [qualifiedEvent_256171ac2db3_7, and_assoc]
example : qualifiedEvent_256171ac2db3_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "共同")) = true := by decide
example : qualifiedEvent_256171ac2db3_7 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_256171ac2db3_7 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第六条（节选）　免费核发
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_fba39083c630_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "核发" && verified e "免费" == some true
theorem rule_fba39083c630_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_fba39083c630_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "核发" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_fba39083c630_6, and_assoc]
example : qualifiedEvent_fba39083c630_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "核发")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_fba39083c630_6 5 [1,2] (fun e _ => e == 1) (fun _ => "核发")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_fba39083c630_6 5 [1] (fun _ _ => true) (fun _ => "核发") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
