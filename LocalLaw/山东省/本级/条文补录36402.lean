import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十一条（节选）　严格检查
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_09fa367ed826_21 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "检查" && verified e "严格" == some true
theorem rule_09fa367ed826_21 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_09fa367ed826_21 i [e] b a v = true ↔
      b e i = true ∧ a e = "检查" ∧ v e "严格" = some true := by
  simp [qualifiedEvent_09fa367ed826_21, and_assoc]
example : qualifiedEvent_09fa367ed826_21 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "检查")
    (fun _ k => some (k == "严格")) = true := by decide
example : qualifiedEvent_09fa367ed826_21 5 [1,2] (fun e _ => e == 1) (fun _ => "检查")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_09fa367ed826_21 5 [1] (fun _ _ => true) (fun _ => "检查") (fun _ _ => none) = false := by decide

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十四条（节选）　如实记载
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_9c7edd3960be_24 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "记载" && verified e "如实" == some true
theorem rule_9c7edd3960be_24 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9c7edd3960be_24 i [e] b a v = true ↔
      b e i = true ∧ a e = "记载" ∧ v e "如实" = some true := by
  simp [qualifiedEvent_9c7edd3960be_24, and_assoc]
example : qualifiedEvent_9c7edd3960be_24 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "记载")
    (fun _ k => some (k == "如实")) = true := by decide
example : qualifiedEvent_9c7edd3960be_24 5 [1,2] (fun e _ => e == 1) (fun _ => "记载")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9c7edd3960be_24 5 [1] (fun _ _ => true) (fun _ => "记载") (fun _ _ => none) = false := by decide

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十七条（节选）　自主选择
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_362e5db5185c_27 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选择" && verified e "自主" == some true
theorem rule_362e5db5185c_27 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_362e5db5185c_27 i [e] b a v = true ↔
      b e i = true ∧ a e = "选择" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_362e5db5185c_27, and_assoc]
example : qualifiedEvent_362e5db5185c_27 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选择")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_362e5db5185c_27 5 [1,2] (fun e _ => e == 1) (fun _ => "选择")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_362e5db5185c_27 5 [1] (fun _ _ => true) (fun _ => "选择") (fun _ _ => none) = false := by decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第二十一条（节选）　直接办理有关业务
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_320154dd1bad_21 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "办理有关业务" && verified e "直接" == some true
theorem rule_320154dd1bad_21 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_320154dd1bad_21 i [e] b a v = true ↔
      b e i = true ∧ a e = "办理有关业务" ∧ v e "直接" = some true := by
  simp [qualifiedEvent_320154dd1bad_21, and_assoc]
example : qualifiedEvent_320154dd1bad_21 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "办理有关业务")
    (fun _ k => some (k == "直接")) = true := by decide
example : qualifiedEvent_320154dd1bad_21 5 [1,2] (fun e _ => e == 1) (fun _ => "办理有关业务")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_320154dd1bad_21 5 [1] (fun _ _ => true) (fun _ => "办理有关业务") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
