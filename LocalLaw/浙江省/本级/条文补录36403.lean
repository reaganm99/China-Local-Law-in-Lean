import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十八条（节选）　如实记录
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_9948e00ffb02_28 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "记录" && verified e "如实" == some true
theorem rule_9948e00ffb02_28 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9948e00ffb02_28 i [e] b a v = true ↔
      b e i = true ∧ a e = "记录" ∧ v e "如实" = some true := by
  simp [qualifiedEvent_9948e00ffb02_28, and_assoc]
example : qualifiedEvent_9948e00ffb02_28 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "记录")
    (fun _ k => some (k == "如实")) = true := by decide
example : qualifiedEvent_9948e00ffb02_28 5 [1,2] (fun e _ => e == 1) (fun _ => "记录")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9948e00ffb02_28 5 [1] (fun _ _ => true) (fun _ => "记录") (fun _ _ => none) = false := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十一条（节选）　直接发放
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_01e6c2befb13_31 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "发放" && verified e "直接" == some true
theorem rule_01e6c2befb13_31 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_01e6c2befb13_31 i [e] b a v = true ↔
      b e i = true ∧ a e = "发放" ∧ v e "直接" = some true := by
  simp [qualifiedEvent_01e6c2befb13_31, and_assoc]
example : qualifiedEvent_01e6c2befb13_31 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "发放")
    (fun _ k => some (k == "直接")) = true := by decide
example : qualifiedEvent_01e6c2befb13_31 5 [1,2] (fun e _ => e == 1) (fun _ => "发放")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_01e6c2befb13_31 5 [1] (fun _ _ => true) (fun _ => "发放") (fun _ _ => none) = false := by decide

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第七条（节选）　自愿委托
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_8ef5f872e704_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "委托" && verified e "自愿" == some true
theorem rule_8ef5f872e704_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_8ef5f872e704_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "委托" ∧ v e "自愿" = some true := by
  simp [qualifiedEvent_8ef5f872e704_7, and_assoc]
example : qualifiedEvent_8ef5f872e704_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "委托")
    (fun _ k => some (k == "自愿")) = true := by decide
example : qualifiedEvent_8ef5f872e704_7 5 [1,2] (fun e _ => e == 1) (fun _ => "委托")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_8ef5f872e704_7 5 [1] (fun _ _ => true) (fun _ => "委托") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
