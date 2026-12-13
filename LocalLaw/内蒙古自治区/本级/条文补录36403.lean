import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十六条（节选）　依法保护
办理行为及其法定或书面要求
-/
def qualifiedEvent_ef5c8663406c_46 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "保护" && verified e "依法" == some true
theorem rule_ef5c8663406c_46 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_ef5c8663406c_46 i [e] b a v = true ↔
      b e i = true ∧ a e = "保护" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_ef5c8663406c_46, and_assoc]
example : qualifiedEvent_ef5c8663406c_46 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "保护")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_ef5c8663406c_46 5 [1,2] (fun e _ => e == 1) (fun _ => "保护")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_ef5c8663406c_46 5 [1] (fun _ _ => true) (fun _ => "保护") (fun _ _ => none) = false := by decide

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十二条（节选）　依法开展
办理行为及其法定或书面要求
-/
def qualifiedEvent_18b607b76238_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "依法" == some true
theorem rule_18b607b76238_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_18b607b76238_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_18b607b76238_12, and_assoc]
example : qualifiedEvent_18b607b76238_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_18b607b76238_12 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_18b607b76238_12 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
