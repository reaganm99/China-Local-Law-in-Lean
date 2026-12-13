import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十一条（节选）　依法免征个人所得税
办理行为及其法定或书面要求
-/
def qualifiedEvent_17d1838a5481_21 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "免征个人所得税" && verified e "依法" == some true
theorem rule_17d1838a5481_21 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_17d1838a5481_21 i [e] b a v = true ↔
      b e i = true ∧ a e = "免征个人所得税" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_17d1838a5481_21, and_assoc]
example : qualifiedEvent_17d1838a5481_21 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "免征个人所得税")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_17d1838a5481_21 5 [1,2] (fun e _ => e == 1) (fun _ => "免征个人所得税")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_17d1838a5481_21 5 [1] (fun _ _ => true) (fun _ => "免征个人所得税") (fun _ _ => none) = false := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第四十四条（节选）　依法承担
办理行为及其法定或书面要求
-/
def qualifiedEvent_00a1e21648f1_44 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "承担" && verified e "依法" == some true
theorem rule_00a1e21648f1_44 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_00a1e21648f1_44 i [e] b a v = true ↔
      b e i = true ∧ a e = "承担" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_00a1e21648f1_44, and_assoc]
example : qualifiedEvent_00a1e21648f1_44 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "承担")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_00a1e21648f1_44 5 [1,2] (fun e _ => e == 1) (fun _ => "承担")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_00a1e21648f1_44 5 [1] (fun _ _ => true) (fun _ => "承担") (fun _ _ => none) = false := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五十三条（节选）　依法开展
办理行为及其法定或书面要求
-/
def qualifiedEvent_35cd305b4b5f_53 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "依法" == some true
theorem rule_35cd305b4b5f_53 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_35cd305b4b5f_53 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_35cd305b4b5f_53, and_assoc]
example : qualifiedEvent_35cd305b4b5f_53 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_35cd305b4b5f_53 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_35cd305b4b5f_53 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第二十五条（节选）　依法享有
办理行为及其法定或书面要求
-/
def qualifiedEvent_306315bf40c7_25 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "享有" && verified e "依法" == some true
theorem rule_306315bf40c7_25 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_306315bf40c7_25 i [e] b a v = true ↔
      b e i = true ∧ a e = "享有" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_306315bf40c7_25, and_assoc]
example : qualifiedEvent_306315bf40c7_25 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "享有")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_306315bf40c7_25 5 [1,2] (fun e _ => e == 1) (fun _ => "享有")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_306315bf40c7_25 5 [1] (fun _ _ => true) (fun _ => "享有") (fun _ _ => none) = false := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第十三条（节选）　按照规定设置
办理行为及其法定或书面要求
-/
def qualifiedEvent_45366ff3a45e_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "设置" && verified e "按照规定" == some true
theorem rule_45366ff3a45e_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_45366ff3a45e_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "设置" ∧ v e "按照规定" = some true := by
  simp [qualifiedEvent_45366ff3a45e_13, and_assoc]
example : qualifiedEvent_45366ff3a45e_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "设置")
    (fun _ k => some (k == "按照规定")) = true := by decide
example : qualifiedEvent_45366ff3a45e_13 5 [1,2] (fun e _ => e == 1) (fun _ => "设置")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_45366ff3a45e_13 5 [1] (fun _ _ => true) (fun _ => "设置") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
