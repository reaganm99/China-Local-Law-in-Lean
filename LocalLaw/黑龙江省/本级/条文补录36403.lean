import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十六条（节选）　免费进入
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_0c10d98d54c1_36 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "进入" && verified e "免费" == some true
theorem rule_0c10d98d54c1_36 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_0c10d98d54c1_36 i [e] b a v = true ↔
      b e i = true ∧ a e = "进入" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_0c10d98d54c1_36, and_assoc]
example : qualifiedEvent_0c10d98d54c1_36 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "进入")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_0c10d98d54c1_36 5 [1,2] (fun e _ => e == 1) (fun _ => "进入")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_0c10d98d54c1_36 5 [1] (fun _ _ => true) (fun _ => "进入") (fun _ _ => none) = false := by decide

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十七条（节选）　严格管理
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_7ef417de5629_17 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "严格" == some true
theorem rule_7ef417de5629_17 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7ef417de5629_17 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_7ef417de5629_17, and_assoc]
example : qualifiedEvent_7ef417de5629_17 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_7ef417de5629_17 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7ef417de5629_17 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
