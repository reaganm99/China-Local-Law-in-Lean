import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第五条（节选）　联合开展
办事时间与组织方式的限定
-/
def qualifiedEvent_4559c37c485e_5 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "联合" == some true
theorem rule_4559c37c485e_5 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4559c37c485e_5 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "联合" = some true := by
  simp [qualifiedEvent_4559c37c485e_5, and_assoc]
example : qualifiedEvent_4559c37c485e_5 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "联合")) = true := by decide
example : qualifiedEvent_4559c37c485e_5 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4559c37c485e_5 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十六条（节选）　联合提名
办事时间与组织方式的限定
-/
def qualifiedEvent_de57a38d7235_46 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "提名" && verified e "联合" == some true
theorem rule_de57a38d7235_46 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_de57a38d7235_46 i [e] b a v = true ↔
      b e i = true ∧ a e = "提名" ∧ v e "联合" = some true := by
  simp [qualifiedEvent_de57a38d7235_46, and_assoc]
example : qualifiedEvent_de57a38d7235_46 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "提名")
    (fun _ k => some (k == "联合")) = true := by decide
example : qualifiedEvent_de57a38d7235_46 5 [1,2] (fun e _ => e == 1) (fun _ => "提名")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_de57a38d7235_46 5 [1] (fun _ _ => true) (fun _ => "提名") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
