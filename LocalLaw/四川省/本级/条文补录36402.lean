import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十四条（节选）　优先推荐
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_4596a561c399_24 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "推荐" && verified e "优先" == some true
theorem rule_4596a561c399_24 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4596a561c399_24 i [e] b a v = true ↔
      b e i = true ∧ a e = "推荐" ∧ v e "优先" = some true := by
  simp [qualifiedEvent_4596a561c399_24, and_assoc]
example : qualifiedEvent_4596a561c399_24 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "推荐")
    (fun _ k => some (k == "优先")) = true := by decide
example : qualifiedEvent_4596a561c399_24 5 [1,2] (fun e _ => e == 1) (fun _ => "推荐")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4596a561c399_24 5 [1] (fun _ _ => true) (fun _ => "推荐") (fun _ _ => none) = false := by decide

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第六条（节选）　公开出版
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_aae3b2e48026_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "出版" && verified e "公开" == some true
theorem rule_aae3b2e48026_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_aae3b2e48026_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "出版" ∧ v e "公开" = some true := by
  simp [qualifiedEvent_aae3b2e48026_6, and_assoc]
example : qualifiedEvent_aae3b2e48026_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "出版")
    (fun _ k => some (k == "公开")) = true := by decide
example : qualifiedEvent_aae3b2e48026_6 5 [1,2] (fun e _ => e == 1) (fun _ => "出版")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_aae3b2e48026_6 5 [1] (fun _ _ => true) (fun _ => "出版") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
