import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第五条（节选）　依法征收
办理行为及其法定或书面要求
-/
def qualifiedEvent_8e94426cd2ad_5 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "征收" && verified e "依法" == some true
theorem rule_8e94426cd2ad_5 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_8e94426cd2ad_5 i [e] b a v = true ↔
      b e i = true ∧ a e = "征收" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_8e94426cd2ad_5, and_assoc]
example : qualifiedEvent_8e94426cd2ad_5 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "征收")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_8e94426cd2ad_5 5 [1,2] (fun e _ => e == 1) (fun _ => "征收")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_8e94426cd2ad_5 5 [1] (fun _ _ => true) (fun _ => "征收") (fun _ _ => none) = false := by decide

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第三条（节选）　依法参加
办理行为及其法定或书面要求
-/
def qualifiedEvent_fdab52b8d9b8_3 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "参加" && verified e "依法" == some true
theorem rule_fdab52b8d9b8_3 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_fdab52b8d9b8_3 i [e] b a v = true ↔
      b e i = true ∧ a e = "参加" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_fdab52b8d9b8_3, and_assoc]
example : qualifiedEvent_fdab52b8d9b8_3 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "参加")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_fdab52b8d9b8_3 5 [1,2] (fun e _ => e == 1) (fun _ => "参加")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_fdab52b8d9b8_3 5 [1] (fun _ _ => true) (fun _ => "参加") (fun _ _ => none) = false := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第十一条（节选）　依法开放
办理行为及其法定或书面要求
-/
def qualifiedEvent_9b896986ddf7_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开放" && verified e "依法" == some true
theorem rule_9b896986ddf7_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9b896986ddf7_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "开放" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_9b896986ddf7_11, and_assoc]
example : qualifiedEvent_9b896986ddf7_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开放")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_9b896986ddf7_11 5 [1,2] (fun e _ => e == 1) (fun _ => "开放")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9b896986ddf7_11 5 [1] (fun _ _ => true) (fun _ => "开放") (fun _ _ => none) = false := by decide

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第七条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_0fb94d727ff2_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_0fb94d727ff2_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_0fb94d727ff2_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_0fb94d727ff2_7, and_assoc]
example : qualifiedEvent_0fb94d727ff2_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_0fb94d727ff2_7 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_0fb94d727ff2_7 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第二条（节选）　依法划定
办理行为及其法定或书面要求
-/
def qualifiedEvent_52ff6c746df4_2 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划定" && verified e "依法" == some true
theorem rule_52ff6c746df4_2 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_52ff6c746df4_2 i [e] b a v = true ↔
      b e i = true ∧ a e = "划定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_52ff6c746df4_2, and_assoc]
example : qualifiedEvent_52ff6c746df4_2 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_52ff6c746df4_2 5 [1,2] (fun e _ => e == 1) (fun _ => "划定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_52ff6c746df4_2 5 [1] (fun _ _ => true) (fun _ => "划定") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
