import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第二十四条（节选）　合法获取
办理行为及其法定或书面要求
-/
def qualifiedEvent_4291c2ce2b84_24 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "获取" && verified e "合法" == some true
theorem rule_4291c2ce2b84_24 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_4291c2ce2b84_24 i [e] b a v = true ↔
      b e i = true ∧ a e = "获取" ∧ v e "合法" = some true := by
  simp [qualifiedEvent_4291c2ce2b84_24, and_assoc]
example : qualifiedEvent_4291c2ce2b84_24 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "获取")
    (fun _ k => some (k == "合法")) = true := by decide
example : qualifiedEvent_4291c2ce2b84_24 5 [1,2] (fun e _ => e == 1) (fun _ => "获取")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_4291c2ce2b84_24 5 [1] (fun _ _ => true) (fun _ => "获取") (fun _ _ => none) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第二条（节选）　依法履行
办理行为及其法定或书面要求
-/
def qualifiedEvent_6a34983e078d_2 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "依法" == some true
theorem rule_6a34983e078d_2 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_6a34983e078d_2 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_6a34983e078d_2, and_assoc]
example : qualifiedEvent_6a34983e078d_2 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_6a34983e078d_2 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_6a34983e078d_2 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
