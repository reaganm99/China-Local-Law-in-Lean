import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第四条（节选）　依法开展
办理行为及其法定或书面要求
-/
def qualifiedEvent_6023e6f6b01e_4 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "依法" == some true
theorem rule_6023e6f6b01e_4 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_6023e6f6b01e_4 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_6023e6f6b01e_4, and_assoc]
example : qualifiedEvent_6023e6f6b01e_4 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_6023e6f6b01e_4 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_6023e6f6b01e_4 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第三条（节选）　依法履行
办理行为及其法定或书面要求
-/
def qualifiedEvent_40bead4a1e9c_3 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "依法" == some true
theorem rule_40bead4a1e9c_3 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_40bead4a1e9c_3 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_40bead4a1e9c_3, and_assoc]
example : qualifiedEvent_40bead4a1e9c_3 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_40bead4a1e9c_3 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_40bead4a1e9c_3 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十二条（节选）　依法确定
办理行为及其法定或书面要求
-/
def qualifiedEvent_21ef2179a007_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "确定" && verified e "依法" == some true
theorem rule_21ef2179a007_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_21ef2179a007_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "确定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_21ef2179a007_12, and_assoc]
example : qualifiedEvent_21ef2179a007_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "确定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_21ef2179a007_12 5 [1,2] (fun e _ => e == 1) (fun _ => "确定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_21ef2179a007_12 5 [1] (fun _ _ => true) (fun _ => "确定") (fun _ _ => none) = false := by decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第二条（节选）　依法划定
办理行为及其法定或书面要求
-/
def qualifiedEvent_86af813c2d78_2 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "划定" && verified e "依法" == some true
theorem rule_86af813c2d78_2 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_86af813c2d78_2 i [e] b a v = true ↔
      b e i = true ∧ a e = "划定" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_86af813c2d78_2, and_assoc]
example : qualifiedEvent_86af813c2d78_2 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "划定")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_86af813c2d78_2 5 [1,2] (fun e _ => e == 1) (fun _ => "划定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_86af813c2d78_2 5 [1] (fun _ _ => true) (fun _ => "划定") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
