import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十七条（节选）　依法依规开展
办理行为及其法定或书面要求
-/
def qualifiedEvent_655c23a0381a_37 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "依法依规" == some true
theorem rule_655c23a0381a_37 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_655c23a0381a_37 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "依法依规" = some true := by
  simp [qualifiedEvent_655c23a0381a_37, and_assoc]
example : qualifiedEvent_655c23a0381a_37 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "依法依规")) = true := by decide
example : qualifiedEvent_655c23a0381a_37 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_655c23a0381a_37 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第一条（节选）　依法履行
办理行为及其法定或书面要求
-/
def qualifiedEvent_2301ab315eea_1 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "依法" == some true
theorem rule_2301ab315eea_1 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_2301ab315eea_1 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_2301ab315eea_1, and_assoc]
example : qualifiedEvent_2301ab315eea_1 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_2301ab315eea_1 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_2301ab315eea_1 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第四条（节选）　合法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_93c79d4d222c_4 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "合法" == some true
theorem rule_93c79d4d222c_4 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_93c79d4d222c_4 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "合法" = some true := by
  simp [qualifiedEvent_93c79d4d222c_4, and_assoc]
example : qualifiedEvent_93c79d4d222c_4 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "合法")) = true := by decide
example : qualifiedEvent_93c79d4d222c_4 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_93c79d4d222c_4 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三十七条（节选）　依法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_91cccdceef71_37 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "依法" == some true
theorem rule_91cccdceef71_37 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_91cccdceef71_37 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_91cccdceef71_37, and_assoc]
example : qualifiedEvent_91cccdceef71_37 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_91cccdceef71_37 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_91cccdceef71_37 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
