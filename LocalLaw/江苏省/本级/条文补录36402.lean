import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十五条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_ac22b8742974_25 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_ac22b8742974_25 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_ac22b8742974_25 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_ac22b8742974_25, and_assoc]
example : qualifiedEvent_ac22b8742974_25 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_ac22b8742974_25 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_ac22b8742974_25 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第四十一条（节选）　依法享受
办理行为及其法定或书面要求
-/
def qualifiedEvent_d012392b9e7c_41 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "享受" && verified e "依法" == some true
theorem rule_d012392b9e7c_41 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_d012392b9e7c_41 i [e] b a v = true ↔
      b e i = true ∧ a e = "享受" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_d012392b9e7c_41, and_assoc]
example : qualifiedEvent_d012392b9e7c_41 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "享受")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_d012392b9e7c_41 5 [1,2] (fun e _ => e == 1) (fun _ => "享受")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_d012392b9e7c_41 5 [1] (fun _ _ => true) (fun _ => "享受") (fun _ _ => none) = false := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第十条（节选）　依法确定
办理行为及其法定或书面要求
-/
def qualifiedEvent_53d5586fa099_10 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "确定" && verified e "依法" == some true
theorem rule_53d5586fa099_10 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_53d5586fa099_10 i [e] b a v = true ↔
      b e i = true ∧ a e = "确定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_53d5586fa099_10, and_assoc]
example : qualifiedEvent_53d5586fa099_10 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "确定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_53d5586fa099_10 5 [1,2] (fun e _ => e == 1) (fun _ => "确定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_53d5586fa099_10 5 [1] (fun _ _ => true) (fun _ => "确定") (fun _ _ => none) = false := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第十四条（节选）　依法授权
办理行为及其法定或书面要求
-/
def qualifiedEvent_9058c6e11002_14 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "授权" && verified e "依法" == some true
theorem rule_9058c6e11002_14 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9058c6e11002_14 i [e] b a v = true ↔
      b e i = true ∧ a e = "授权" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_9058c6e11002_14, and_assoc]
example : qualifiedEvent_9058c6e11002_14 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "授权")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_9058c6e11002_14 5 [1,2] (fun e _ => e == 1) (fun _ => "授权")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9058c6e11002_14 5 [1] (fun _ _ => true) (fun _ => "授权") (fun _ _ => none) = false := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十条（节选）　依法参与
办理行为及其法定或书面要求
-/
def qualifiedEvent_9058c6e11002_20 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "参与" && verified e "依法" == some true
theorem rule_9058c6e11002_20 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9058c6e11002_20 i [e] b a v = true ↔
      b e i = true ∧ a e = "参与" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_9058c6e11002_20, and_assoc]
example : qualifiedEvent_9058c6e11002_20 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "参与")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_9058c6e11002_20 5 [1,2] (fun e _ => e == 1) (fun _ => "参与")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9058c6e11002_20 5 [1] (fun _ _ => true) (fun _ => "参与") (fun _ _ => none) = false := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第五条（节选）　依法从事
办理行为及其法定或书面要求
-/
def qualifiedEvent_cb938474e9d3_5 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "从事" && verified e "依法" == some true
theorem rule_cb938474e9d3_5 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_cb938474e9d3_5 i [e] b a v = true ↔
      b e i = true ∧ a e = "从事" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_cb938474e9d3_5, and_assoc]
example : qualifiedEvent_cb938474e9d3_5 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "从事")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_cb938474e9d3_5 5 [1,2] (fun e _ => e == 1) (fun _ => "从事")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_cb938474e9d3_5 5 [1] (fun _ _ => true) (fun _ => "从事") (fun _ _ => none) = false := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第六条（节选）　依法从事
办理行为及其法定或书面要求
-/
def qualifiedEvent_c88e4faede7c_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "从事" && verified e "依法" == some true
theorem rule_c88e4faede7c_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_c88e4faede7c_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "从事" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_c88e4faede7c_6, and_assoc]
example : qualifiedEvent_c88e4faede7c_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "从事")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_c88e4faede7c_6 5 [1,2] (fun e _ => e == 1) (fun _ => "从事")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_c88e4faede7c_6 5 [1] (fun _ _ => true) (fun _ => "从事") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
