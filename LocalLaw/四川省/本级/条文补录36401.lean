import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第五十一条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_80fe59cdfa5f_51 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_80fe59cdfa5f_51 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_80fe59cdfa5f_51 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_80fe59cdfa5f_51, and_assoc]
example : qualifiedEvent_80fe59cdfa5f_51 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_80fe59cdfa5f_51 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_80fe59cdfa5f_51 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第十五条（节选）　依法划定
办理行为及其法定或书面要求
-/
def qualifiedEvent_3aff882d0371_15 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划定" && verified e "依法" == some true
theorem rule_3aff882d0371_15 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3aff882d0371_15 i [e] b a v = true ↔
      b e i = true ∧ a e = "划定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_3aff882d0371_15, and_assoc]
example : qualifiedEvent_3aff882d0371_15 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_3aff882d0371_15 5 [1,2] (fun e _ => e == 1) (fun _ => "划定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3aff882d0371_15 5 [1] (fun _ _ => true) (fun _ => "划定") (fun _ _ => none) = false := by decide

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二十三条（节选）　按规定开展
办理行为及其法定或书面要求
-/
def qualifiedEvent_a918762fe453_23 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "按规定" == some true
theorem rule_a918762fe453_23 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a918762fe453_23 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "按规定" = some true := by
  simp [qualifiedEvent_a918762fe453_23, and_assoc]
example : qualifiedEvent_a918762fe453_23 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "按规定")) = true := by decide
example : qualifiedEvent_a918762fe453_23 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a918762fe453_23 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第三十三条（节选）　依法实施
办理行为及其法定或书面要求
-/
def qualifiedEvent_e3255757ff90_33 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "实施" && verified e "依法" == some true
theorem rule_e3255757ff90_33 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_e3255757ff90_33 i [e] b a v = true ↔
      b e i = true ∧ a e = "实施" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_e3255757ff90_33, and_assoc]
example : qualifiedEvent_e3255757ff90_33 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "实施")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_e3255757ff90_33 5 [1,2] (fun e _ => e == 1) (fun _ => "实施")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_e3255757ff90_33 5 [1] (fun _ _ => true) (fun _ => "实施") (fun _ _ => none) = false := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十四条（节选）　按规定设置
办理行为及其法定或书面要求
-/
def qualifiedEvent_a693e8884dc3_14 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "设置" && verified e "按规定" == some true
theorem rule_a693e8884dc3_14 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a693e8884dc3_14 i [e] b a v = true ↔
      b e i = true ∧ a e = "设置" ∧ v e "按规定" = some true := by
  simp [qualifiedEvent_a693e8884dc3_14, and_assoc]
example : qualifiedEvent_a693e8884dc3_14 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "设置")
    (fun _ k => some (k == "按规定")) = true := by decide
example : qualifiedEvent_a693e8884dc3_14 5 [1,2] (fun e _ => e == 1) (fun _ => "设置")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a693e8884dc3_14 5 [1] (fun _ _ => true) (fun _ => "设置") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
