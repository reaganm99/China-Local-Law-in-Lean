import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_dd716b4fb974_2 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_dd716b4fb974_2 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_dd716b4fb974_2 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_dd716b4fb974_2, and_assoc]
example : qualifiedEvent_dd716b4fb974_2 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_dd716b4fb974_2 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_dd716b4fb974_2 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第七条（节选）　依法组织
办理行为及其法定或书面要求
-/
def qualifiedEvent_dd716b4fb974_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组织" && verified e "依法" == some true
theorem rule_dd716b4fb974_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_dd716b4fb974_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "组织" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_dd716b4fb974_7, and_assoc]
example : qualifiedEvent_dd716b4fb974_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组织")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_dd716b4fb974_7 5 [1,2] (fun e _ => e == 1) (fun _ => "组织")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_dd716b4fb974_7 5 [1] (fun _ _ => true) (fun _ => "组织") (fun _ _ => none) = false := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第八条（节选）　依法取得使用权
办理行为及其法定或书面要求
-/
def qualifiedEvent_77494c24e603_8 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得使用权" && verified e "依法" == some true
theorem rule_77494c24e603_8 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_77494c24e603_8 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得使用权" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_77494c24e603_8, and_assoc]
example : qualifiedEvent_77494c24e603_8 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得使用权")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_77494c24e603_8 5 [1,2] (fun e _ => e == 1) (fun _ => "取得使用权")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_77494c24e603_8 5 [1] (fun _ _ => true) (fun _ => "取得使用权") (fun _ _ => none) = false := by decide

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十一条（节选）　依法保护
办理行为及其法定或书面要求
-/
def qualifiedEvent_7cf02a14d973_31 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "保护" && verified e "依法" == some true
theorem rule_7cf02a14d973_31 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7cf02a14d973_31 i [e] b a v = true ↔
      b e i = true ∧ a e = "保护" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_7cf02a14d973_31, and_assoc]
example : qualifiedEvent_7cf02a14d973_31 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "保护")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_7cf02a14d973_31 5 [1,2] (fun e _ => e == 1) (fun _ => "保护")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7cf02a14d973_31 5 [1] (fun _ _ => true) (fun _ => "保护") (fun _ _ => none) = false := by decide

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第四条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_1a986b50da23_4 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_1a986b50da23_4 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_1a986b50da23_4 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_1a986b50da23_4, and_assoc]
example : qualifiedEvent_1a986b50da23_4 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_1a986b50da23_4 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_1a986b50da23_4 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十五条（节选）　依法划拨
办理行为及其法定或书面要求
-/
def qualifiedEvent_28c7987d7db7_15 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划拨" && verified e "依法" == some true
theorem rule_28c7987d7db7_15 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_28c7987d7db7_15 i [e] b a v = true ↔
      b e i = true ∧ a e = "划拨" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_28c7987d7db7_15, and_assoc]
example : qualifiedEvent_28c7987d7db7_15 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划拨")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_28c7987d7db7_15 5 [1,2] (fun e _ => e == 1) (fun _ => "划拨")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_28c7987d7db7_15 5 [1] (fun _ _ => true) (fun _ => "划拨") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
