import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十七条（节选）　自主查询
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_d2f6b02d9abf_47 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "查询" && verified e "自主" == some true
theorem rule_d2f6b02d9abf_47 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_d2f6b02d9abf_47 i [e] b a v = true ↔
      b e i = true ∧ a e = "查询" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_d2f6b02d9abf_47, and_assoc]
example : qualifiedEvent_d2f6b02d9abf_47 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "查询")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_d2f6b02d9abf_47 5 [1,2] (fun e _ => e == 1) (fun _ => "查询")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_d2f6b02d9abf_47 5 [1] (fun _ _ => true) (fun _ => "查询") (fun _ _ => none) = false := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二十六条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_a33ab50857a3_26 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_a33ab50857a3_26 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a33ab50857a3_26 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_a33ab50857a3_26, and_assoc]
example : qualifiedEvent_a33ab50857a3_26 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_a33ab50857a3_26 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a33ab50857a3_26 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第二十五条（节选）　免费开放
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_6a3d19fac669_25 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开放" && verified e "免费" == some true
theorem rule_6a3d19fac669_25 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_6a3d19fac669_25 i [e] b a v = true ↔
      b e i = true ∧ a e = "开放" ∧ v e "免费" = some true := by
  simp [qualifiedEvent_6a3d19fac669_25, and_assoc]
example : qualifiedEvent_6a3d19fac669_25 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开放")
    (fun _ k => some (k == "免费")) = true := by decide
example : qualifiedEvent_6a3d19fac669_25 5 [1,2] (fun e _ => e == 1) (fun _ => "开放")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_6a3d19fac669_25 5 [1] (fun _ _ => true) (fun _ => "开放") (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十二条（节选）　优先列支
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_971b2ff5f8e6_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "列支" && verified e "优先" == some true
theorem rule_971b2ff5f8e6_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_971b2ff5f8e6_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "列支" ∧ v e "优先" = some true := by
  simp [qualifiedEvent_971b2ff5f8e6_12, and_assoc]
example : qualifiedEvent_971b2ff5f8e6_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "列支")
    (fun _ k => some (k == "优先")) = true := by decide
example : qualifiedEvent_971b2ff5f8e6_12 5 [1,2] (fun e _ => e == 1) (fun _ => "列支")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_971b2ff5f8e6_12 5 [1] (fun _ _ => true) (fun _ => "列支") (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十一条（节选）　如实填写
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_47a5c4ea0190_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "填写" && verified e "如实" == some true
theorem rule_47a5c4ea0190_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_47a5c4ea0190_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "填写" ∧ v e "如实" = some true := by
  simp [qualifiedEvent_47a5c4ea0190_11, and_assoc]
example : qualifiedEvent_47a5c4ea0190_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "填写")
    (fun _ k => some (k == "如实")) = true := by decide
example : qualifiedEvent_47a5c4ea0190_11 5 [1,2] (fun e _ => e == 1) (fun _ => "填写")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_47a5c4ea0190_11 5 [1] (fun _ _ => true) (fun _ => "填写") (fun _ _ => none) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十二条（节选）　严格执行
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_872ae7fb70a9_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "执行" && verified e "严格" == some true
theorem rule_872ae7fb70a9_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_872ae7fb70a9_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "执行" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_872ae7fb70a9_12, and_assoc]
example : qualifiedEvent_872ae7fb70a9_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "执行")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_872ae7fb70a9_12 5 [1,2] (fun e _ => e == 1) (fun _ => "执行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_872ae7fb70a9_12 5 [1] (fun _ _ => true) (fun _ => "执行") (fun _ _ => none) = false := by decide

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第十一条（节选）　独立开展
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_2d702b0d0b3c_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "独立" == some true
theorem rule_2d702b0d0b3c_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_2d702b0d0b3c_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "独立" = some true := by
  simp [qualifiedEvent_2d702b0d0b3c_11, and_assoc]
example : qualifiedEvent_2d702b0d0b3c_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "独立")) = true := by decide
example : qualifiedEvent_2d702b0d0b3c_11 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_2d702b0d0b3c_11 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
