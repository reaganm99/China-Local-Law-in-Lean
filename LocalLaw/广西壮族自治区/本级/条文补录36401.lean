import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第七条（节选）　统一规划
办事时间与组织方式的限定
-/
def qualifiedEvent_2448ebc1a6ee_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "规划" && verified e "统一" == some true
theorem rule_2448ebc1a6ee_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_2448ebc1a6ee_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "规划" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_2448ebc1a6ee_7, and_assoc]
example : qualifiedEvent_2448ebc1a6ee_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "规划")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_2448ebc1a6ee_7 5 [1,2] (fun e _ => e == 1) (fun _ => "规划")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_2448ebc1a6ee_7 5 [1] (fun _ _ => true) (fun _ => "规划") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第六条（节选）　定期监督
办事时间与组织方式的限定
-/
def qualifiedEvent_b689571f0aea_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "监督" && verified e "定期" == some true
theorem rule_b689571f0aea_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_b689571f0aea_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "监督" ∧ v e "定期" = some true := by
  simp [qualifiedEvent_b689571f0aea_6, and_assoc]
example : qualifiedEvent_b689571f0aea_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "监督")
    (fun _ k => some (k == "定期")) = true := by decide
example : qualifiedEvent_b689571f0aea_6 5 [1,2] (fun e _ => e == 1) (fun _ => "监督")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_b689571f0aea_6 5 [1] (fun _ _ => true) (fun _ => "监督") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十六条（节选）　自行组织
办事时间与组织方式的限定
-/
def qualifiedEvent_9384ca51bc0b_36 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组织" && verified e "自行" == some true
theorem rule_9384ca51bc0b_36 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_9384ca51bc0b_36 i [e] b a v = true ↔
      b e i = true ∧ a e = "组织" ∧ v e "自行" = some true := by
  simp [qualifiedEvent_9384ca51bc0b_36, and_assoc]
example : qualifiedEvent_9384ca51bc0b_36 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组织")
    (fun _ k => some (k == "自行")) = true := by decide
example : qualifiedEvent_9384ca51bc0b_36 5 [1,2] (fun e _ => e == 1) (fun _ => "组织")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_9384ca51bc0b_36 5 [1] (fun _ _ => true) (fun _ => "组织") (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十四条（节选）　自行聘请
办事时间与组织方式的限定
-/
def qualifiedEvent_dc5ccb12a94a_14 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "聘请" && verified e "自行" == some true
theorem rule_dc5ccb12a94a_14 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_dc5ccb12a94a_14 i [e] b a v = true ↔
      b e i = true ∧ a e = "聘请" ∧ v e "自行" = some true := by
  simp [qualifiedEvent_dc5ccb12a94a_14, and_assoc]
example : qualifiedEvent_dc5ccb12a94a_14 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "聘请")
    (fun _ k => some (k == "自行")) = true := by decide
example : qualifiedEvent_dc5ccb12a94a_14 5 [1,2] (fun e _ => e == 1) (fun _ => "聘请")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_dc5ccb12a94a_14 5 [1] (fun _ _ => true) (fun _ => "聘请") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
