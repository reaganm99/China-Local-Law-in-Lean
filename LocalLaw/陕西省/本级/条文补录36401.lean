import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第十一条（节选）　书面委托
办理行为及其法定或书面要求
-/
def qualifiedEvent_99a20e2e8c05_11 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "委托" && verified e "书面" == some true
theorem rule_99a20e2e8c05_11 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_99a20e2e8c05_11 i [e] b a v = true ↔
      b e i = true ∧ a e = "委托" ∧ v e "书面" = some true := by
  simp [qualifiedEvent_99a20e2e8c05_11, and_assoc]
example : qualifiedEvent_99a20e2e8c05_11 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "委托")
    (fun _ k => some (k == "书面")) = true := by decide
example : qualifiedEvent_99a20e2e8c05_11 5 [1,2] (fun e _ => e == 1) (fun _ => "委托")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_99a20e2e8c05_11 5 [1] (fun _ _ => true) (fun _ => "委托") (fun _ _ => none) = false := by decide

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第二十四条（节选）　按照有关规定命名
办理行为及其法定或书面要求
-/
def qualifiedEvent_828322b7f24b_24 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "命名" && verified e "按照有关规定" == some true
theorem rule_828322b7f24b_24 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_828322b7f24b_24 i [e] b a v = true ↔
      b e i = true ∧ a e = "命名" ∧ v e "按照有关规定" = some true := by
  simp [qualifiedEvent_828322b7f24b_24, and_assoc]
example : qualifiedEvent_828322b7f24b_24 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "命名")
    (fun _ k => some (k == "按照有关规定")) = true := by decide
example : qualifiedEvent_828322b7f24b_24 5 [1,2] (fun e _ => e == 1) (fun _ => "命名")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_828322b7f24b_24 5 [1] (fun _ _ => true) (fun _ => "命名") (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十四条（节选）　合法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_b9076149f48b_24 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "合法" == some true
theorem rule_b9076149f48b_24 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_b9076149f48b_24 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "合法" = some true := by
  simp [qualifiedEvent_b9076149f48b_24, and_assoc]
example : qualifiedEvent_b9076149f48b_24 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "合法")) = true := by decide
example : qualifiedEvent_b9076149f48b_24 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_b9076149f48b_24 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十三条（节选）　依法举行
办理行为及其法定或书面要求
-/
def qualifiedEvent_a67d45cffd37_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "举行" && verified e "依法" == some true
theorem rule_a67d45cffd37_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a67d45cffd37_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "举行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_a67d45cffd37_13, and_assoc]
example : qualifiedEvent_a67d45cffd37_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "举行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_a67d45cffd37_13 5 [1,2] (fun e _ => e == 1) (fun _ => "举行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a67d45cffd37_13 5 [1] (fun _ _ => true) (fun _ => "举行") (fun _ _ => none) = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十五条（节选）　依法履行
办理行为及其法定或书面要求
-/
def qualifiedEvent_c71534bd0c83_45 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "依法" == some true
theorem rule_c71534bd0c83_45 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_c71534bd0c83_45 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_c71534bd0c83_45, and_assoc]
example : qualifiedEvent_c71534bd0c83_45 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_c71534bd0c83_45 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_c71534bd0c83_45 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第二十六条（节选）　依法办理
办理行为及其法定或书面要求
-/
def qualifiedEvent_24bcf4fbd2f5_26 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "办理" && verified e "依法" == some true
theorem rule_24bcf4fbd2f5_26 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_24bcf4fbd2f5_26 i [e] b a v = true ↔
      b e i = true ∧ a e = "办理" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_24bcf4fbd2f5_26, and_assoc]
example : qualifiedEvent_24bcf4fbd2f5_26 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "办理")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_24bcf4fbd2f5_26 5 [1,2] (fun e _ => e == 1) (fun _ => "办理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_24bcf4fbd2f5_26 5 [1] (fun _ _ => true) (fun _ => "办理") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
