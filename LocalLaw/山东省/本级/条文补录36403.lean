import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十二条（节选）　合法取得
办理行为及其法定或书面要求
-/
def qualifiedEvent_902dd3cdc014_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "取得" && verified e "合法" == some true
theorem rule_902dd3cdc014_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_902dd3cdc014_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "取得" ∧ v e "合法" = some true := by
  simp [qualifiedEvent_902dd3cdc014_12, and_assoc]
example : qualifiedEvent_902dd3cdc014_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "取得")
    (fun _ k => some (k == "合法")) = true := by decide
example : qualifiedEvent_902dd3cdc014_12 5 [1,2] (fun e _ => e == 1) (fun _ => "取得")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_902dd3cdc014_12 5 [1] (fun _ _ => true) (fun _ => "取得") (fun _ _ => none) = false := by decide

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十三条（节选）　依法实施
办理行为及其法定或书面要求
-/
def qualifiedEvent_f9bad2dc8c42_13 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "实施" && verified e "依法" == some true
theorem rule_f9bad2dc8c42_13 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_f9bad2dc8c42_13 i [e] b a v = true ↔
      b e i = true ∧ a e = "实施" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_f9bad2dc8c42_13, and_assoc]
example : qualifiedEvent_f9bad2dc8c42_13 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "实施")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_f9bad2dc8c42_13 5 [1,2] (fun e _ => e == 1) (fun _ => "实施")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_f9bad2dc8c42_13 5 [1] (fun _ _ => true) (fun _ => "实施") (fun _ _ => none) = false := by decide

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十六条（节选）　依法履行
办理行为及其法定或书面要求
-/
def qualifiedEvent_259f87002f4f_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "履行" && verified e "依法" == some true
theorem rule_259f87002f4f_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_259f87002f4f_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "履行" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_259f87002f4f_16, and_assoc]
example : qualifiedEvent_259f87002f4f_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "履行")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_259f87002f4f_16 5 [1,2] (fun e _ => e == 1) (fun _ => "履行")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_259f87002f4f_16 5 [1] (fun _ _ => true) (fun _ => "履行") (fun _ _ => none) = false := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第三十条（节选）　按照规定免缴
办理行为及其法定或书面要求
-/
def qualifiedEvent_b44000a27e24_30 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "免缴" && verified e "按照规定" == some true
theorem rule_b44000a27e24_30 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_b44000a27e24_30 i [e] b a v = true ↔
      b e i = true ∧ a e = "免缴" ∧ v e "按照规定" = some true := by
  simp [qualifiedEvent_b44000a27e24_30, and_assoc]
example : qualifiedEvent_b44000a27e24_30 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "免缴")
    (fun _ k => some (k == "按照规定")) = true := by decide
example : qualifiedEvent_b44000a27e24_30 5 [1,2] (fun e _ => e == 1) (fun _ => "免缴")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_b44000a27e24_30 5 [1] (fun _ _ => true) (fun _ => "免缴") (fun _ _ => none) = false := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第十五条（节选）　依法办理
办理行为及其法定或书面要求
-/
def qualifiedEvent_a3551adf0959_15 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "办理" && verified e "依法" == some true
theorem rule_a3551adf0959_15 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a3551adf0959_15 i [e] b a v = true ↔
      b e i = true ∧ a e = "办理" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_a3551adf0959_15, and_assoc]
example : qualifiedEvent_a3551adf0959_15 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "办理")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_a3551adf0959_15 5 [1,2] (fun e _ => e == 1) (fun _ => "办理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a3551adf0959_15 5 [1] (fun _ _ => true) (fun _ => "办理") (fun _ _ => none) = false := by decide

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第十七条（节选）　书面告知
办理行为及其法定或书面要求
-/
def qualifiedEvent_510e976a94a3_17 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "告知" && verified e "书面" == some true
theorem rule_510e976a94a3_17 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_510e976a94a3_17 i [e] b a v = true ↔
      b e i = true ∧ a e = "告知" ∧ v e "书面" = some true := by
  simp [qualifiedEvent_510e976a94a3_17, and_assoc]
example : qualifiedEvent_510e976a94a3_17 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "告知")
    (fun _ k => some (k == "书面")) = true := by decide
example : qualifiedEvent_510e976a94a3_17 5 [1,2] (fun e _ => e == 1) (fun _ => "告知")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_510e976a94a3_17 5 [1] (fun _ _ => true) (fun _ => "告知") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
