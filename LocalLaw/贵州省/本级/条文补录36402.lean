import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第十二条（节选）　依法经营
办理行为及其法定或书面要求
-/
def qualifiedEvent_68dfe638cb55_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "经营" && verified e "依法" == some true
theorem rule_68dfe638cb55_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_68dfe638cb55_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "经营" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_68dfe638cb55_12, and_assoc]
example : qualifiedEvent_68dfe638cb55_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "经营")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_68dfe638cb55_12 5 [1,2] (fun e _ => e == 1) (fun _ => "经营")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_68dfe638cb55_12 5 [1] (fun _ _ => true) (fun _ => "经营") (fun _ _ => none) = false := by decide

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十二条（节选）　按照规定免缴
办理行为及其法定或书面要求
-/
def qualifiedEvent_0a3fa4418af9_32 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "免缴" && verified e "按照规定" == some true
theorem rule_0a3fa4418af9_32 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_0a3fa4418af9_32 i [e] b a v = true ↔
      b e i = true ∧ a e = "免缴" ∧ v e "按照规定" = some true := by
  simp [qualifiedEvent_0a3fa4418af9_32, and_assoc]
example : qualifiedEvent_0a3fa4418af9_32 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "免缴")
    (fun _ k => some (k == "按照规定")) = true := by decide
example : qualifiedEvent_0a3fa4418af9_32 5 [1,2] (fun e _ => e == 1) (fun _ => "免缴")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_0a3fa4418af9_32 5 [1] (fun _ _ => true) (fun _ => "免缴") (fun _ _ => none) = false := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第九条（节选）　依法组建
办理行为及其法定或书面要求
-/
def qualifiedEvent_99079c04de67_9 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组建" && verified e "依法" == some true
theorem rule_99079c04de67_9 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_99079c04de67_9 i [e] b a v = true ↔
      b e i = true ∧ a e = "组建" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_99079c04de67_9, and_assoc]
example : qualifiedEvent_99079c04de67_9 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组建")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_99079c04de67_9 5 [1,2] (fun e _ => e == 1) (fun _ => "组建")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_99079c04de67_9 5 [1] (fun _ _ => true) (fun _ => "组建") (fun _ _ => none) = false := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十五条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_6294190bf7d2_15 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_6294190bf7d2_15 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_6294190bf7d2_15 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_6294190bf7d2_15, and_assoc]
example : qualifiedEvent_6294190bf7d2_15 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_6294190bf7d2_15 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_6294190bf7d2_15 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四十二条（节选）　依法行使
办理行为及其法定或书面要求
-/
def qualifiedEvent_7fb59c48724e_42 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "行使" && verified e "依法" == some true
theorem rule_7fb59c48724e_42 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_7fb59c48724e_42 i [e] b a v = true ↔
      b e i = true ∧ a e = "行使" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_7fb59c48724e_42, and_assoc]
example : qualifiedEvent_7fb59c48724e_42 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "行使")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_7fb59c48724e_42 5 [1,2] (fun e _ => e == 1) (fun _ => "行使")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_7fb59c48724e_42 5 [1] (fun _ _ => true) (fun _ => "行使") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
